#!/bin/zsh
set -euo pipefail
cd "${0:A:h:h}"
debug_inspection=0
inklocus=0
for arg in "$@"; do
  case "$arg" in
    --debug-inspection) debug_inspection=1 ;;
    --inklocus) inklocus=1 ;;
    *) print -u2 "Unknown build option: $arg"; exit 2 ;;
  esac
done
export PATH="$HOME/.rustup/toolchains/stable-aarch64-apple-darwin/bin:$PATH"
if (( inklocus )); then
  export MACOSX_DEPLOYMENT_TARGET=14.0
  export INKLOCUS_MACOS14=1
  export CARGO_TARGET_DIR="$PWD/target/compat14"
else
  export MACOSX_DEPLOYMENT_TARGET=26.0
  unset INKLOCUS_MACOS14
fi
cargo_target_dir="${CARGO_TARGET_DIR:-$PWD/target}"
# 绕过 macOS 27 上 Rust 剥离调试符号导致的 LINKEDIT 对齐问题。
export CARGO_PROFILE_RELEASE_STRIP=none
# 保留调用方的 Rust 参数，用分隔符传递，避免带空格的目录被拆开。
rust_flags=()
if (( ${+CARGO_ENCODED_RUSTFLAGS} )); then
  if [[ -n "$CARGO_ENCODED_RUSTFLAGS" ]]; then
    rust_flags=("${(@ps:\x1f:)CARGO_ENCODED_RUSTFLAGS}")
  fi
else
  rust_flags=(${=RUSTFLAGS:-})
fi
cargo_home="${CARGO_HOME:-$HOME/.cargo}"
rust_flags+=("--remap-path-prefix=${cargo_home:a}=/cargo"
             "--remap-path-prefix=$PWD=/hortus")
# CARGO_HOME 可能经过符号链接，编译器看到的真实路径也一并映射。
if [[ "${cargo_home:A}" != "${cargo_home:a}" ]]; then
  rust_flags+=("--remap-path-prefix=${cargo_home:A}=/cargo")
fi
export CARGO_ENCODED_RUSTFLAGS="${(pj:\x1f:)rust_flags}"
unset RUSTFLAGS
features=()
bindgen_features=(bindgen)
cli_features=()
if (( debug_inspection )); then
  features+=(test-mocks)
fi
if (( inklocus )); then
  features+=(inklocus)
  cli_features=(--features inklocus)
fi
bindgen_features+=("${features[@]}")
ffi_features=()
if (( ${#features[@]} )); then
  ffi_features=(--features "${(j:,:)features}")
fi
cargo build --release -p hortus-ffi "${ffi_features[@]}"
cargo build --release -p hortus-cli "${cli_features[@]}"
cargo run --release -p hortus-ffi --features "${(j:,:)bindgen_features}" --bin hortus-bindgen -- generate \
  --library "$cargo_target_dir/release/libhortus_ffi.dylib" --language swift \
  --config crates/hortus-ffi/uniffi.toml --out-dir apps/apple/Generated/bindings
mkdir -p apps/apple/Generated/HortusCore apps/apple/Generated/HortusFFI
cp apps/apple/Generated/bindings/HortusCore.swift apps/apple/Generated/HortusCore/
cp apps/apple/Generated/bindings/HortusFFI.h apps/apple/Generated/HortusFFI/
cp apps/apple/Generated/bindings/HortusFFI.modulemap apps/apple/Generated/HortusFFI/module.modulemap
build_configuration=release
app_name=Hortus
helper_name=hortus
info_plist=apps/macos/Info.plist
if (( inklocus )); then
  app_name=InkLocus
  helper_name=inklocus
  info_plist=apps/macos/InkLocus-Info.plist
fi
app_bundle="build/$app_name.app"
if (( inklocus )); then app_bundle="build/InkLocus-compat14.app"; fi
if (( debug_inspection )); then
  build_configuration=debug
  app_bundle="build/$app_name-debug.app"
  if (( inklocus )); then app_bundle="build/InkLocus-compat14-debug.app"; fi
  export HORTUS_DEBUG_INSPECTION=1
else
  unset HORTUS_DEBUG_INSPECTION
fi
swift build --package-path apps/macos --jobs "${SWIFT_BUILD_JOBS:-2}" -c "$build_configuration" \
  -Xswiftc -warnings-as-errors -Xlinker "$cargo_target_dir/release/libhortus_ffi.a" \
  -Xlinker -framework -Xlinker CoreFoundation -Xlinker -framework -Xlinker CoreServices \
  -Xlinker -framework -Xlinker Security -Xlinker -liconv
mkdir -p "$app_bundle/Contents/MacOS" "$app_bundle/Contents/Helpers" "$app_bundle/Contents/Resources"
cp "apps/macos/.build/$build_configuration/Hortus" "$app_bundle/Contents/MacOS/$app_name"
# 最终链接后再剥离本地符号，保留全局符号供崩溃报告使用。
if (( ! debug_inspection )); then strip -x "$app_bundle/Contents/MacOS/$app_name"; fi
cp "$cargo_target_dir/release/hortus" "$app_bundle/Contents/Helpers/$helper_name"
if (( ! debug_inspection )); then strip -x "$app_bundle/Contents/Helpers/$helper_name"; fi
chmod 755 "$app_bundle/Contents/Helpers/$helper_name"
cp "$info_plist" "$app_bundle/Contents/Info.plist"
# Use the original icon's static ICNS on pre-Tahoe build hosts and permit
# explicitly exercising that packaging path on a newer test host.
if (( inklocus )) && { [[ "${INKLOCUS_CLASSIC_ICON:-0}" == 1 ]] || (( $(sw_vers -productVersion | cut -d. -f1) < 26 )); }; then
  ./tools/build-app-icon.sh "$app_bundle/Contents/Resources" "$app_name" --classic
  /usr/libexec/PlistBuddy -c "Delete :CFBundleIconName" "$app_bundle/Contents/Info.plist"
else
  ./tools/build-app-icon.sh "$app_bundle/Contents/Resources" "$app_name"
fi
rm -rf "$app_bundle/Contents/Resources/en.lproj" "$app_bundle/Contents/Resources/zh-Hans.lproj" "$app_bundle/Contents/Resources/ru.lproj"
xcstringstool="$(xcrun --find xcstringstool)"
"$xcstringstool" compile apps/macos/Localizable.xcstrings \
  --output-directory "$app_bundle/Contents/Resources" --language en --language zh-Hans --language ru \
  --serialization-format text
# 公式字体只作应用内进程注册，保留字体许可和版权。
mkdir -p "$app_bundle/Contents/Resources/Fonts"
rm -rf "$app_bundle/Contents/Resources/Fonts/KaTeX"
cp -R apps/macos/Resources/Fonts/KaTeX "$app_bundle/Contents/Resources/Fonts/"
# 应用自身的许可证和第三方许可证声明随包分发，关于窗口里有入口
cp LICENSE "$app_bundle/Contents/Resources/LICENSE.txt"
python3 -B tools/third-party-notices.py --output "$app_bundle/Contents/Resources/ThirdPartyNotices.txt"
# 用当前提交的历史提交数生成纯数字构建号。
build_number="$(git rev-list --count HEAD)"
/usr/libexec/PlistBuddy -c "Set :CFBundleVersion $build_number" "$app_bundle/Contents/Info.plist"
codesign --force --sign - "$app_bundle/Contents/Helpers/$helper_name"
codesign --force --sign - "$app_bundle"
print "构建完成：$PWD/$app_bundle"
