Task Scheduler instructions — auto-refresh MarketBreadth_India_USA.xlsm on Windows

1) Prepare workbook
   - Ensure Workbook_Open in VBA calls RefreshAndStamp (vba/RefreshModule.bas contains the module). Save workbook as .xlsm and enable macros.

2) Create a small batch (.bat) file to open Excel and the workbook (example openWorkbook.bat):
   """
   @echo off
   start "" "C:\Program Files\Microsoft Office\root\Office16\EXCEL.EXE" "C:\path\to\MarketBreadth_India_USA.xlsm"
   """
   - Adjust the Office path if your install differs and set the correct workbook full path.

3) Create a scheduled task
   - Open Task Scheduler > Create Task...
   - Name: MarketBreadth Morning Refresh
   - Triggers: New > Daily > Set time (e.g., 07:00 AM) > Enabled
   - Actions: New > Action: Start a program > Program/script: path to the .bat file created above
   - Conditions/Settings: Uncheck "Start the task only if the computer is on AC power" if desired. Check "Run whether user is logged on or not" if you want headless behavior.

4) Security: If "Run whether user is logged on or not" is used, the scheduled task will run under your credentials; ensure your machine is unlocked or that Excel can run in background for that account.

5) Test: Run the task manually from Task Scheduler and confirm Excel opens and the macro runs, refreshing queries and stamping the LastRefresh cell.

Notes:
- For full automation without the UI, consider Power Automate Desktop or an always-on VM with Excel installed.
- If queries take long, increase wait time in RefreshAndStamp or disable background refresh so the macro waits until queries finish.
