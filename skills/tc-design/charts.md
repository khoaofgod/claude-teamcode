# Charts and data visuals

Numbers in a table make people work. A good chart lets them see the answer in a second. Every admin page, and every user page about stats or reports, shows its data as visuals first and as a table second.

## Admin page layout
From top to bottom:
1. A compact header band: the title, the date range, filters.
2. Key numbers: 3-5 cards. Each has a label, a large number, the change against the previous period (an arrow, a color and the percent), and a tiny trend line.
3. The main chart: the trend that matters most, wide.
4. Breakdowns: 2 or 3 smaller charts side by side (by type, by source, by status).
5. The table with the details: search, sort, paging, export.
The date range and filters change every chart together.

## User stats and report pages
1. Say the insight in words first: "You read 5 days this week, 2 more than last week."
2. Then the chart that shows it.
3. Then the details. Celebrate progress (a streak, a goal reached) with a small animation.

## Pick the chart by the question
| Question | Chart |
|---|---|
| How did it change over time? | Line, or area for totals |
| Which is biggest? | Horizontal bars, sorted |
| What share is each part? | Stacked bar, or a ring with 5 parts at most |
| How close to the goal? | Progress bar or ring |
| Where do people drop off? | Funnel bars |
| When is it busy? | Heat map by day and hour |
| How are values spread? | Histogram |
| Are two things linked? | Scatter plot |
| One number and its trend? | Big number with a tiny trend line |
| Steps in a process? | A simple step or timeline diagram |
Never 3D. Never a pie with many slices. Avoid two different scales on one chart.

## Style
- Colors come from the palette (color-theme.md): the primary for the main series, a neutral for the comparison, the accent for the one thing to notice. For categories, 5 or 6 colors at most, different in lightness as well as hue.
- Status colors only when the meaning is status (good, warning, bad).
- Faint horizontal grid lines only. No border around the chart. Muted 12 px axis labels.
- Label lines directly at their end when you can, instead of a legend.
- Lines 2 px, with a soft same-hue fade below. Mark the latest point. Bars have 4 px rounded tops.
- Tooltips are small cards in the design system: the date, the value, the change.
- Format numbers for people: 1.2k, $4,300, 12%. Use the user's language and time zone.
- Each chart sits in the chart-frame component: a title that states the question, an optional subtitle with the period, and the chart.

## States
- Loading: a skeleton in the shape of the chart.
- Empty: a friendly line and one action ("No sales yet. Share your link."), never a blank box.
- Not enough data: say so, and show what there is.
- Error: a short message and a retry button.

## Motion
- Charts draw once when they come into view (600-900 ms). Key numbers count up.
- On a filter change, shapes move to their new values in about 300 ms.
- On hover, highlight one series and dim the others.

## Phone
- Charts take the full width, 220-280 px high, with fewer axis labels.
- Key numbers: 2 per row, or one swipeable row.
- Long time series: show a shorter range by default, with a switch for more.
- Tables become cards.
- Tooltips open on tap.

## Access for everyone
- Never rely on color alone: add labels, markers or patterns.
- Give each chart a one-line text summary for screen readers, and a way to see the numbers as a table.

## Libraries
Use the project's chart library. If there is none, pick one and use it everywhere: Recharts for React, Chart.js for simple needs, ECharts for rich admin dashboards. Wrap it in the chart-frame component with the theme's colors and fonts, so every chart matches.

## Data
- The server does the math. The page only draws.
- Put each chart's endpoint in the ticket's Contract: the range, the interval, the points, the total and the previous-period total (see tc-enterprise, api.md).
- A Worker builds the endpoint. You build the chart against the Contract first, with sample data in the same shape.
