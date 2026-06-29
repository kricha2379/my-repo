Checklist — Assemble MarketBreadth_India_USA.xlsm

Follow these steps in Excel for Microsoft 365 to assemble the workbook from the package files.

1) Create new workbook
   - Open Excel 365 and create a new blank workbook.
   - Save immediately as MarketBreadth_India_USA.xlsm (File > Save As > Excel Macro-Enabled Workbook).

2) Create named tables for tickers
   - Add a new sheet named Tickers_US. Paste S&P500 constituents will be imported via Power Query later.
   - Add a new sheet named Tickers_IN.
   - Add a sheet named Quotes, History, Calculations, Sectors, Breadth, Dashboard, Config, Logs.

3) Import Power Queries (Data > Get Data > From Other Sources > Blank Query)
   - Open Advanced Editor and paste the M code from power_queries/Get_SP500_Constituents.pq. Click Done. Name the query Get_SP500_Constituents.
   - Repeat for Get_NIFTY50_Constituents, Quote_Batch, fnFetchHistory (as a function), and History_All. Use the exact filenames as query names.
   - For the Quote_Batch and History_All queries, edit the source reference to use the workbook tables:
       - Create a table named Tickers_All that combines S&P500 and NIFTY50 lists (use Append in Power Query or create Tickers_All sheet and paste combined list).
       - Ensure Indian tickers have the ".NS" suffix (example: TCS.NS) for Yahoo.

4) Load queries to worksheets
   - Load Get_SP500_Constituents to table Tickers_US sheet (Load To > Table > Existing Worksheet).
   - Load Get_NIFTY50_Constituents to Tickers_IN sheet.
   - Load Quote_Batch to Quotes sheet.
   - Load History_All to History sheet.

5) Create Calculations table
   - On Calculations sheet, create an Excel table named Calc_Tickers with columns: Symbol, Name, Sector, RegularPrice, PrevClose, Volume, MarketCap, CloseDate, 1dRet, 5dRet, 21dRet, 63dRet, RSI14, MA50, MA200, NetMoneyFlow, MomentumScore, RankMomentum.
   - Use XLOOKUP or INDEX/MATCH to pull latest values from Quotes and History tables.

6) Paste formulas
   - Open formulas/Calculations_and_Formulas.md and copy each formula into the corresponding column. Formulas use structured references to table names above.

7) Create Sectors aggregation
   - On Sectors sheet, create table Sector_Agg with columns: Sector, AvgMomentum, TotalNetFlow, PctAbove50, PredictionScore.
   - Use formulas to compute sector-level metrics using SUMIFS/AVERAGEIFS over Calc_Tickers.

8) Add Dashboard visuals
   - Use PivotTables, conditional formatting, and charts to build the Dashboard sheet:
     - Sector heatmap (Sector vs AvgMomentum colored green/red)
     - Top 10 stocks by Momentum and by NetMoneyFlow
     - Market Verdict cell: use formulas from Breadth sheet to display Bull/Neutral/Bear and reasons.

9) Import VBA module
   - Open Visual Basic Editor (Alt+F11). Right-click on the project > Import File... and import vba/RefreshModule.bas.
   - Save workbook.

10) Test refresh
   - In Excel, run Data > Refresh All (or run the RefreshAndStamp macro) and wait for queries to complete. If background refresh is enabled disable it in Query Properties so RefreshAll waits.
   - Verify Quotes and History tables populate and formulas compute.

11) Optional: Schedule automatic refresh
   - Follow scheduling/TaskScheduler_instructions.md to create a Windows Task Scheduler job that opens this workbook each morning (Workbook_Open runs the macro to RefreshAll and stamp the time).

12) Finalize and commit
   - Once satisfied, you can add the final .xlsm to this repo (upload via GitHub web UI) so others can download the built workbook.

If anything fails during the import (Wikipedia tables sometimes change), open the query in Advanced Editor and adjust the table index or column mappings as needed. If you want, I can walk you through the three problematic steps interactively.