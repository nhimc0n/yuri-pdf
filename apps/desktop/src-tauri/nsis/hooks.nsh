!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr SHCTX "Software\Classes\YuriPDF.PDF" "" "Yuri PDF Document"
  WriteRegStr SHCTX "Software\Classes\YuriPDF.PDF" "FriendlyTypeName" "Yuri PDF Document"
  WriteRegStr SHCTX "Software\Classes\YuriPDF.PDF\DefaultIcon" "" "$INSTDIR\yuri-pdf.exe,0"
  WriteRegStr SHCTX "Software\Classes\YuriPDF.PDF\shell\open\command" "" '"$INSTDIR\yuri-pdf.exe" "%1"'
  WriteRegStr SHCTX "Software\Classes\.pdf\OpenWithProgids" "YuriPDF.PDF" ""
  WriteRegStr SHCTX "Software\Classes\Applications\yuri-pdf.exe\SupportedTypes" ".pdf" ""
  WriteRegStr SHCTX "Software\Classes\Applications\yuri-pdf.exe\shell\open\command" "" '"$INSTDIR\yuri-pdf.exe" "%1"'
  WriteRegStr SHCTX "Software\YuriPDF\Capabilities" "ApplicationName" "Yuri PDF"
  WriteRegStr SHCTX "Software\YuriPDF\Capabilities" "ApplicationDescription" "Free offline PDF viewer and editor"
  WriteRegStr SHCTX "Software\YuriPDF\Capabilities\FileAssociations" ".pdf" "YuriPDF.PDF"
  WriteRegStr SHCTX "Software\RegisteredApplications" "Yuri PDF" "Software\YuriPDF\Capabilities"
  System::Call 'shell32.dll::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
!macroend

!macro NSIS_HOOK_POSTUNINSTALL
  DeleteRegValue SHCTX "Software\RegisteredApplications" "Yuri PDF"
  DeleteRegKey SHCTX "Software\YuriPDF"
  DeleteRegValue SHCTX "Software\Classes\.pdf\OpenWithProgids" "YuriPDF.PDF"
  DeleteRegKey SHCTX "Software\Classes\YuriPDF.PDF"
  DeleteRegKey SHCTX "Software\Classes\Applications\yuri-pdf.exe"
  System::Call 'shell32.dll::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)'
!macroend
