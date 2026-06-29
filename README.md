# MarketBreadth_India_USA - Build Package

This repository contains a ready-to-use package to build a macro-enabled Excel workbook (MarketBreadth_India_USA.xlsm) that pulls free market data (Yahoo Finance + Wikipedia) via Power Query and calculates market breadth, sector/stock momentum, money flow, and a next-week sector prediction score for India (NIFTY50) and USA (S&P500).

What I included
- README.md (this file)
- checklist.md — exact step-by-step assembly instructions to create the .xlsm in Excel 365 (takes ~10 minutes).
- power_queries/ — Power Query M scripts you can copy/paste into Excel's Power Query Advanced Editor.
  - Get_SP500_Constituents.pq
  - Get_NIFTY50_Constituents.pq
  - Quote_Batch.pq
  - fnFetchHistory.pq
  - History_All.pq
- vba/RefreshModule.bas — VBA module to import with RefreshAndStamp and Workbook_Open code.
- formulas/Calculations_and_Formulas.md — exact Excel formulas, table names, named ranges, and layout for the Calculations, Sectors, Breadth and Dashboard sheets.
- scheduling/TaskScheduler_instructions.md — how to schedule an automatic morning refresh using Windows Task Scheduler and the macro.

How to use
1. Clone or download this repo to your machine.
2. Follow checklist.md to create the MarketBreadth_India_USA.xlsm workbook in Excel 365 by pasting the Power Query code and formulas and importing the VBA module.
3. Save as MarketBreadth_India_USA.xlsm and enable macros.
4. Optionally schedule auto-refresh using Task Scheduler (instructions included).

Notes & caveats
- This package does NOT include a pre-built .xlsm because I cannot generate and upload Excel binaries from this environment. Instead you get all components to produce it locally.
- Data sources: Yahoo Finance JSON endpoints and Wikipedia. Yahoo symbols for Indian tickers generally require suffix `.NS` (instructions in checklist.md).
- For performance, the workbook defaults to 6 months of history per symbol.
- When you open the finished .xlsm for the first time, allow macros and enable content so the auto-refresh macro can run.

If you want, after you build the .xlsm locally you can push the binary into this repo and I can add tests or a GitHub Actions template to regenerate it later.

Commit created by: GitHub Copilot assistant
