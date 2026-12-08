// Daily rides with the weather that dominated the day and average temperature
let
    Source = Csv.Document(Web.Contents("https://raw.githubusercontent.com/mail4rahulwork-sketch/bikeshare-demand-drivers-powerbi/main/data/daily.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.None]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(Promoted, {{"Date", type date}, {"DayType", type text}, {"Weather", type text}, {"AvgTempC", type number}, {"Casual", Int64.Type}, {"Registered", Int64.Type}}),
    Rides = Table.AddColumn(Typed, "Rides", each [Casual] + [Registered], Int64.Type),
    TempBand = Table.AddColumn(Rides, "TempBand", each if [AvgTempC] <= 5 then "1. Under 5 C" else if [AvgTempC] <= 10 then "2. 5-10 C" else if [AvgTempC] <= 15 then "3. 10-15 C" else if [AvgTempC] <= 20 then "4. 15-20 C" else if [AvgTempC] <= 25 then "5. 20-25 C" else if [AvgTempC] <= 30 then "6. 25-30 C" else "7. 30+ C", type text)
in
    TempBand
