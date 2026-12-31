/* watch-copy                              list GARMIN/Apps on a Garmin watch
 * watch-copy [--dry-run] {file.prg app-id name hint}...   copy apps into it
 *
 * Opens the watch folder by folder; mtp-folders and mtp-sendfile ask for
 * everything at once, which the Forerunner 170 refuses. Replaces a file of the
 * same name only if it contains the same app id. Touches no other file. */
#include <ctype.h>
#include <fcntl.h>
#include <libmtp.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <unistd.h>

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

/* Is the file on the watch an earlier build of the same app? */
static int same_app(LIBMTP_mtpdevice_t *d, uint32_t file, const unsigned char *id) {
    FILE *f = tmpfile();
    if (!f) return 0;
    if (LIBMTP_Get_File_To_File_Descriptor(d, file, fileno(f), NULL, NULL)) { fclose(f); return 0; }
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
    LIBMTP_Init();
    if (LIBMTP_Detect_Raw_Devices(&raw, &count) == LIBMTP_ERROR_NONE)
        for (int i = 0; i < count; i++)
            if (raw[i].device_entry.vendor_id == 0x091e) at = i;
    if (at >= 0) d = LIBMTP_Open_Raw_Device_Uncached(&raw[at]);
    fflush(stdout);
    dup2(out, 1);
    *seen = at >= 0;
    return d;
}

/* Copy the file into the folder, and check what the watch then lists. */
static int send(LIBMTP_mtpdevice_t *d, uint32_t storage, uint32_t apps,
                const char *path, const char *name, uint64_t bytes) {
    LIBMTP_file_t *f = LIBMTP_new_file_t();
    f->filesize = bytes;
    f->filename = strdup(name);
    f->filetype = LIBMTP_FILETYPE_UNKNOWN;
    f->parent_id = apps;
    f->storage_id = storage;
    int failed = LIBMTP_Send_File_From_File(d, path, f, NULL, NULL);
    LIBMTP_destroy_file_t(f);
    if (failed) {
        LIBMTP_Dump_Errorstack(d);
        LIBMTP_Clear_Errorstack(d);
        return 1;
    }
    uint64_t size = 0;
    return !find(d, storage, apps, name, 0, &size) || size != bytes;
}

/* One app: file, app id, name, hint. Says in one line what became of it. */
static int copy(LIBMTP_mtpdevice_t *d, uint32_t storage, uint32_t apps, char **app, int dry) {
    struct stat st;
    unsigned char id[16];
    const char *slash = strrchr(app[0], '/');
    const char *name = slash ? slash + 1 : app[0];
    if (stat(app[0], &st) || !parse_id(app[1], id) || !has_id(fopen(app[0], "rb"), id)) {
        printf("%s: 失敗。ビルドしたファイルを確かめられません。\n", app[2]);
        return 1;
    }
    uint32_t old = find(d, storage, apps, name, 0, NULL);
    if (old && !same_app(d, old, id)) {
        printf("%s: 失敗。時計に別のアプリの%sがあるので、書き込みませんでした。\n", app[2], name);
        return 1;
    }
    if (dry) {
        printf("%s: 省略（試しの実行）。%lld バイトを%s。\n", app[2], (long long)st.st_size,
               old ? "前の版と置き換えられます" : "転送できます");
        return 0;
    }
    printf("%sを転送しています。ケーブルを抜かないでください。\n", app[2]);
    fflush(stdout);
    if (old && LIBMTP_Delete_Object(d, old)) {
        printf("%s: 失敗。時計にある前の版を置き換えられません。\n", app[2]);
        return 1;
    }
    if (send(d, storage, apps, app[0], name, st.st_size)) {
        printf("%s: 失敗。最後まで書き込めませんでした。もう一度実行してください。\n", app[2]);
        return 1;
    }
    printf("%s: 転送しました（%lld バイト）。%s\n", app[2], (long long)st.st_size, app[3]);
    return 0;
}

/* None of the apps got to the watch. */
static void none_copied(int argc, char **argv) {
    for (int i = 1; i < argc; i += 4)
        printf("%s: 失敗。時計に接続できなかったので、転送していません。\n", argv[i + 2]);
}

int main(int argc, char **argv) {
    int dry = argc > 1 && !strcmp(argv[1], "--dry-run");
    argc -= dry;
    argv += dry;
    if (argc % 4 != 1) { puts("使い方: watch-copy [--dry-run] {file.prg app-id name hint}..."); return 1; }
    int seen = 0;
    LIBMTP_mtpdevice_t *d = open_watch(&seen);
    if (!seen) {
        puts("時計が見つかりません。USBケーブルでつなぎ、時計の画面が切り替わるまで待ってから、もう一度実行してください。");
        none_copied(argc, argv);
        return 1;
    }
    if (!d) {
        puts("時計に接続できません。");
        blame_other_apps();
        none_copied(argc, argv);
        return 1;
    }

    int failed = 0;
    LIBMTP_Get_Storage(d, LIBMTP_STORAGE_SORTBY_NOTSORTED);
    uint32_t storage = d->storage ? d->storage->id : 0;
    uint32_t garmin = find(d, storage, LIBMTP_FILES_AND_FOLDERS_ROOT, "GARMIN", 0, NULL);
    uint32_t apps = garmin ? find(d, storage, garmin, "Apps", 0, NULL) : 0;
    if (!apps) {
        puts("時計のGARMIN/Appsフォルダーを読めません。");
        blame_other_apps();
        none_copied(argc, argv);
        failed = 1;
    } else if (argc == 1) {
        puts("GARMIN/Apps:");
        find(d, storage, apps, NULL, 1, NULL);
    } else {
        for (int i = 1; i < argc; i += 4) failed |= copy(d, storage, apps, argv + i, dry);
        puts(dry ? "時計には何も書いていません。" : "時計をケーブルから外すと、転送したアプリが入ります。");
    }
    LIBMTP_Release_Device(d);
    return failed;
}
