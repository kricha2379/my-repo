// Get_NIFTY50_Constituents.pq
let
  Source = Web.Page(Web.Contents("https://en.wikipedia.org/wiki/NIFTY_50")),
  Tables = Source[Data],
  Pick = Table.SelectRows(Tables, each List.Contains(Table.ColumnNames(_),"Company") or List.Contains(Table.ColumnNames(_),"Symbol")),
  FirstTable = Pick{0}[Data],
  Rename = FirstTable,
  Keep = Table.SelectColumns(Rename, List.Intersect({Table.ColumnNames(Rename), {"Symbol","Company","Industry","Sector","Company name"}}))
in
  Keep