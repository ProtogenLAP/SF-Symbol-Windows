<img src="Logo.png" alt="Main window" width="800">

## SF Symbols Browser for Windows

Made by ProtogenLAP and Claude. Unofficial browser for Apple's SF Symbols. Search by name or meaning (`zoom`, `find`, `delete`), copy names, symbols and SwiftUI code, export PNG.

## Preview
<img src="Preview.png" alt="Main window" width="800">
<img src="SF-Symbols-Browser_DACCtk1P49.gif" alt="Demo 1" width="800">
<img src="SF-Symbols-Browser_GrAGy01BlQ.gif" alt="Demo 2" width="800">

## Use
1. Download the zip from [Releases](https://github.com/ProtogenLAP/SF-Symbol-Windows/releases), unpack, run `SF-Symbols-Browser.exe`.
2. Download SF Pro from https://developer.apple.com/fonts/ and drop `SF-Pro.dmg` in the app (once).

## Build
Put `neutralino-win_x64.exe` (from Neutralinojs releases) next to `resources.neu`, created with `npx @electron/asar pack src resources.neu`.

## Legal
Not affiliated with Apple. No Apple fonts or glyph artwork are included. SF Symbols are licensed by Apple for use in apps and mockups for Apple platforms only.

Symbol names and characters: https://github.com/MoOx/sf-symbols-svg. Runtime: Neutralinojs (MIT).

Font unpacking uses 7-Zip compiled to WebAssembly (7z-wasm, https://github.com/use-strict/7z-wasm; 7-Zip license: https://7-zip.org/license.txt).

Co-Authored-By: Claude <noreply@anthropic.com>
