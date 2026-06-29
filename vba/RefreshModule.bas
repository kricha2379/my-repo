' RefreshModule.bas
Attribute VB_Name = "modRefresh"
Option Explicit

Sub RefreshAndStamp()
    On Error GoTo ErrHandler
    Application.ScreenUpdating = False
    Application.EnableEvents = False
    ThisWorkbook.RefreshAll
    ' Wait for background queries to complete - set background refresh off in Query Properties for synchronous behavior
    Dim t As Single: t = Timer
    DoEvents
    ' Simple wait - user may increase if many symbols
    Application.Wait Now + TimeValue("00:00:05")
    On Error Resume Next
    ThisWorkbook.Worksheets("Config").Range("B2").Value = Now
    ThisWorkbook.Worksheets("Logs").Range("A1").Value = "LastRefresh: " & Now
    MsgBox "Refresh complete (or started). If queries are large, wait for them to finish.", vbInformation
ExitHere:
    Application.EnableEvents = True
    Application.ScreenUpdating = True
    Exit Sub
ErrHandler:
    MsgBox "Error during Refresh: " & Err.Description, vbExclamation
    Resume ExitHere
End Sub

Private Sub Workbook_Open()
    ' Run refresh on open optionally - comment out if undesired
    Call RefreshAndStamp
End Sub
