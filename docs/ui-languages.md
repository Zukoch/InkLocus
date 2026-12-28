# Interface languages / 界面语言 / Языки интерфейса

The v0.5 public source preview includes English, Simplified Chinese and Russian. All 724 catalog entries are present in each language, including menus, welcome screen, file and search panels, formatting commands, research tools, settings, and Agent controls. Markdown note contents are unchanged. Product/protocol names remain intact.

The app follows the system's preferred language automatically. To choose only InkLocus's interface language, open System Settings → General → Language & Region → Applications, add InkLocus and choose English, 简体中文, or Русский, then reopen the app. [Apple guide](https://support.apple.com/guide/mac-help/change-the-system-language-mh26684/mac).

v0.5 公开源码预览提供英语、简体中文和俄语完整界面本地化（724 条语言资源），不修改用户笔记内容。默认跟随系统语言，也可以在「系统设置 → 通用 → 语言与地区 → 应用程序」单独指定 InkLocus 的语言，重启应用生效，无需更改整台 Mac 的语言。

Версия-кандидат 0.5 поддерживает английский, упрощённый китайский и русский языки интерфейса (724 строки). Язык заметок не меняется. Выберите язык InkLocus в Системных настройках → Основные → Язык и регион → Приложения и перезапустите приложение.

## Verification

- Complete three-language source and compiled string catalogs, with printf placeholder parity, passed test-ui-localization.py. The original 724 English and Simplified Chinese entries were preserved.
- Built a separate ad-hoc-signed local language preview (build/InkLocus-localized.app) from the current compatibility candidate; both actual Russian and Chinese welcome screens, toolbar and menu bar were observed on macOS 26 with isolated configuration and temporary process-specific AppleLanguages settings.
- The latest full classic-icon build and all 724 compiled entries per language also passed locally. The [latest integrated CI, attempt 3](https://github.com/Zukoch/InkLocus/actions/runs/52131251153/attempts/3) also passed the full build, all 724 compiled entries per language, classic icon, and three background cold launches on macOS 15.8.3 ARM64. This is automated smoke-test coverage, not full interactive verification of each language on macOS 15. Actual macOS 14 runtime remains unverified. The public v0.4.0 downloadable release is unchanged.
