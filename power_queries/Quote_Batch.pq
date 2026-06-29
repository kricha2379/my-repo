// Quote_Batch.pq
let
  // Replace this with a reference to your Tickers table when you create the query
  SymbolsList = Excel.CurrentWorkbook(){[Name="Tickers_All"]}[Content][Symbol],
  BatchSize = 60,
  Batches = List.Split(SymbolsList, BatchSize),

  GetBatch = (symList as list) =>
    let
      symText = Text.Combine(symList, ","),
      url = "https://query1.finance.yahoo.com/v7/finance/quote?symbols=" & symText,
      raw = Web.Contents(url, [Timeout=#duration(0,0,2,0)]),
      json = Json.Document(raw),
      results = json[quoteResponse][result],
      tbl = Table.FromList(results, Splitter.SplitByNothing(), null, null, ExtraValues.Error),
      expand = Table.ExpandRecordColumn(tbl, "Column1", Record.FieldNames(results{0}))
    in
      expand,

  All = List.Transform(Batches, each GetBatch(_)),
  Combined = List.Combine(All),
  TableOut = if List.IsEmpty(Combined) then #table({}, {}) else Table.FromRecords(Combined)
in
  TableOut