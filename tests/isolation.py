#!/usr/bin/env python3
"""tests/isolation.py: runs the isolation commands of the manual on a small network of its own, one line at a time.

A server has two callers: the response host, which is you over SSH, and a stranger. The commands that let only the response host in
have to keep your session alive after every line and end the stranger's, over IPv4 and IPv6. The page and the terminal menu are both tried.
Needs root, iptables and network namespaces. Without them it says so and passes, and so it does with the lines about IPv6 on a machine
that has none.   Usage: sudo python3 tests/isolation.py"""
import os, re, shutil, socket, subprocess, sys, threading, time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
YOU, STRANGER, STRANGER6, SERVER, SERVER6 = "192.0.2.10", "192.0.2.77", "2001:db8::77", "192.0.2.20", "2001:db8::20"

try: socket.socket(socket.AF_INET6).close(); SIX = True
except OSError: SIX = False


def commands():
    """The same entry as the page and as the terminal menu have it, each as a list of lines"""
    page = open(os.path.join(ROOT, "index.html"), encoding="utf-8").read()
    one = re.search(r"\{g:'Isolation',t:'Let only the response host in[^']*',c:'([^']*)'\}", page)[1].replace("\\n", "\n")
    menu = open(os.path.join(ROOT, "modules/blue/respond.sh"), encoding="utf-8").read()
    two = re.search(r"LINUX: Let only the response host in[^\n]*\n(.*?)\n\n", menu, re.S)[1].replace("\\\\\n", " ").replace("\\$", "$")
    two = "\n".join(re.sub(r"^\s*# ", "", x) for x in two.split("\n"))
    clean = lambda t: [x.replace("<IR_IP>", YOU).replace("<IR_WORKSTATION_IP>", YOU) for x in t.split("\n") if x.strip() and not x.lstrip().startswith(("#", "("))]
    return {"page": clean(one), "terminal": clean(two)}


def sh(line, ns=None):
    return subprocess.run((["nsenter", f"--net=/proc/{ns}/ns/net"] if ns else []) + ["bash", "-c", line], capture_output=True, text=True)


def inside(ns, work):
    """Does a piece of work in the network of another process, and returns what it gave"""
    got = []
    def run():
        import ctypes
        with open(f"/proc/{ns}/ns/net") as f:
            if ctypes.CDLL(None, use_errno=True).setns(f.fileno(), 0x40000000): raise OSError("setns")
        got.append(work())
    t = threading.Thread(target=run); t.start(); t.join()
    return got[0] if got else None


def listen(address, port, family):
    s = socket.socket(family); s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1); s.bind((address, port)); s.listen()
    def serve():
        while True:
            try: c, _ = s.accept()
            except OSError: return
            threading.Thread(target=lambda c=c: [c.sendall(x) for x in iter(lambda: c.recv(99), b"")], daemon=True).start()
    threading.Thread(target=serve, daemon=True).start()
    return s


def call(source, target, port):
    s = socket.socket(socket.AF_INET6 if ":" in target else socket.AF_INET); s.settimeout(1.2); s.bind((source, 0))
    try: s.connect((target, port)); return s
    except OSError: return None


def alive(s):
    if not s: return False
    try: s.sendall(b"still there?"); return bool(s.recv(99))
    except OSError: return False


def attempt(name, lines):
    fails = []
    server, others = (subprocess.Popen(["unshare", "--net", "sleep", "600"]) for _ in range(2)); time.sleep(.4)
    try:
        for x in (f"ip link add fm0 netns {server.pid} type veth peer name fm1 netns {others.pid}",): sh(x)
        for x in (f"ip addr add {SERVER}/24 dev fm0", f"ip -6 addr add {SERVER6}/64 dev fm0 nodad", "ip link set fm0 up", "ip link set lo up", "iptables -A INPUT -p tcp --dport 80 -j ACCEPT"): sh(x, server.pid)
        for x in (f"ip addr add {YOU}/24 dev fm1", f"ip addr add {STRANGER}/24 dev fm1", f"ip -6 addr add {STRANGER6}/64 dev fm1 nodad", "ip link set fm1 up"): sh(x, others.pid)
        time.sleep(.5)
        inside(server.pid, lambda: [listen(SERVER, 22, socket.AF_INET), listen(SERVER, 80, socket.AF_INET), *([listen(SERVER6, 22, socket.AF_INET6)] if SIX else [])])
        inside(others.pid, lambda: [listen(STRANGER, 4444, socket.AF_INET), *([listen(STRANGER6, 4444, socket.AF_INET6)] if SIX else [])])
        you, web = inside(others.pid, lambda: (call(YOU, SERVER, 22), call(STRANGER, SERVER, 80)))
        out, out6 = inside(server.pid, lambda: (call(SERVER, STRANGER, 4444), call(SERVER6, STRANGER6, 4444) if SIX else None))
        if not all(map(alive, (you, web, out) + ((out6,) if SIX else ()))): return ["the small network did not come up"]
        for i, line in enumerate(lines, 1):
            if "ip6tables" in line and not SIX: continue
            r = sh(line, server.pid)
            if r.returncode: fails.append(f"line {i} ended with an error: {r.stderr.strip()[:120]}")
            if not alive(you): return fails + [f"your own session is gone after line {i}: {line}"]
        for what, s in (("a visitor of the web server", web), ("the program that calls out", out), ("the program that calls out over IPv6", out6)):
            if alive(s): fails.append(f"{what} is still connected at the end")
        if not alive(inside(others.pid, lambda: call(YOU, SERVER, 22))): fails.append("you cannot connect again")
        if alive(inside(others.pid, lambda: call(STRANGER, SERVER, 22))): fails.append("a stranger can still connect")
    finally:
        for p in (server, others): p.kill(); p.wait()
    return fails


if __name__ == "__main__":
    if os.name != "posix" or os.geteuid() or not all(map(shutil.which, ("iptables", "ip6tables", "ip", "unshare", "nsenter"))) or sh("unshare --net true").returncode:
        print("skipped: this test needs root, iptables and network namespaces"); sys.exit(0)
    bad = 0
    for name, lines in commands().items():
        fails = attempt(name, lines); bad += len(fails)
        print(f"{name}: {len(lines)} lines, " + ("your session lived through all of them and nobody else is connected" if not fails else "FAILED"), *(f"\n  {x}" for x in fails))
    if not SIX: print("this machine has no IPv6, so the lines for it were not tried")
    sys.exit(1 if bad else 0)
