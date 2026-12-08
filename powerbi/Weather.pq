// Rides and hours by month, day type and hourly weather
let
    Source = Csv.Document(Web.Contents("https://raw.githubusercontent.com/mail4rahulwork-sketch/bikeshare-demand-drivers-powerbi/main/data/weather.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.None]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(Promoted, {{"Month", Int64.Type}, {"DayType", type text}, {"Weather", type text}, {"Hours", Int64.Type}, {"Rides", Int64.Type}})
in
    Typed
