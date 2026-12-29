; build: makensis -DSRC=<app folder> -DICON=<icon.ico> installer.nsi
Unicode true
!include "MUI2.nsh"
!define NAME "SF Symbols Browser"
!define EXE "SF-Symbols-Browser.exe"
!define KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\SFSymbolsBrowser"
Name "${NAME}"
OutFile "SF-Symbols-Browser-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\${NAME}"
RequestExecutionLevel user
SetCompressor /SOLID lzma
!define MUI_ICON "${ICON}"
!define MUI_UNICON "${ICON}"
!define MUI_FINISHPAGE_RUN "$INSTDIR\${EXE}"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"
Section
  nsExec::Exec 'taskkill /F /IM ${EXE}'
  Sleep 500
  SetOutPath "$INSTDIR"
  File "${SRC}/${EXE}"
  File "${SRC}/resources.neu"
  File "${SRC}/LICENSE"
  File "${SRC}/7-Zip-License.txt"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$SMPROGRAMS\${NAME}.lnk" "$INSTDIR\${EXE}"
  CreateShortcut "$DESKTOP\${NAME}.lnk" "$INSTDIR\${EXE}"
  WriteRegStr HKCU "${KEY}" "DisplayName" "${NAME}"
  WriteRegStr HKCU "${KEY}" "DisplayVersion" "1.9"
  WriteRegStr HKCU "${KEY}" "Publisher" "ProtogenLAP"
  WriteRegStr HKCU "${KEY}" "DisplayIcon" "$INSTDIR\${EXE}"
  WriteRegStr HKCU "${KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd
Section "Uninstall"
  nsExec::Exec 'taskkill /F /IM ${EXE}'
  Sleep 500
  Delete "$INSTDIR\${EXE}"
  Delete "$INSTDIR\resources.neu"
  Delete "$INSTDIR\LICENSE"
  Delete "$INSTDIR\7-Zip-License.txt"
  Delete "$INSTDIR\neutralinojs.log"
  RMDir /r "$INSTDIR\.tmp"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  Delete "$SMPROGRAMS\${NAME}.lnk"
  Delete "$DESKTOP\${NAME}.lnk"
  DeleteRegKey HKCU "${KEY}"
SectionEnd
