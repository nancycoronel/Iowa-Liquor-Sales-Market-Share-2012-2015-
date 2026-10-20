# Iowa-Liquor-Sales-Market-Share-2012-2015-

![imagealt](https://github.com/nancycoronel/Iowa-Liquor-Sales-Market-Share-2012-2015-/blob/main/width_800.png?raw=true)

I analyzed the Iowa liquor sales dataset from 2012 to 2015 to evaluate which vendors are losing the most sales market share compared to competitors and identify if adjusting prices could help. This analysis focused on sales, volume, vendors and categories to identify which vendors lost the most share of sales compared to those who gained the most to determine if prices were the ultimate driver of increased share of sales. The state of Iowa has encountered a total of 1,048,575 invoice lines with 1,048,507 unique invoice lines with the average $14.00 retail price across 2012-2015. The state of Iowa Liquor sales data spans through many dimensions and metrics including sales, volume(L), price, vendors and categories.

Reporting to the State of Iowa, an in depth analysis was conducted to evaluate Iowa worst performing vendors liquor sales share compared to competitors and determine if prices should be adjusted to help market share based from 2012 to 2015 sales, volume(L), price, vendors, category and items. This comprehensive review provides insights that The Iowa Alcoholic Beverages Division and vendors themselves can utilize to make comprehensive decisions to determine if price adjustments would optimize sales share for Iowa Liquor Vendors. The key insights and recommendations focus on the following areas.

**Northstar Metrics**

1.Sales Share – Focusing on the key metric of total sales share among vendors, categories and products.

2.Category– Analyzing which categories have the largest share of sales, liters and the impact on vendors to inform strategic vendor decisions.

3.Vendor– Evaluating vendor types and performance within each vendor to identify areas of best/worst sales share compared to price change and liter share performance.

4.Price- Analyze which products hold higher price change in among categories and evaluate if high price changes are contributors to low sales share.



Dataset Structure and ERD (Entity Relationship Diagram)
The database structure consists of one table. The Iowa Liquor Sales table holds 1,048,575 rows, of which 1,048,507 have a unique invoice number. The remaining 68 rows have no invoice number.



# Sales Share Performance:
**Worst Performing Vendors**

1. Wilson Daniels Ltd. experienced the largest decline in vendor-level sales share, falling from 2.05% in 2012 to 0.82% in 2015 (−1.24 percentage points), despite a $5.90 decrease in average retail price per liter to $26.79.

**MHW Ltd and Luxco St Louis come to a near tie with a (-1.10 pts, -1.07 pts) sales change.**
1. MHW Ltd. saw its sales market share decline from 2.31% in 2012 to 1.21% in 2015 (−1.10 percentage points), at a $1.34 increase in average retail price per liter to $26.66.**
2. Luxco St. Louis saw its sales market share decline from 7.45% in 2012 to 6.38% in 2015 (−1.07 percentage points), despite only a $0.22 increase in average retail price per liter to $7.47.
**Some vendors have low price per liters and yet have low performing sales changes like Luxco St Louis.**

**Competitors who have higher market sales change show consistent volume decrease with increase of price per liter. Suggesting top competitors are prioritizing sales market rather than volume.**
1. Sazerac Co Inc showed the largest loss in volume of -2.20% and an increase of sales share of 2.18 pts with an increase of $1.13 per liter to $13.39. A pattern of loss of volume shown across most high share vendors at the expense of higher sales market increase.
2. High sales share performing vendors typically see lower average price per liter compared to lower performing vendors that possibly allow their price increases to be unnoticed or uncomparable to their competitors despite less demand per product.

**Volume trends alone don't explain sales share decline.**
1. Wilson Daniels Ltd. has the largest drop in sales share of -1.24 pts with an increase in volume of 0.42% despite a decrease of price per liter of nearly -$6 to $26.79.
2. Luxco St Louis has a high volume demand increase of 1.7% and an increase per liter of $0.22 to only $7.47 yet is one of the lowest sales share vendor performers with -1.07 pts, pointing that demand for low performing sales share vendors is not the sole reason for low sales share change.

# Key takeaway and Recommendations
Don't rush changing prices. Increase price change does not work across all vendors and product lines
1. Straight Rye Works great for Sazerac, our best vendor with sales change (0.84 pts), volume (0.75%) and price increase ($2.62) to $37.15.
2. Wilson Daniels, the worst-performing vendor by overall sales-share change, saw its Straight Rye Whiskies volume decline by 16.33% and category-level sales share fall by 15.74 percentage points, with a $1.06 an increase in average retail price per liter to $36.19.

Don’t use price cuts to fix Decanters & Specialty Packages. A ~$6 cut didn’t bring volume back, so look at placement, seasonality, or whether the items were delisted.

Diversify Wilson Daniels beyond Straight Rye. Misc Imported Cordials & Liqueurs grew despite a $1.74 price increase to $34.41, which suggests room to build product lines with similar pricing.

Sazerac: confirm Whiskey Liqueur growth is profitable. Share rose 31.53 pts on a $0.10 price cut to $16.30, so check margins.

# Category Performance
Straight Rye Whiskies biggest contributor to Wilson Daniels loss of sales share.

Straight Rye Whiskies contributed the largest decline in Wilson Daniels’ category-level sales share
1. Saw the biggest drop in share sales from 92.30% in 2012 to 76.55% in 2015 (−15.74 pts). 
2. Volume also declined by 16.33%, while the average retail price per liter increased by $1.06 to $36.19.

Wilson Daniels Ltd.’s Decanters & Specialty Packages category saw the second-largest decline in sales share (−2.10 pts) despite  nearly a $6 decrease in average retail price per liter to $46.03. 

Top worst performing market share categories have the highest average price per liters (36-51) while Misc Imported Cordials & Liqueurs are the exception it saw a 0.28 pts increase in sales and 0.22% in volume with an increase in average price of $1.74 to $34.41, suggesting not all high prices mean loss of market for vendors.

Price change does not explain changes in sales share.
1. Vodka 80 Proof had an increase in price per liter of $0.18 to $9.85 while sales (0.26 pts) and volume (0.26%) increased.
2. Decanters & Specialty Packages have the largest drop in price per liter nearly $6 to $46.03 yet volume demand did not follow, dropping -0.71% while sales share dropped at (-2.10 pts).
3. Suggesting that higher average price per liter could have an impact on sales market change.
 
#Vendors category tradeoffs 
Sazerac Co Inc | Whiskey Liqueur Wins.
1.Sales share increased by 31.53 pts along with volume grew 32.27% while price had slight increase of $0.10 to $16.30. They sold more while 
increasing products a few cents more.

Sazerac Co Inc | Straight Rye Whiskies gained share by raising prices.
1. Volume increased 0.75% and a rise in price change ($2.62) per liter to $37.15 and they still saw an increase in share (0.84 pts). This suggests Sazerac may have pricing power in Straight Rye Whiskies, as sales share and volume increased alongside a price increase.

Wilson Daniels Ltd. | Straight Rye Whiskies underperformed.
1. Saw the worst drop in sales share (-15.74 pts) and a major drop in volume (-16.33%) with a average increase of $1.06 per liter to $36.19, suggesting raising the price to a considerably high end product coincided with a large volume loss.
2. The price increase to expensive items coincided with declines in volume and sales share, but further investigation is needed to identify other contributing factors.

Decanters & Specialty Packages demand issue.
1. Despite a drop in average price per liter of -$5.97 to $ 46.03, volume fell -0.71% taking a toll on sales share by -2.10 pts, suggesting that price reductions alone may not be enough to improve performance. 

Decanters, Wilson Daniels carries higher end products that average price per liter to $46.03 compared to Decanters, Sazerac Co Inc $8.25.


# Recommendations
1. Based on the uncovered insights, here are actionable points that the state of Iowa can take away from the analysis.
2. Investigate Wilson Daniels’ Straight Rye before changing price again. This single category drives the vendor’s largest decline. Check distribution losses, shelf space, and competitor promotions.
3.Don’t use price cuts to fix Decanters & Specialty Packages. A ~$6 cut didn’t bring volume back, so look at placement, seasonality, or whether the items were delisted.
4. Diversify Wilson Daniels beyond Straight Rye. Misc Imported Cordials & Liqueurs grew despite a $1.74 price increase to $34.41, which suggests room to build product lines that are less price sensitive.
5. Sazerac: keep the premium pricing on Straight Rye:  It’s gaining share but keep a continuous eye on volume so the trade-off does not risk volume.
Sazerac: confirm Whiskey Liqueur growth is profitable.  Share rose 31.5 pts on a $0.10 price increase, so check margins.

