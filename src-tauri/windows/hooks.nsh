; Startup + tradingview-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "TradingView" '"$INSTDIR\TradingView.exe"'
  WriteRegStr HKCU "Software\Classes\tradingview-windows" "" "URL:TradingView"
  WriteRegStr HKCU "Software\Classes\tradingview-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\tradingview-windows\shell\open\command" "" '"$INSTDIR\TradingView.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "TradingView"
  DeleteRegKey HKCU "Software\Classes\tradingview-windows"
!macroend
