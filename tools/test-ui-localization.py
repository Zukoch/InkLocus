#!/usr/bin/env python3
"""Verify complete UI language coverage and printf placeholder parity."""
from pathlib import Path
import collections
import json
import plistlib
import re
root = Path(__file__).resolve().parents[1]
catalog = json.loads((root / "apps/macos/Localizable.xcstrings").read_text())
strings = catalog["strings"]
pattern = re.compile(r"%(?:(?:\d+)\$)?(?:\d+)?(?:\.\d+)?(?:hh|h|ll|l|z|t|j)?[@diuoxXfFeEgGcsCp]")
langs = ("en", "zh-Hans", "ru")
for key, entry in strings.items():
    expected = collections.Counter(pattern.findall(entry["localizations"]["en"]["stringUnit"]["value"]))
    for lang in langs:
        item = entry["localizations"].get(lang, {}).get("stringUnit", {})
        assert item.get("state") == "translated" and item.get("value"), (key, lang, "missing")
        # Canonicalize positional placeholders because translations may reorder them.
        canon = lambda s: re.sub(r"%\d+\$", "%", s)
        actual = collections.Counter(canon(x) for x in pattern.findall(item["value"]))
        assert actual == collections.Counter(canon(x) for x in expected.elements()), (key, lang, expected, actual)
for plist_name in ("apps/macos/Info.plist", "apps/macos/InkLocus-Info.plist"):
    plist = plistlib.loads((root / plist_name).read_bytes())
    assert set(langs).issubset(plist["CFBundleLocalizations"]), plist_name
assert "--language ru" in (root / "tools/build-macos.sh").read_text()
print(f"PASS: {len(strings)} UI entries in English, Simplified Chinese and Russian; placeholder parity and bundle configuration")

# A built app must contain and match the actual compiled language resources.
import subprocess
import sys
if len(sys.argv) > 1:
    app = Path(sys.argv[1])
    for lang in langs:
        path = app / "Contents" / "Resources" / (lang + ".lproj") / "Localizable.strings"
        compiled = json.loads(subprocess.check_output(["plutil", "-convert", "json", "-o", "-", str(path)]))
        for key, entry in strings.items():
            assert compiled.get(key) == entry["localizations"][lang]["stringUnit"]["value"], (lang, key, "compiled resource mismatch")
        print(lang, len(compiled), "compiled UI entries")
