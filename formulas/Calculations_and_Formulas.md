Calculations & Formulas (use in sheet 'Calculations' table named Calc_Tickers)

Column setup: Symbol | Name | Sector | RegularPrice | PrevClose | Volume | MarketCap | CloseDate | 1dRet | 5dRet | 21dRet | 63dRet | RSI14 | MA50 | MA200 | NetMoneyFlow | MomentumScore | RankMomentum

Assumptions:
- Quotes table contains fields: symbol, regularMarketPrice, regularMarketPreviousClose, regularMarketVolume, marketCap
- History table contains Symbol, Date, Close

Examples (structured table formulas assume row is in Calc_Tickers and Quotes/History are Excel tables):

RegularPrice:
= XLOOKUP([@Symbol], Quotes[symbol], Quotes[regularMarketPrice], "", 0)

PrevClose:
= XLOOKUP([@Symbol], Quotes[symbol], Quotes[regularMarketPreviousClose], "", 0)

Volume:
= XLOOKUP([@Symbol], Quotes[symbol], Quotes[regularMarketVolume], 0, 0)

MarketCap:
= XLOOKUP([@Symbol], Quotes[symbol], Quotes[marketCap], 0, 0)

1dRet:
=IF([@PrevClose]=0, NA(), [@RegularPrice]/[@PrevClose]-1)

5dRet (example using AGGREGATE to get nth previous close):
=LET(sym,[@Symbol], lastDate, MAXIFS(History[Date], History[Symbol], sym), idxDate, INDEX(SORT(FILTER(History[Date], History[Symbol]=sym),-1),6), closeNow, XLOOKUP(lastDate, FILTER(History[Date], History[Symbol]=sym), FILTER(History[Close], History[Symbol]=sym)), close5, XLOOKUP(idxDate, FILTER(History[Date], History[Symbol]=sym), FILTER(History[Close], History[Symbol]=sym)), closeNow/close5 - 1)

21dRet & 63dRet: same pattern as 5dRet but change index offset to 22 and 64.

NetMoneyFlow:
= ([RegularPrice] - [PrevClose]) * [Volume]

MA50 (50-day moving average):
- Create a small helper range or use AVERAGE of last 50 closes from History for the symbol. Example LAMBDA-based approach recommended.

RSI14:
- Use a dynamic array formula applied to the symbol's last 15 closes. See checklist for recommended method. Example simplified RSI formula using last 15 closes in cells C2:C16:
=LET(ch, C3:C16 - C2:C15, gains, IF(ch>0,ch,0), losses, IF(ch<0,-ch,0), avgG, AVERAGE(INDEX(gains,SEQUENCE(14,1,1,1))), avgL, AVERAGE(INDEX(losses,SEQUENCE(14,1,1,1))), rs, IF(avgL=0,9999,avgG/avgL), 100 - 100/(1+rs))

MomentumScore (normalized 0..100):
- RawMomentum = 0.20*5dRet + 0.30*21dRet + 0.25*63dRet + 0.15*((RSI14-50)/50) + 0.10*([RegularPrice]/[MA50]-1)
- MomentumScore = PERCENTRANK.INC(AllRawMomentum, RawMomentum) * 100

RankMomentum:
= RANK.EQ([@MomentumScore], Calc_Tickers[MomentumScore], 0)

Sector aggregates (sheet 'Sectors', table Sector_Agg):
AvgMomentum:
= SUMIFS(Calc_Tickers[MomentumScore], Calc_Tickers[Sector], [@Sector]) / COUNTIFS(Calc_Tickers[Sector], [@Sector])

TotalNetFlow:
= SUMIFS(Calc_Tickers[NetMoneyFlow], Calc_Tickers[Sector], [@Sector])

PctAbove50:
= COUNTIFS(Calc_Tickers[Sector],[@Sector], Calc_Tickers[RegularPrice], ">" & Calc_Tickers[MA50]) / COUNTIFS(Calc_Tickers[Sector], [@Sector])

PredictionScore (example normalized 0..1):
- Use: 0.4*Normalized(AvgMomentum) + 0.25*Normalized(MomentumAcceleration) + 0.25*Normalized(TotalNetFlow) + 0.10*Normalized(PctAbove50Change)
- Normalization: map each raw metric to percentile across sectors (use PERCENTRANK.INC)

Market verdict/toggles (sheet 'Breadth')
Advancers = COUNTIFS(Quotes[regularMarketChange], ">0")
Decliners = COUNTIFS(Quotes[regularMarketChange], "<0")
AD_Diff = Advancers - Decliners
PctAbove50_All = COUNTIFS(Calc_Tickers[RegularPrice], ">" & Calc_Tickers[MA50]) / COUNTA(Calc_Tickers[Symbol])

Verdict rule (example):
=IF(AND(AD_Diff>120, PctAbove50_All>0.6),"Bull",IF(OR(AD_Diff< -120, PctAbove50_All<0.4),"Bear","Neutral"))


Tweak weights and thresholds to your taste. The formulas above use structured references; adapt if your table names differ.