<img src="Logo.png" alt="SF Symbols Browser logo" width="1200">

## SF Symbols Browser for Windows

Made by ProtogenLAP and Claude. Unofficial browser for Apple's SF Symbols. Search by name or meaning (`zoom`, `find`, `delete`), copy names, symbols and SwiftUI code, export PNG.

## Preview
<img src="Preview.png" alt="Main window" width="800">
<img src="SF-Symbols-Browser_DACCtk1P49.gif" alt="Demo 1" width="800">
<img src="SF-Symbols-Browser_GrAGy01BlQ.gif" alt="Demo 2" width="800">

## Install
Get the latest version from [Releases](https://github.com/ProtogenLAP/SF-Symbol-Windows/releases):

- **Installer:** run `SF-Symbols-Browser-Setup.exe`. No admin rights needed.
- **Portable:** unzip the archive and run `SF-Symbols-Browser.exe`.

On first launch, download SF Pro from https://developer.apple.com/fonts/ and drop `SF-Pro.dmg` into the app. You only need to do this once.

Windows SmartScreen may warn about an unknown publisher: click **More info**, then **Run anyway**.

## Build
1. Create `resources.neu` with `npx @electron/asar pack src resources.neu`.
2. Put `neutralino-win_x64.exe` (from Neutralinojs releases) next to it and rename it to `SF-Symbols-Browser.exe`.
3. For the installer, add `LICENSE` and `7-Zip-License.txt` to the same folder and run NSIS: `makensis -DSRC=<that folder> -DICON=<icon.ico> installer.nsi`.

## Legal
Not affiliated with Apple. No Apple fonts are included. SF Symbols are licensed by Apple for use in apps and mockups for Apple platforms only.

Symbol names and characters: https://github.com/MoOx/sf-symbols-svg. Runtime: Neutralinojs (MIT).

Font unpacking uses 7-Zip compiled to WebAssembly (7z-wasm, https://github.com/use-strict/7z-wasm; 7-Zip license: https://7-zip.org/license.txt).
