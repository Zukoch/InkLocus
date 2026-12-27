#!/usr/bin/env python3
"""Check that the intended compatibility build is consistently configured."""
from pathlib import Path
import plistlib
root = Path(__file__).resolve().parents[1]
for name in ("apps/macos/Package.swift", "apps/apple/Package.swift"):
    text = (root / name).read_text()
    assert '.macOS("14.0")' in text or '.macOS(.v14)' in text, f"{name}: must target macOS 14"
plist = plistlib.loads((root / "apps/macos/InkLocus-Info.plist").read_bytes())
assert plist["LSMinimumSystemVersion"] == "14.0", "Info.plist minimum target must match"
assert plist["CFBundleShortVersionString"] == "0.5.0", "compat preview version must be distinct"
assert plist.get("CFBundleIconFile") == "InkLocus.icns", "classic icon fallback is missing"
script = (root / "tools/build-macos.sh").read_text()
assert "MACOSX_DEPLOYMENT_TARGET=14.0" in script, "Rust/linker deployment minimum must match"
assert "InkLocus-compat14.app" in script, "preserve v0.4.0 bundle"
print("PASS: macOS 14 target and packaging contract")
