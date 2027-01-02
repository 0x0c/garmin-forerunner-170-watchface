/* watch-copy                              list GARMIN/Apps on a Garmin watch
 * watch-copy [--dry-run] {file.prg app-id name hint}...   copy apps into it
 *
 * Opens the watch folder by folder; mtp-folders and mtp-sendfile ask for
 * everything at once, which the Forerunner 170 refuses. Replaces a file of the
 * same name only if it contains the same app id. Touches no other file.
 *
 * The USB connection can drop in the middle. Then it connects again and copies
 * the apps that are not on the watch yet. It gives up at the TRIES-th try; a try
 * that copies something counts as the first again, so a long list can go on.
 *
 * In a terminal, a spinner turns while it connects, copies and waits. Elsewhere,
 * such as in a log file, each step is a plain line. */
#include <ctype.h>
#include <fcntl.h>
#include <libmtp.h>
#include <pthread.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <unistd.h>

#define TRIES 5
#ifndef WAIT
#define WAIT 10 /* seconds before the next try; the watch needs a while to reconnect */
#endif

enum state { PENDING, WRITING, DONE, REFUSED }; /* WRITING: a try got as far as changing the watch */

/* ---- Spinner ---- */

static int terminal = -1; /* our own copy of stdout, since open_watch turns stdout away; -1 if it is no terminal */
static pthread_t spinner;
static int spinning;
static atomic_int turning, percent; /* percent: -1 if unknown */
static char doing[256];

static void *turn(void *unused) {
    static const char *marks[] = {"⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏"};
    for (int i = 0; turning; i = (i + 1) % 10) {
        char share[16] = "";
        int now = percent;
        if (now >= 0) snprintf(share, sizeof share, " %d%%", now);
        /* Without line wrapping, a narrow window cuts the line instead of scrolling. */
        dprintf(terminal, "\r\033[?7l\033[36m%s\033[0m%s %s\033[K\033[?7h", marks[i], share, doing);
        usleep(80000);
    }
    dprintf(terminal, "\r\033[K");
    return unused;
}

static void stop_spin(void) {
    if (!spinning) return;
    turning = 0;
    pthread_join(spinner, NULL);
    spinning = 0;
}

/* Turn beside this text until the next say() or spin(). */
static void spin(const char *format, ...) {
    stop_spin();
    fflush(stdout);
    if (terminal < 0) return;
    va_list list;
    va_start(list, format);
    vsnprintf(doing, sizeof doing, format, list);
    va_end(list);
    percent = -1;
    turning = 1;
    spinning = !pthread_create(&spinner, NULL, turn, NULL);
}

/* Print a line that stays, in place of the spinner. */
static void say(const char *format, ...) {
    stop_spin();
    va_list list;
    va_start(list, format);
    vprintf(format, list);
    va_end(list);
    putchar('\n');
    fflush(stdout);
}

static int on_progress(uint64_t const sent, uint64_t const total, void const *const unused) {
    (void)unused;
    if (total) percent = (int)(sent * 100 / total);
    return 0;
}

/* ---- Watch ---- */

/* The id of a folder or file called `name` in `parent`, 0 if there is none. */
static uint32_t find(LIBMTP_mtpdevice_t *d, uint32_t storage, uint32_t parent,
                     const char *name, int list, uint64_t *size) {
    uint32_t id = 0;
    LIBMTP_file_t *f = LIBMTP_Get_Files_And_Folders(d, storage, parent);
    while (f) {
        LIBMTP_file_t *next = f->next;
        if (list) printf("  %s%s\n", f->filename, f->filetype == LIBMTP_FILETYPE_FOLDER ? "/" : "");
        if (name && !strcasecmp(f->filename, name)) { id = f->item_id; if (size) *size = f->filesize; }
        LIBMTP_destroy_file_t(f);
        f = next;
    }
    return id;
}

/* "76b26721-748a-..." to its 16 bytes. 0 if it is not an app id. */
static int parse_id(const char *text, unsigned char *id) {
    int digits = 0;
    for (; *text; text++) {
        if (*text == '-') continue;
        if (!isxdigit((unsigned char)*text) || digits == 32) return 0;
        int value = isdigit((unsigned char)*text) ? *text - '0' : tolower(*text) - 'a' + 10;
        id[digits / 2] = digits % 2 ? id[digits / 2] | value : value << 4;
        digits++;
    }
    return digits == 32;
}

static int has_id(FILE *f, const unsigned char *id) {
    if (!f) return 0;
    fseek(f, 0, SEEK_END);
    long size = ftell(f);
    rewind(f);
    char *bytes = size > 0 ? malloc(size) : NULL;
    int found = bytes && fread(bytes, 1, size, f) == (size_t)size && memmem(bytes, size, id, 16);
    free(bytes);
    fclose(f);
    return found;
}

/* Is the file on the watch an earlier build of the same app? -1 if it cannot be read. */
static int same_app(LIBMTP_mtpdevice_t *d, uint32_t file, const unsigned char *id) {
    FILE *f = tmpfile();
    if (!f) return -1;
    if (LIBMTP_Get_File_To_File_Descriptor(d, file, fileno(f), NULL, NULL)) { fclose(f); return -1; }
    return has_id(f, id);
}

static void blame_other_apps(void) {
    int found = 0;
    if (!system("pgrep -xq OpenMTP")) {
        puts("OpenMTPが時計を使っているようです。終了してから、もう一度実行してください。");
        found = 1;
    }
    if (!system("pgrep -xq 'Garmin Express'")) {
        puts("Garmin Expressが時計を使っているようです。終了してから、もう一度実行してください。");
        found = 1;
    }
    if (!found) puts("時計をつなぎ直して、もう一度実行してください。");
}

static LIBMTP_mtpdevice_t *open_watch(int *seen) {
    /* libmtp prints its own notes about devices that it does not know. */
    fflush(stdout);
    int out = dup(1), nowhere = open("/dev/null", O_WRONLY);
    dup2(nowhere, 1);
    LIBMTP_raw_device_t *raw = NULL;
    LIBMTP_mtpdevice_t *d = NULL;
    int count = 0, at = -1;
    if (LIBMTP_Detect_Raw_Devices(&raw, &count) == LIBMTP_ERROR_NONE)
        for (int i = 0; i < count; i++)
            if (raw[i].device_entry.vendor_id == 0x091e) at = i;
    if (at >= 0) d = LIBMTP_Open_Raw_Device_Uncached(&raw[at]);
    fflush(stdout);
    dup2(out, 1);
    *seen = at >= 0;
    return d;
}

enum sent { SENT, FAILED, FULL };

/* Copy the file into the folder, and check what the watch then lists. */
static enum sent send(LIBMTP_mtpdevice_t *d, uint32_t storage, uint32_t apps,
                      const char *path, const char *name, uint64_t bytes) {
    LIBMTP_file_t *f = LIBMTP_new_file_t();
    f->filesize = bytes;
    f->filename = strdup(name);
    f->filetype = LIBMTP_FILETYPE_UNKNOWN;
    f->parent_id = apps;
    f->storage_id = storage;
    int failed = LIBMTP_Send_File_From_File(d, path, f, on_progress, NULL);
    LIBMTP_destroy_file_t(f);
    if (failed) {
        int full = 0;
        for (LIBMTP_error_t *e = LIBMTP_Get_Errorstack(d); e; e = e->next)
            if (e->errornumber == LIBMTP_ERROR_STORAGE_FULL) full = 1;
        stop_spin();
        if (!full) LIBMTP_Dump_Errorstack(d);
        LIBMTP_Clear_Errorstack(d);
        return full ? FULL : FAILED;
    }
    uint64_t size = 0;
    return find(d, storage, apps, name, 0, &size) && size == bytes ? SENT : FAILED;
}

/* One app: file, app id, name, hint. Returns its new state; PENDING and WRITING mean try again. */
static enum state copy(LIBMTP_mtpdevice_t *d, uint32_t storage, uint32_t apps, char **app,
                       enum state state, int dry) {
    struct stat st;
    unsigned char id[16];
    const char *slash = strrchr(app[0], '/');
    const char *name = slash ? slash + 1 : app[0];
    if (stat(app[0], &st) || !parse_id(app[1], id) || !has_id(fopen(app[0], "rb"), id)) {
        say("%s: 失敗。ビルドしたファイルを確かめられません。", app[2]);
        return REFUSED;
    }
    spin("%s: 時計にある版を確かめています。", app[2]);
    LIBMTP_Clear_Errorstack(d);
    uint32_t old = find(d, storage, apps, name, 0, NULL);
    if (!old && LIBMTP_Get_Errorstack(d)) {
        say("%s: 時計のフォルダーを読めませんでした。", app[2]);
        return state;
    }
    /* After an interrupted try, the file there is our own unfinished one, which may lack the id. */
    int same = old && state != WRITING ? same_app(d, old, id) : 1;
    if (same < 0) {
        say("%s: 時計にある前の版を読めませんでした。", app[2]);
        return state;
    }
    if (!same) {
        say("%s: 失敗。時計に別のアプリの%sがあるので、書き込みませんでした。", app[2], name);
        return REFUSED;
    }
    if (dry) {
        say("%s: 省略（試しの実行）。%lld バイトを%s。", app[2], (long long)st.st_size,
            old ? "前の版と置き換えられます" : "転送できます");
        return DONE;
    }
    if (terminal < 0) say("%sを転送しています。ケーブルを抜かないでください。", app[2]);
    spin("%sを転送しています。ケーブルを抜かないでください。", app[2]);
    if (old && LIBMTP_Delete_Object(d, old)) {
        say("%s: 時計にある前の版を置き換えられませんでした。", app[2]);
        return WRITING;
    }
    enum sent sent = send(d, storage, apps, app[0], name, st.st_size);
    if (sent == FULL) {
        say("%s: 失敗。時計の空き容量が足りません。%s", app[2], old ? "前の版は消えました。" : "");
        return REFUSED;
    }
    if (sent == FAILED) {
        say("%s: 最後まで書き込めませんでした。", app[2]);
        return WRITING;
    }
    say("%s: 転送しました（%lld バイト）。%s", app[2], (long long)st.st_size, app[3]);
    return DONE;
}

/* The folder GARMIN/Apps, 0 if it cannot be read. */
static uint32_t find_apps(LIBMTP_mtpdevice_t *d, uint32_t *storage) {
    LIBMTP_Get_Storage(d, LIBMTP_STORAGE_SORTBY_NOTSORTED);
    *storage = d->storage ? d->storage->id : 0;
    uint32_t garmin = find(d, *storage, LIBMTP_FILES_AND_FOLDERS_ROOT, "GARMIN", 0, NULL);
    return garmin ? find(d, *storage, garmin, "Apps", 0, NULL) : 0;
}

/* Connect once and copy what is not on the watch yet. Returns how many apps are left to copy. */
static int try_copy(int count, char **apps, enum state *states, int dry) {
    int seen = 0, left = 0;
    uint32_t storage = 0, folder = 0;
    spin("時計に接続しています。");
    LIBMTP_mtpdevice_t *d = open_watch(&seen);
    if (!seen)
        say("時計が見つかりません。USBケーブルでつなぎ、時計の画面が切り替わるまで待ってください。");
    else if (!d)
        say("時計に接続できません。");
    else if (!(folder = find_apps(d, &storage)))
        say("時計のGARMIN/Appsフォルダーを読めません。");
    int lost = !folder; /* after one app fails, the others would fail on the same connection */
    for (int i = 0; i < count; i++) {
        if (states[i] == DONE || states[i] == REFUSED) continue;
        if (!lost) states[i] = copy(d, storage, folder, apps + i * 4, states[i], dry);
        if (states[i] == PENDING || states[i] == WRITING) { lost = 1; left++; }
    }
    if (d) LIBMTP_Release_Device(d);
    stop_spin();
    return left;
}

static int list_apps(void) {
    int seen = 0;
    uint32_t storage = 0;
    LIBMTP_mtpdevice_t *d = open_watch(&seen);
    uint32_t folder = d ? find_apps(d, &storage) : 0;
    if (folder) {
        puts("GARMIN/Apps:");
        find(d, storage, folder, NULL, 1, NULL);
    } else {
        puts(seen ? "時計のGARMIN/Appsフォルダーを読めません。" : "時計が見つかりません。");
        if (seen) blame_other_apps();
    }
    if (d) LIBMTP_Release_Device(d);
    return !folder;
}

int main(int argc, char **argv) {
    int dry = argc > 1 && !strcmp(argv[1], "--dry-run");
    argc -= dry;
    argv += dry;
    if (argc % 4 != 1) { puts("使い方: watch-copy [--dry-run] {file.prg app-id name hint}..."); return 1; }
    const char *term = getenv("TERM");
    if (isatty(1) && term && strcmp(term, "dumb")) terminal = dup(1);
    LIBMTP_Init();
    if (argc == 1) return list_apps();

    int count = argc / 4, left = count, done = 0;
    enum state *states = calloc(count, sizeof *states);
    if (!states) return 1;
    for (int try = 1; left && try <= TRIES; try++) {
        if (try > 1) {
            say("%d秒待ってから、やり直します（%d/%d回目）。", WAIT, try, TRIES);
            spin("待っています。");
            sleep(WAIT);
        }
        int before = left;
        left = try_copy(count, argv + 1, states, dry);
        if (left < before) try = 1; /* some were copied: count the tries afresh */
        fflush(stdout);
    }
    for (int i = 0; i < count; i++) done += states[i] == DONE;
    if (left) {
        printf("エラー: %d回試しましたが、次の文字盤を転送できませんでした。\n", TRIES);
        for (int i = 0; i < count; i++)
            if (states[i] == PENDING || states[i] == WRITING)
                printf("  %s%s\n", argv[1 + i * 4 + 2],
                       states[i] == WRITING ? "（時計に書きかけのファイルが残っているかもしれません）" : "");
        blame_other_apps();
    }
    if (dry) puts("時計には何も書いていません。");
    else if (done) puts("時計をケーブルから外すと、転送したアプリが入ります。");
    free(states);
    return done != count;
}
