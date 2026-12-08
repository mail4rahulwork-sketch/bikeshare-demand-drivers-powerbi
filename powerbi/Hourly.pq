// Rides by month, day type and hour of day
let
    Source = Csv.Document(Web.Contents("https://raw.githubusercontent.com/mail4rahulwork-sketch/bikeshare-demand-drivers-powerbi/main/data/hourly.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.None]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(Promoted, {{"Month", Int64.Type}, {"DayType", type text}, {"Hour", Int64.Type}, {"Hours", Int64.Type}, {"Casual", Int64.Type}, {"Registered", Int64.Type}}),
    Rides = Table.AddColumn(Typed, "Rides", each [Casual] + [Registered], Int64.Type)
in
    Rides
