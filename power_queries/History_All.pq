// History_All.pq
let
  Symbols = Excel.CurrentWorkbook(){[Name="Tickers_All"]}[Content][Symbol],
  Fn = (s) => fnFetchHistory(s, "6mo"),
  Tables = List.Transform(Symbols, each Fn(_)),
  Combined = Table.Combine(Tables)
in
  Combined