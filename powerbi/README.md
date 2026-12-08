# Power BI model

Three import tables, loaded straight from the CSVs in `../data` (raw GitHub URLs, so a refresh works without a local copy).

| File | Table | Grain |
|---|---|---|
| Hourly.pq | Hourly | month x day type x hour of day |
| Weather.pq | Weather | month x day type x hourly weather |
| Daily.pq | Daily | one row per day of 2011 (adds Rides and TempBand) |

`model.tmdl` holds the columns and DAX measures (display folder **KPIs**): Total Rides, Casual Share %, Avg Rides per Hour, Peak 7 Hours Share %, Night 1-5am Share %, Rides per Hour (Weather), Rain vs Clear %, Avg Rides per Day.

## Build it in Power BI Desktop
1. Get data > Blank query > Advanced editor. Paste each `.pq` file and name the query after the file.
2. Add the measures from `model.tmdl` (or paste the TMDL into a PBIP project / Tabular Editor).
3. Slicers: DayType and Month (a small shared dimension for each keeps all three tables in sync).
4. Visuals in the live version: KPI cards, stacked column of Casual and Registered per hour by Hour, stacked column by Month, column of Rides per Hour by Weather, line of Daily[Rides] by Date, column of Avg Rides per Day by TempBand.

## Numbers it should show (no filters)
Total Rides 1,243,103 · Avg Rides per Day 3,406 · Casual Share 19.9% · Night 1-5am Share 1.7% · Rain vs Clear -44%. With DayType = Working day, Peak 7 Hours Share = 58%.

The web version (`index.html`, GitHub Pages) mirrors the same layout and filters.
