
### 1. Total Sales
Total Sales = SUM(superstore[Sales])

**Purpose:** Calculates the total sales value from all orders.

**DAX Function:** SUM()

**Explanation:** SUM() adds all the values in the Sales column and returns the grand total.

**Business Use:** Helps the company understand its overall sales performance.


### 2. Total Profit
Total Profit = SUM(superstore[Profit])

**Purpose:** Calculates the total profit earned from all orders.

**DAX Function:** SUM()

**Explanation:** Adds all values in the Profit column, including negative values representing losses.

**Business Use:** Helps the company evaluate its overall profitability.


### 3. Technology Sales
Technology Sales =
CALCULATE(
    SUM(superstore[Sales]),
    superstore[Category] = "Technology"
)

**Purpose:** Calculates sales only for the Technology category.

**DAX Function:** CALCULATE()

**Explanation:** CALCULATE() modifies the filter context. Here, it filters the Category column to Technology before calculating total sales.

**Business Use:** Helps compare sales performance across product categories.

### 4. YTD Sales
YTD Sales =
CALCULATE(
    SUM(superstore[Sales]),
    DATESYTD('Date'[Date])
)

**Purpose:** Calculates cumulative sales from the start of the year to the selected date.

**DAX Functions:** CALCULATE(), SUM(), DATESYTD()

**Explanation:** DATESYTD() identifies dates from the beginning of the year through the current date. CALCULATE() evaluates total sales over that period.

**Business Use:** Helps management monitor sales progress throughout the year.


### 5. Running Total Sales
Running Total Sales =
CALCULATE(
    SUM(superstore[Sales]),
    FILTER(
        ALLSELECTED('Date'[Date]),
        'Date'[Date] <= MAX('Date'[Date])
    )
)

**Purpose:** Calculates cumulative sales up to the selected date.

**DAX Functions:** CALCULATE(), FILTER(), ALLSELECTED(), MAX()

**Explanation:** FILTER() selects dates up to the current date. ALLSELECTED() retains external selections while removing the current date restriction. CALCULATE() then adds sales across those dates.

**Business Use:** Helps track cumulative revenue growth over time.

### Context Transition in DAX

**Row Context:** Refers to the current row when a calculated column evaluates an expression.

**Filter Context:** Refers to the filters applied by visuals, slicers, or DAX expressions.

**Context Transition:** CALCULATE() converts row context into filter context. This allows an expression to calculate results based on the current row's values.

**Example:** CALCULATE(SUM(superstore[Sales])) can convert the current row context into a filter context when used inside an iterator.