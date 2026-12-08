"""Build the dashboard tables from the real Capital Bikeshare hourly data (2011).

Source: the Bikeshare table shipped in the ISLP Python package (pip install ISLP),
which comes from the UCI Bike Sharing Dataset (Fanaee-T and Gama, 2013, CC BY 4.0),
built from Capital Bikeshare (Washington DC) trip history and hourly weather.
8,645 hourly rows for 2011 (a few hours are missing in the source).
"""
import os, pandas as pd
from ISLP import load_data

b = load_data("Bikeshare")
b["Hour"] = b.hr.astype(int)
b["Month"] = b.day.apply(lambda d: (pd.Timestamp("2011-01-01") + pd.Timedelta(days=int(d) - 1)).month)
b["DayType"] = b.workingday.map({1: "Working day", 0: "Weekend or holiday"})
b["Weather"] = b.weathersit.astype(str).replace({"heavy rain/snow": "Rain or snow", "light rain/snow": "Rain or snow",
                                                  "clear": "Clear", "cloudy/misty": "Cloudy or misty"})
out = os.path.join(os.path.dirname(__file__), "..", "data")

# 1) hourly profile: month x day type x hour
h = b.groupby(["Month", "DayType", "Hour"]).agg(Hours=("bikers", "size"), Casual=("casual", "sum"), Registered=("registered", "sum")).reset_index()
h.to_csv(f"{out}/hourly.csv", index=False)

# 2) weather impact: month x day type x weather
w = b.groupby(["Month", "DayType", "Weather"]).agg(Hours=("bikers", "size"), Rides=("bikers", "sum")).reset_index()
w.to_csv(f"{out}/weather.csv", index=False)

# 3) daily totals with the weather that dominated the day
def main_weather(s):
    return s.value_counts().index[0]
d = b.groupby("day").agg(DayType=("DayType", "first"), Weather=("Weather", main_weather), AvgTempC=("temp", "mean"),
                         Casual=("casual", "sum"), Registered=("registered", "sum")).reset_index()
d["Date"] = (pd.Timestamp("2011-01-01") + pd.to_timedelta(d.day - 1, unit="D")).dt.strftime("%Y-%m-%d")
d["AvgTempC"] = (d.AvgTempC * 41).round(1)  # temp is normalised: value / 41 C
d[["Date", "DayType", "Weather", "AvgTempC", "Casual", "Registered"]].to_csv(f"{out}/daily.csv", index=False)
print(len(b), "hours,", int(b.bikers.sum()), "rides")
