// fnFetchHistory.pq
(SYMBOL as text, Range as text) as table =>
let
  range = if Range = null then "1y" else Range,
  url = "https://query1.finance.yahoo.com/v8/finance/chart/" & SYMBOL & "?range=" & range & "&interval=1d",
  raw = Web.Contents(url, [Timeout=#duration(0,0,5,0)]),
  json = Json.Document(raw),
  chart = json[chart],
  result = chart[result]{0},
  timestamps = result[timestamp],
  indicators = result[indicators],
  quote = indicators[quote]{0},
  closes = quote[close],
  opens = quote[open],
  highs = quote[high],
  lows = quote[low],
  volumes = quote[volume],
  rows = List.Zip({timestamps, closes, opens, highs, lows, volumes}),
  tableRows = List.Transform(rows, each
      let ts = _{0},
          dt = DateTime.From(Date.AddSeconds(#datetime(1970,1,1,0,0,0), Number.From(ts))),
          close = _{1},
          open = _{2},
          high = _{3},
          low = _{4},
          vol = _{5}
      in [Symbol = SYMBOL, Date = DateTime.Date(dt), Open = open, High = high, Low = low, Close = close, Volume = vol]
  ),
  tbl = Table.FromRecords(tableRows)
in
  tbl