; Startup + google-photos-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Photos" '"$INSTDIR\Google Photos.exe"'
  WriteRegStr HKCU "Software\Classes\google-photos-windows" "" "URL:Google Photos"
  WriteRegStr HKCU "Software\Classes\google-photos-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\google-photos-windows\shell\open\command" "" '"$INSTDIR\Google Photos.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Photos"
  DeleteRegKey HKCU "Software\Classes\google-photos-windows"
!macroend
