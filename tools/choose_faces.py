"""Lets you pick faces from a list in the terminal: choose_faces.py folder...

Draws on the terminal itself and prints only the chosen folders, in the order
they were given. Prints nothing if you cancel. Needs nothing but Python.
"""
import codecs
import os
import re
import sys
import termios
import tty
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HELP = ("↑↓ 移動   スペース 選ぶ/外す   a 全部選ぶ/外す",
        "Enter 書き込む（1つも選んでいなければ、▶の文字盤だけ）   q やめる")


def face_name(folder):
    text = (ROOT / folder / "resources/strings/strings.xml").read_text(encoding="utf-8")
    return re.search(r'<string id="AppName">([^<]*)<', text).group(1)


def width(text):
    return sum(2 if unicodedata.east_asian_width(c) in "WF" else 1 for c in text)


def screen(names, folders, chosen, at, rows):
    """The lines to show. Scrolls if the window is shorter than the list."""
    room = max(1, min(len(folders), rows - 5))
    top = min(max(0, at - room // 2), len(folders) - room)
    column = max(map(width, names)) + 2
    lines = [f"時計に書き込む文字盤を選んでください（{len(chosen)}/{len(folders)}）", ""]
    for i in range(top, top + room):
        line = (f"{'▶' if i == at else ' '} [{'x' if i in chosen else ' '}] "
                f"{names[i]}{' ' * (column - width(names[i]))}{folders[i]}")
        lines.append(f"\x1b[1m{line}\x1b[0m" if i == at else line)
    return lines + ["", *HELP]


def keys(fd):
    """The keys pressed, with an arrow's escape sequence as one key."""
    decoder = codecs.getincrementaldecoder("utf-8")("ignore")
    while True:
        data = os.read(fd, 64)
        if not data:
            yield "q"  # the terminal is gone
        yield from re.findall(r"\x1b[\[O][0-9;]*[A-Za-z~]|.", decoder.decode(data), re.S)


def choose(fd, folders):
    names = [face_name(folder) for folder in folders]
    everything = set(range(len(folders)))
    chosen, at = set(), 0
    pressed = keys(fd)
    while True:
        lines = screen(names, folders, chosen, at, os.get_terminal_size(fd).lines)
        os.write(fd, ("\x1b[H" + "\r\n".join(line + "\x1b[K" for line in lines) + "\x1b[J").encode())
        key = next(pressed)
        if key in ("\x1b[A", "\x1bOA", "k"):
            at = (at - 1) % len(folders)
        elif key in ("\x1b[B", "\x1bOB", "j"):
            at = (at + 1) % len(folders)
        elif key in (" ", "\u3000"):
            chosen ^= {at}
        elif key == "a":
            chosen = set() if chosen == everything else set(everything)
        elif key in ("\r", "\n"):
            return [folders[i] for i in sorted(chosen or {at})]
        elif key in ("q", "\x1b", "\x03", "\x04"):
            return []


def main():
    folders = sys.argv[1:]
    if not folders:
        sys.exit("usage: choose_faces.py folder...")
    try:
        fd = os.open("/dev/tty", os.O_RDWR)
    except OSError:
        sys.exit("一覧を出せません。ターミナルで実行してください。")
    before = termios.tcgetattr(fd)
    try:
        tty.setraw(fd)
        os.write(fd, b"\x1b[?1049h\x1b[?25l\x1b[?7l")  # second screen, no cursor, no wrapping
        picked = choose(fd, folders)
    finally:
        os.write(fd, b"\x1b[?7h\x1b[?25h\x1b[?1049l")
        termios.tcsetattr(fd, termios.TCSADRAIN, before)
        os.close(fd)
    print(*picked)


main()
