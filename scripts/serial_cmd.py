#!/usr/bin/env python3
"""send a command to the guest serial console and print what comes back"""
import socket
import sys
import time

cmd = sys.argv[1] if len(sys.argv) > 1 else "true"
wait = float(sys.argv[2]) if len(sys.argv) > 2 else 3.0

s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.connect("/tmp/lumo-serial.sock")
s.settimeout(0.5)

# drain anything pending
try:
    while True:
        if not s.recv(65536):
            break
except socket.timeout:
    pass

s.sendall((cmd + "\n").encode())
buf = b""
end = time.time() + wait
while time.time() < end:
    try:
        d = s.recv(65536)
        if not d:
            break
        buf += d
    except socket.timeout:
        continue
sys.stdout.write(buf.decode("utf-8", "replace"))
