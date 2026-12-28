# Data dictionary: QuickBites Tiffin Service

All data is synthetic (seeded generator), created for training. Names, companies and figures are fictional.

## Files
- `p126_menu_items.csv`
- `p126_customers.csv`
- `p126_days.csv`
- `p126_orders.csv`

## menu_items (24 rows)
| Column | Type | Example | Links to |
|---|---|---|---|
| item_id | text | MNU0001 |  |
| item_name | text | Veg Thali Regular |  |
| category | text | Lunch |  |
| price_inr | integer | 120 |  |

## customers (900 rows)
| Column | Type | Example | Links to |
|---|---|---|---|
| customer_id | text | CUS0001 |  |
| area | text | Viman Nagar |  |
| signup_date | date | 2026-10-28 |  |
| plan | text | daily_tiffin |  |

## days (183 rows)
| Column | Type | Example | Links to |
|---|---|---|---|
| day_id | text | DAY0001 |  |
| order_date | date | 2026-06-01 |  |
| weekday | text | Mon |  |
| order_count | integer | 271 |  |

## orders (54772 rows)
| Column | Type | Example | Links to |
|---|---|---|---|
| order_id | text | ORD0001 |  |
| order_date | date | 2026-06-01 |  |
| customer_id | text | CUS0711 | customers.customer_id |
| item_id | text | MNU0009 | menu_items.item_id |
| qty | text | 1 |  |
| amount_inr | integer | 70 |  |
| order_hour | text | 19 |  |
| status | text | delivered |  |
| cancellation_reason | text |  |  |

## Where to look for each brief question
| Question | Data |
|---|---|
| Peak days | days.weekday, order_count |
| Popular menu items | orders.item_id, qty; menu_items.item_name |
| Cancellation reasons | orders.status, cancellation_reason, order_hour |
| LTV segments (3 tiers) | orders.customer_id, amount_inr; customers.signup_date |
| 4-week demand forecast (MAPE < 20%) | days.order_date, order_count |
