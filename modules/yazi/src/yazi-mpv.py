#!/usr/bin/env python3
#-------------------------------------------------------------------------------
# Reuse one mpv instance per yazi session.
#
# xdg-open starts a fresh mpv that unloads the file at EOF. Load into the
# session instance and clear pause so a later open plays on that same mpv.
#-------------------------------------------------------------------------------

import fcntl
import json
import os
import socket
import subprocess
import sys
import time


def targets(args):
    files = []
    for arg in args:
        if "://" in arg:
            files.append(arg)
        else:
            files.append(os.path.abspath(arg))
    return files


def send(sock_path, files):
    commands = []
    for index, path in enumerate(files):
        mode = "replace" if index == 0 else "append-play"
        commands.append({"command": ["loadfile", path, mode]})
    commands.append({"command": ["set_property", "pause", False]})
    for request_id, command in enumerate(commands, start=1):
        command["request_id"] = request_id

    payload = "".join(json.dumps(command) + "\n" for command in commands).encode()
    pending = {command["request_id"] for command in commands}
    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as sock:
        sock.connect(sock_path)
        sock.sendall(payload)
        # mpv blocks on event writes to this socket, so unread replies stall
        # every command after the first.
        sock.settimeout(3)
        buffer = b""
        while pending:
            try:
                chunk = sock.recv(65536)
            except OSError:
                break
            if not chunk:
                break
            buffer += chunk
            while b"\n" in buffer:
                line, buffer = buffer.split(b"\n", 1)
                try:
                    reply = json.loads(line)
                except ValueError:
                    continue
                if isinstance(reply, dict):
                    pending.discard(reply.get("request_id"))


def start(sock_path, files):
    try:
        os.unlink(sock_path)
    except OSError:
        pass
    try:
        subprocess.Popen(
            [
                "mpv",
                "--player-operation-mode=pseudo-gui",
                "--keep-open=yes",
                f"--input-ipc-server={sock_path}",
                "--",
                *files,
            ],
            stdin=subprocess.DEVNULL,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            start_new_session=True,
        )
    except OSError:
        return
    deadline = time.monotonic() + 2
    while time.monotonic() < deadline:
        if os.path.exists(sock_path):
            return
        time.sleep(0.02)


def main():
    files = targets(sys.argv[1:])
    if not files:
        return 0

    key = os.environ.get("YAZI_ID", "default")
    runtime = os.environ.get("XDG_RUNTIME_DIR") or "/tmp"
    sock_dir = os.path.join(runtime, f"yazi-mpv-{os.getuid()}")
    os.makedirs(sock_dir, exist_ok=True)
    try:
        os.chmod(sock_dir, 0o700)
    except OSError:
        pass
    sock_path = os.path.join(sock_dir, f"{key}.sock")
    lock_path = f"{sock_path}.lock"

    with open(lock_path, "a", encoding="utf-8") as lock:
        fcntl.flock(lock.fileno(), fcntl.LOCK_EX)
        try:
            try:
                send(sock_path, files)
            except OSError:
                start(sock_path, files)
        finally:
            fcntl.flock(lock.fileno(), fcntl.LOCK_UN)
    return 0


if __name__ == "__main__":
    sys.exit(main())
