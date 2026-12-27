#!/usr/bin/env python3
"""Check that the legacy icon path works without Xcode's asset runtime."""
from pathlib import Path
import os
import struct
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
source = root / "apps/macos/Resources/AppIcon/InkLocus.icns"
with tempfile.TemporaryDirectory(prefix="inklocus-icon-") as directory:
    tmp = Path(directory)
    dest = tmp / "resources"
    dest.mkdir()
    (dest / "Assets.car").write_bytes(b"stale modern catalog")
    # The classic path must not invoke actool, even when it is on PATH.
    blocker = tmp / "xcrun"
    blocker.write_text("#!/bin/sh\necho 'unexpected Xcode asset tool call' >&2\nexit 91\n")
    blocker.chmod(0o755)
    result = subprocess.run(
        [str(root / "tools/build-app-icon.sh"), str(dest), "InkLocus", "--classic"],
        cwd=root, env=dict(os.environ, PATH=f"{tmp}:{os.environ['PATH']}"),
        capture_output=True, text=True,
    )
    assert result.returncode == 0, result.stderr
    icon = (dest / "InkLocus.icns").read_bytes()
    assert icon == source.read_bytes(), "classic package must preserve the approved icon"
    assert icon[:4] == b"icns" and struct.unpack(">I", icon[4:8])[0] == len(icon)
    assert not (dest / "Assets.car").exists(), "stale modern asset catalog"
print("PASS: classic InkLocus icon packages without Xcode's asset compiler")
