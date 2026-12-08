# Rides swung from 431 to 6,043 a day. What actually drives demand? (bike-share demand analysis)

**Live dashboard:** https://mail4rahulwork-sketch.github.io/bikeshare-demand-drivers-powerbi/

![Dashboard](dashboard.png)

## The business question
Daily rides on a city bike-share swung from 431 to 6,043 in one year. An operations head planning fleet size, bike rebalancing and maintenance would ask: is this weather we can't control, or patterns we can plan around? And where should the effort go first?

## Data
Real hourly usage of Capital Bikeshare (Washington DC) for all of 2011: **1,243,103 rides over 8,645 hours**, split into casual (pay-as-you-go) riders and registered members, with hourly weather. Source: UCI Bike Sharing Dataset (Fanaee-T and Gama, 2013, CC BY 4.0), as shipped in the `ISLP` Python package. A few hours are missing in the source.

## What the data shows
1. **Two different businesses run on the same bikes.** On working days, **58% of rides** happen in 7 commuter hours (7 to 9 am and 4 to 7 pm), peaking at 395 rides an hour at 5 pm. On weekends and holidays demand is one flat midday hump and **a third of riders are casual** (14% on working days).
2. **Season beats weather.** June had **3.8x** January's rides. Casual riders swung **12x** across the year; members only 3x.
3. **Rain hurts the hour, not the year.** Rides per hour drop **44%** in rain or snow (about the same within a month, so it isn't just winter). But the 20 mostly-rainy days cost only about **3%** of the year's rides against clear days in the same month and day type.
4. **Temperature is a steady lever.** Days averaging under 5 C saw about 1,100 rides; 25 to 30 C days about 4,600.
5. **There is a natural maintenance window.** 1 to 5 am carries **1.7%** of rides.

## Recommendation
- Plan the fleet with **two demand profiles**, not one daily average: commuter docks stocked before 7 am and 4 pm on working days, leisure areas from late morning on weekends.
- Treat **casual riders as a seasonal product**: membership offers in April to June, when casual demand is high and about to convert or churn.
- Use weather for **same-day tactics only** (fewer rebalancing runs on rain days); don't build the annual plan around it.
- Schedule bike and dock maintenance **1 to 5 am**.

The same approach carries to any operation with hourly demand: delivery slots, support queues, store footfall. Split the demand into its real customer groups first, then decide what is controllable.

## Repo contents
| Path | What it is |
|---|---|
| `index.html` | Live web version (Chart.js) with Day type and Month slicers |
| `data/` | Aggregated tables used by the dashboard and Power BI |
| `analysis/build_data.py` | Rebuilds `data/` from the source (`pip install ISLP pandas`) |
| `powerbi/` | Power Query (M) files, TMDL model with DAX measures, build notes |
| `dashboard.png` | Screenshot |

Built by Rahul, Business Analyst.
