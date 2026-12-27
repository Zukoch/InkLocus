#!/usr/bin/env python3
"""Verify the independently packaged compatibility candidate on the available Mac."""
import os
from pathlib import Path
import plistlib
import re
import signal
import subprocess
import tempfile
import time
import hashlib

root = Path(__file__).resolve().parents[1]
bundle = root / "build/InkLocus-compat14.app"
exe = bundle / "Contents/MacOS/InkLocus"
helper = bundle / "Contents/Helpers/inklocus"
plist = plistlib.loads((bundle / "Contents/Info.plist").read_bytes())
assert plist["CFBundleShortVersionString"] == "0.5.0"
assert plist["LSMinimumSystemVersion"] == "14.0"
icon = bundle / "Contents/Resources/InkLocus.icns"
assert icon.stat().st_size > 0
host_major = int(subprocess.check_output(["sw_vers", "-productVersion"], text=True).split(".")[0])
if host_major < 26 or os.environ.get("INKLOCUS_CLASSIC_ICON") == "1":
    assert plist["CFBundleIconFile"] == "InkLocus.icns"
    assert "CFBundleIconName" not in plist
    assert not (bundle / "Contents/Resources/Assets.car").exists()
    assert icon.read_bytes() == (root / "apps/macos/Resources/AppIcon/InkLocus.icns").read_bytes()
    print("PASS: classic icon and bundle metadata, independent of Tahoe asset runtime", flush=True)
for binary in (exe, helper):
    info = subprocess.check_output(["/usr/bin/vtool", "-show-build", str(binary)], text=True)
    assert re.search(r"minos\s+14\.0\b", info), info
    print(binary.name, "Mach-O minos 14.0", flush=True)
subprocess.run(["codesign", "--verify", "--deep", "--strict", str(bundle)], check=True)
assert subprocess.check_output([str(helper), "--version"], text=True).strip() == "inklocus 0.5.0"
print("PASS: bundle metadata, classic icon, signature and CLI version", flush=True)
reports = Path.home() / "Library/Logs/DiagnosticReports"
failure = re.compile(r"NSException|uncaught exception|layoutSubtreeIfNeeded|Update Constraints|unable to simultaneously satisfy constraints|NSDisplayCycle|300 (?:passes|iterations)", re.I)
for mode in ("empty", "vault", "standalone"):
    with tempfile.TemporaryDirectory(prefix="inklocus14-smoke-") as directory:
        tmp = Path(directory)
        vault = tmp / "vault"
        vault.mkdir()
        note = vault / "index.md"
        note.write_text("# Compatibility smoke\n\n## Outline\nHello 中文\n")
        digest = hashlib.sha256(note.read_bytes()).digest()
        args = {"empty": ["--empty"], "vault": [f"--vault={vault}", "--note=index.md"], "standalone": [str(note)]}[mode]
        env = dict(os.environ, HORTUS_TEST_BACKGROUND="1", HORTUS_INSPECT_FOREGROUND="0",
                   INKLOCUS_CONFIG_DIR=str(tmp / "config"), INKLOCUS_CACHE_DIR=str(tmp / "cache"),
                   INKLOCUS_DATA_DIR=str(tmp / "data"))
        before = set(reports.glob("InkLocus[-_]*.ips"))
        log = tmp / "stderr"
        with log.open("wb") as stream:
            process = subprocess.Popen([str(exe), *args], env=env, stdout=stream, stderr=stream)
            try:
                time.sleep(8)
                assert process.poll() is None, f"{mode}: unexpectedly exited: {log.read_text(errors='replace')[-2000:]}"
            finally:
                if process.poll() is None:
                    process.terminate()
                    try:
                        process.wait(timeout=5)
                    except subprocess.TimeoutExpired:
                        process.kill()
                        process.wait()
                        raise RuntimeError(f"{mode}: test process did not terminate")
        stderr = log.read_text(errors="replace")
        assert process.returncode in (0, -signal.SIGTERM)
        assert not failure.search(stderr), stderr[-3000:]
        assert not (set(reports.glob("InkLocus[-_]*.ips")) - before)
        assert hashlib.sha256(note.read_bytes()).digest() == digest
        print(f"PASS: {mode} background cold launch, no smoke crash or note alteration", flush=True)
print("Actual runtime verified on the host OS only; older macOS runtime testing remains required.")
