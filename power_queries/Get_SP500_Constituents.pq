// Get_SP500_Constituents.pq
let
  Source = Web.Page(Web.Contents("https://en.wikipedia.org/wiki/List_of_S%26P_500_companies")),
  Data = Source{0}[Data],
  Table = Table.RenameColumns(Data, {{"Symbol", "Symbol"}, {"Security", "Name"}, {"GICS Sector", "Sector"}}),
  Keep = Table.SelectColumns(Table, {"Symbol","Name","Sector"})
in
  Keep