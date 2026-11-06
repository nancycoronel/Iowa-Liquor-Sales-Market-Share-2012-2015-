# Iowa Liquor Sales Market Share 2012-2015

![imagealt](https://github.com/nancycoronel/Iowa-Liquor-Sales-Market-Share-2012-2015-/blob/main/width_800.png?raw=true)

I analyzed the Iowa Liquor Sales dataset from 2012 to 2015 to evaluate market share dynamics and assess vendor performance. The analysis focused on identifying the top-performing and lowest-performing vendors by market share, while determining whether retail price adjustments effectively drive market share growth or erode product volume.

# Project Background
I analyzed the Iowa liquor sales dataset from 2012 to 2015 to evaluate which vendors are losing the most sales market share compared to competitors and identify if adjusting prices could help relieve the loss of sales market. This analysis focused on sales, volume, vendors and categories to identify which vendors lost the most share of sales compared to those who gained the most  to determine what contributed to the loss and if dropping prices and retail price were the ultimate driver of increased share of sales. The state of Iowa has encountered a total of 1,048,575 invoice lines with 1,048,507 unique invoice lines with the average $14.00 retail price across 2012-2015. The state of Iowa Liquor Sales data spans through many dimensions and metrics including sales, volume(L), price, vendors and categories.
Reporting to The Iowa Alcoholic Beverages Division, an in-depth analysis was conducted to evaluate the worst-performing vendors’ liquor sales share compared to competitors, and to determine whether prices should be adjusted to help market share, using 2012-2015 sales, volume (L), price, vendor, and category data. This comprehensive review provides insights that The Iowa Alcoholic Beverages Division and vendors themselves can utilize to make comprehensive decisions to determine if price adjustments would optimize sales share for Iowa Liquor Vendors. 

The key insights and recommendations focus on the following areas.
1. Sales Share – The percentage of total Iowa liquor sales held by each vendor and category, used to identify which vendors are losing market share compared to prior years.
2. Volume Share– Investigating the percentage of total Iowa liquor volume held by each vendor and categories to identify which vendors are losing volume share compared to prior years.
3. Price Change- Analyze which categories had high price changes among vendors to evaluate whether those changes are linked to lower sales share. 

Targeted SQL queries regarding various business questions can be found here [Deep_Analysis](02_Deep_Analysis.sql)
An interactive Tableau dashboard used to report and explore closure trends can be found here [Interactive Dashboard](https://public.tableau.com/app/profile/nancy.coronel/viz/WhatHappenedtoOurTopVendorUncoveringDeclineInSalesInAThrivingIowaLiquorMarket-NancyCoronel/Dashboard1.)

# Data Structure & Initial Checks Dataset Structure and ERD (Entity Relationship Diagram).

The database structure consists of one table. The Iowa Liquor Sales table holds 1,048,575 rows, of which 1,048,507 have a unique invoice number. The remaining 68 rows have no invoice number.

A description of the table is as follows: 

<img width="259" height="543" alt="Untitled" src="https://github.com/user-attachments/assets/460b214f-0ce7-4493-b926-ecfcba2d737e" />

# Executive Summary
Overview of Findings
After identifying that Wilson Daniels Ltd experienced the largest decline in total market share, dropping 1.24 percentage points (from 2.06% to 0.82%). We also see, Sazerac Co emerged as the top performing vendor, leading the market with a 2.18 percentage point increase in market share. Digging deeper into their most common category sold, Straight Rye Whiskies reveals that pricing reduction strategy alone does not dictate market performance. For example, Wilson Daniels implemented a modest price increase of $1.10 yet suffered the sharpest product level decline across all vendors—losing 15.74 points in market share and 16.33% in volume share. Meanwhile, Sazerac Co successfully doubled its price by $2.64 while expanding its market share by 0.84 points and volume share by 0.75%. Retail price positioning also fails to explain this difference in performance, Wilson Daniels’ Straight Rye Whiskies averages a $36.19 retail price, closely matching Sazerac Co at $37.15. This suggests consumer demand is driven by factors beyond base pricing and its changes, such as brand equity or distribution networks. The following sections will explore these vendors and products along its prices and its contributing factors and highlight key opportunity areas for improvement. An overview page from the Iowa Liquor Sales dashboard is displayed below if dropping prices and retail price were the ultimate driver of increased share of sales and further visual examples are included throughout the report. The entire interactive dashboard can be accessed here [Interactive Dashboard](https://public.tableau.com/app/profile/nancy.coronel/viz/WhatHappenedtoOurTopVendorUncoveringDeclineInSalesInAThrivingIowaLiquorMarket-NancyCoronel/Dashboard1.)

<img width="1082" height="376" alt="top and worst sales share" src="https://github.com/user-attachments/assets/f9c6af36-1a92-4dba-ad75-4001aef15990" />

# Insights Deep Dive
### Sales Share Performance
1. Worst Performing Vendors.
   - Wilson Daniels Ltd. experienced the largest decline in vendor-level sales share, falling from 2.05% in 2012 to 0.82% in 2015 (−1.24 percentage points), despite a $5.90 decrease in average retail price per liter to $26.79.
   - MHW Ltd and Luxco St Louis come to a near tie with a (-1.10 pts, -1.07 pts) sales change.
      - MHW Ltd. saw its sales market share decline from 2.31% in 2012 to 1.21% in 2015 (−1.10 percentage points), at a $1.34 increase in average retail price per liter to $26.66.
      - Luxco St. Louis is the 6th vendor with largest sales share across all market share and yet is among the top declined sales share in 2015 from 7.45% in 2012 to 6.38% in 2015 (−1.07 percentage points), despite only a $0.22 increase in average retail price per liter to $7.47.
   - Some vendors have low price per liters and yet have low performing sales changes like Luxco St Louis.
2. Competitors who have higher market sales change show consistent volume decrease with increase of price per liter. Suggesting top competitors are prioritizing sales market rather than volume.
   - Sazerac Co Inc showed the largest loss in volume of -2.20% and an increase of sales share of 2.18 pts with an increase of $1.13 per liter to $13.39. This pattern of volume loss is shown across most vendors with the largest share growth, who are trading volume for higher sales market share.
   - Largest sales share growth vendors typically see lower average price per liter compared to lower performing vendors that possibly allow their price increases to be unnoticed or incomparable to their competitors despite less demand per product.
3. Wilson Daniels, Straight Rye Whiskies saw the biggest drop in share sales from 92.30% in 2012 to 76.55% in 2015 (−15.74 pts).
4. Sazerac Co Inc | Whiskey Liqueur Wins.
   - Sales share increased by 31.53 pts along with volume growing to 32.27% while price had a slight increase of $0.10 to $16.30. They sold more while increasing products a few cents more.
5. Wilson Daniels Ltd.’s Decanters & Specialty Packages category saw the second largest decline in sales share (−2.10 pts) despite nearly a $6 decrease in average retail price per liter to $46.03. They sold less while cutting the most price.

# Vendor Volume Performance
1. Volume trends alone don’t explain sales share decline.
   - Wilson Daniels Ltd. has the largest drop in sales share of -1.24 pts with an increase in volume of 0.42% despite a decrease of price per liter of nearly -$6 to $26.79. Sold less despite a cut in price.
   - Luxco St. Louis experienced a 1.7% increase in volume demand after a minor price increase of $0.22 (bringing its retail price to $7.47). Yet it remains one of the lowest performing vendors in sales share, losing -1.07 points. This strongly suggests that a low price per liter, or an insufficient price increase, is a primary factor driving down sales share growth despite high product demand.
2. Straight Rye Whiskies is the biggest contributor to Wilson Daniels loss of sales share while having the largest drop in volume share of -16.33% with the average retail price per liter, increasing by $1.06 to $36.19. As price increased, sales decreased.
4. Wilson Daniels' Decanters & Specialty Packages demand issue.
   - Despite a drop in average price per liter of ~$6 (bringing its price per liter to $ 46.03), volume fell -0.71% taking a toll on sales share by -2.10 pts, suggesting that price reductions alone may not be enough to improve performance.

# Price Change:
1. Top declining market share categories have the highest average price per liter ($36-$51) while Misc Imported Cordials & Liqueurs is the exception. It saw a 0.28 pts increase in sales and 0.22% in volume with an increase in average price of $1.74 (bringing its price per liter to $34.41), suggesting not all high prices contribute to loss of market for vendors.
2. Growth or decline in price change does not explain changes in sales share.
   - Wilson Daniels, Vodka 80 Proof had an increase in price per liter of $0.18 to $9.85 while sales (0.26 pts) and volume (0.26%) increased.
   - Wilson Daniels, Decanters & Specialty Packages had the largest drop in price per liter nearly $6 to $46.03 yet volume demand did not follow, dropping -0.71% while sales share dropped at (-2.10 pts).
   - Suggesting that the impact of price changes on sales market share depends heavily on the specific product category.
4. Sazerac Co Inc | Straight Rye Whiskies gained share by raising prices.
   - Volume increased 0.75% and rose in price change ($2.62) bringing its price per liter to $37.15 and saw an increase in share (0.84 pts). This suggests Sazerac may have pricing power in Straight Rye Whiskies, as sales share and volume increased alongside a price increase.
5. Wilson Daniels Ltd. | Straight Rye Whiskies underperformed.
   - Saw the worst drop in sales share (-15.74 pts) and a major drop in volume (-16.33%) with an average increase of $1.06 in price (bringing its price per liter to $36.19), suggesting raising the price to a considerably high end product coincided with a large volume loss.
   - Wilson Daniels Straight Rye Whiskies isn't priced above competitors sitting at $36 so price likely doesn't explain its share loss compared to Sazerac Co Inc who is similar price at $37 yet saw the largest sales share increase. 
      - William Grant And Sons Inc has high premium price sitting at $97 yet saw 0.16 pts increase in sales share.
6. Decanters, Wilson Daniels carries higher end products that average price per liter to $46.03 compared to Decanters, Sazerac Co Inc $8.25.

<img width="863" height="385" alt="should price be adjusted" src="https://github.com/user-attachments/assets/5c404240-7578-4cba-a010-cb2ed67d1593" />

<img width="885" height="389" alt="straight rye whiskies" src="https://github.com/user-attachments/assets/3ac49375-48ed-46e1-ab37-9bfccf5ce951" />

# Recommendations:
Based on the uncovered insights, here are actionable points that the state of Iowa can take away from the analysis.

1. Wilson Daniels should investigate whether product availability, distribution coverage, or consumer demand contributed to its declining sales share before making further price reductions.
2. Evaluate pricing competitiveness within individual product categories and consider targeted adjustments rather than broad price reductions across the portfolio.
3. Use Sazerac's performance, particularly in Straight Rye Whiskies, to identify competitive advantages and opportunities for Wilson Daniels to improve its market position.
4. Review categories experiencing declining sales and volume share, particularly higher-priced categories, to determine whether their pricing and market positioning remain competitive.
5. Track both sales and volume to distinguish revenue growth from actual volume growth and identify changes in vendor performance.

# Limitations:

1: No cause shown. The data shows share and price moved together, not that price caused the change.

2: Only two years compared (2012 vs. 2015). One comparison can’t show a trend.

3: No profit or cost data, so you can’t say whether a price change would pay off.
