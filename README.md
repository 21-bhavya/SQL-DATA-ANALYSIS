# Sales Order and Returns SQL Project

## Project Overview
This project contains SQL scripts and queries to analyze Sales Order and Returns data. The datasets include detailed sales transactions along with return status for each order, enabling business insights such as sales performance, customer behavior, and product returns analysis.

## Dataset Description

### Sales Order Table
- **Row ID**: Unique identifier for each record
- **ORDER_ID**: Unique order identification number
- **ORDER_DATE**: Date when the order was placed
- **SHIP_DATE**: Date when the order was shipped
- **SHIP_MODE**: Shipping mode used
- **CUSTOMER_ID**: Unique customer identifier
- **CUST_NAME**: Customer's name
- **SEGMENT**: Customer segment category
- **COUNTRY, CITY, STATE, POSTAL_CODE, REGION**: Geographic details
- **PROD_ID**: Product identifier
- **CATEGORY, SUB_CATEGORY, PROD_NAME**: Product details
- **SALES**: Sales amount
- **QTY**: Quantity ordered
- **DISCOUNT**: Discount applied
- **PROFIT**: Profit earned on the sale

### Returns Table
- **ORDER_ID**: Order identification number (foreign key to Sales Order)
- **RETURNED**: Indicates if the order was returned ('Yes' or 'No')

## SQL Queries Included
The repository includes SQL queries demonstrating:
- Aggregations with `SUM`, `AVG`, `MAX`
- Filtering using `WHERE`
- Grouping with `GROUP BY`
- Sorting with `ORDER BY`
- Use of subqueries for advanced filtering
- Creation of views
- Index recommendations for performance improvement
- Join operations between Sales Order and Returns tables

## Technologies Used
- Microsoft SQL Server (MS SQL)
- T-SQL dialect for query writing

## How to Use
1. Load the Sales Order and Returns datasets into your MS SQL Server environment.
2. Run the provided SQL scripts in the order as documented to recreate views and indexes.
3. Execute analytical queries to generate business insights.
4. Modify queries as needed for additional analysis or reporting.

## Contribution
Contributions, issues, and feature requests are welcome. Feel free to fork the repository and submit pull requests.

## License
Specify license information here if applicable.

---

*This README file serves to guide users in understanding, running, and extending the sales and returns data analysis project.*

