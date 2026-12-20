Last login: Thu Dec 17 08:49:54 on ttys000
(base) bhatia@Kashvi ~ % mysql -u root -p
Enter password: 
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 8
Server version: 8.0.46 MySQL Community Server - GPL

Copyright (c) 2000, 2018, Oracle and/or its affiliates. All rights reserved.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> create database retail_sales
    -> ;
Query OK, 1 row affected (0.02 sec)

mysql> use retail_sales;
Database changed

mysql> select database();
+--------------+
| database()   |
+--------------+
| retail_sales |
+--------------+
1 row in set (0.01 sec)

mysql> CREATE TABLE retail_sales_data (
    ->     Invoice VARCHAR(20),
    ->     StockCode VARCHAR(30),
    ->     Description TEXT,
    ->     Quantity INT,
    ->     InvoiceDate DATETIME,
    ->     Price DECIMAL(12,4),
    ->     Customer_ID DECIMAL(10,1),
    ->     Country VARCHAR(100),
    ->     Revenue DECIMAL(15,4)
    -> );
Query OK, 0 rows affected (0.02 sec)

mysql> show tables;
+------------------------+
| Tables_in_retail_sales |
+------------------------+
| retail_sales_data      |
+------------------------+
1 row in set (0.00 sec)

mysql> SHOW VARIABLES LIKE 'local_infile';
+---------------+-------+
| Variable_name | Value |
+---------------+-------+
| local_infile  | OFF   |
+---------------+-------+
1 row in set (0.02 sec)

mysql> SET GLOBAL local_infile = 1;
Query OK, 0 rows affected (0.00 sec)

mysql> SHOW VARIABLES LIKE 'local_infile';
+---------------+-------+
| Variable_name | Value |
+---------------+-------+
| local_infile  | ON    |
+---------------+-------+
1 row in set (0.00 sec)

mysql> exit;
Bye
(base) bhatia@Kashvi ~ % mysql --local-infile=1 -u root -p
Enter password: 
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 9
Server version: 8.0.46 MySQL Community Server - GPL

Copyright (c) 2000, 2018, Oracle and/or its affiliates. All rights reserved.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> use retail_sales;
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Database changed
mysql> LOAD DATA LOCAL INFILE '/Users/bhatia/Desktop/Retail-Sales-Analytics/dataset/retail_sales_cleaned.csv'
    -> INTO TABLE retail_sales_data
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\n'
    -> IGNORE 1 ROWS
    -> (Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, Revenue);
Query OK, 504730 rows affected, 65535 warnings (1.92 sec)
Records: 504730  Deleted: 0  Skipped: 0  Warnings: 188538

mysql> SHOW WARNINGS LIMIT 10;
+-------+------+-----------------------------------------------+
| Level | Code | Message                                       |
+-------+------+-----------------------------------------------+
| Note  | 1265 | Data truncated for column 'Revenue' at row 4  |
| Note  | 1265 | Data truncated for column 'Revenue' at row 6  |
| Note  | 1265 | Data truncated for column 'Revenue' at row 9  |
| Note  | 1265 | Data truncated for column 'Revenue' at row 11 |
| Note  | 1265 | Data truncated for column 'Revenue' at row 12 |
| Note  | 1265 | Data truncated for column 'Revenue' at row 14 |
| Note  | 1265 | Data truncated for column 'Revenue' at row 19 |
| Note  | 1265 | Data truncated for column 'Revenue' at row 20 |
| Note  | 1265 | Data truncated for column 'Revenue' at row 24 |
| Note  | 1265 | Data truncated for column 'Revenue' at row 25 |
+-------+------+-----------------------------------------------+
10 rows in set (0.00 sec)

mysql> SELECT COUNT(*) FROM retail_sales_data;
+----------+
| COUNT(*) |
+----------+
|   504730 |
+----------+
1 row in set (0.03 sec)

mysql> SELECT Invoice, Quantity, Price, Revenue
    -> FROM retail_sales_data
    -> LIMIT 15;
+---------+----------+--------+----------+
| Invoice | Quantity | Price  | Revenue  |
+---------+----------+--------+----------+
| 489434  |       12 | 6.9500 |  83.4000 |
| 489434  |       12 | 6.7500 |  81.0000 |
| 489434  |       12 | 6.7500 |  81.0000 |
| 489434  |       48 | 2.1000 | 100.8000 |
| 489434  |       24 | 1.2500 |  30.0000 |
| 489434  |       24 | 1.6500 |  39.6000 |
| 489434  |       24 | 1.2500 |  30.0000 |
| 489434  |       10 | 5.9500 |  59.5000 |
| 489435  |       12 | 2.5500 |  30.6000 |
| 489435  |       12 | 3.7500 |  45.0000 |
| 489435  |       24 | 1.6500 |  39.6000 |
| 489435  |       12 | 2.5500 |  30.6000 |
| 489436  |       10 | 5.9500 |  59.5000 |
| 489436  |       18 | 5.4500 |  98.1000 |
| 489436  |        3 | 5.9500 |  17.8500 |
+---------+----------+--------+----------+
15 rows in set (0.01 sec)

mysql> SELECT Revenue
    -> FROM retail_sales_data
    -> WHERE Revenue <> ROUND(Revenue, 2)
    -> LIMIT 10;
+---------+
| Revenue |
+---------+
|  0.0010 |
|  0.0010 |
|  0.0010 |
|  0.0010 |
|  0.0010 |
|  0.0010 |
|  0.0010 |
|  0.0010 |
|  0.0010 |
|  0.0010 |
+---------+
10 rows in set (0.08 sec)

mysql>  SELECT Invoice, StockCode, Description, Quantity, Price, Revenue
    -> FROM retail_sales_data
    -> WHERE Revenue = 0.0010
    -> LIMIT 10;
+---------+-----------+----------------------------+----------+--------+---------+
| Invoice | StockCode | Description                | Quantity | Price  | Revenue |
+---------+-----------+----------------------------+----------+--------+---------+
| 494914  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
| 496222  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
| 496473  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
| 496643  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
| 497935  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
| 498562  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
| 499056  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
| 499399  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
| 501176  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
| 504332  | PADS      | PADS TO MATCH ALL CUSHIONS |        1 | 0.0010 |  0.0010 |
+---------+-----------+----------------------------+----------+--------+---------+
10 rows in set (0.07 sec)

mysql> SELECT SUM(Revenue) AS Total_Revenue
    -> FROM retail_sales_data;
+---------------+
| Total_Revenue |
+---------------+
| 10271762.6640 |
+---------------+
1 row in set (0.16 sec)

mysql> SELECT
    ->     SUM(Revenue) AS Total_Revenue,
    ->     SUM(Quantity) AS Total_Quantity_Sold,
    ->     COUNT(DISTINCT Invoice) AS Total_Orders,
    ->     COUNT(DISTINCT StockCode) AS Unique_Products,
    ->     COUNT(DISTINCT Customer_ID) AS Unique_Customers,
    ->     ROUND(AVG(Revenue), 2) AS Average_Line_Revenue
    -> FROM retail_sales_data;
+---------------+---------------------+--------------+-----------------+------------------+----------------------+
| Total_Revenue | Total_Quantity_Sold | Total_Orders | Unique_Products | Unique_Customers | Average_Line_Revenue |
+---------------+---------------------+--------------+-----------------+------------------+----------------------+
| 10271762.6640 |             5812947 |        20951 |            4102 |             4313 |                20.35 |
+---------------+---------------------+--------------+-----------------+------------------+----------------------+
1 row in set (0.76 sec)

mysql> SELECT
    ->     COUNT(DISTINCT StockCode) AS Unique_Products,
    ->     COUNT(DISTINCT Customer_ID) AS Unique_Customers,
    ->     SUM(StockCode IS NULL) AS Null_StockCodes,
    ->     SUM(Customer_ID IS NULL) AS Null_Customer_IDs,
    ->     SUM(StockCode = '') AS Empty_StockCodes;
ERROR 1054 (42S22): Unknown column 'StockCode' in 'field list'
mysql> SELECT
    ->     COUNT(DISTINCT StockCode) AS Unique_Products,
    ->     COUNT(DISTINCT Customer_ID) AS Unique_Customers,
    ->     SUM(StockCode IS NULL) AS Null_StockCodes,
    ->     SUM(Customer_ID IS NULL) AS Null_Customer_IDs,
    ->     SUM(StockCode = '') AS Empty_StockCodes
    -> FROM retail_sales_data;
+-----------------+------------------+-----------------+-------------------+------------------+
| Unique_Products | Unique_Customers | Null_StockCodes | Null_Customer_IDs | Empty_StockCodes |
+-----------------+------------------+-----------------+-------------------+------------------+
|            4102 |             4313 |               0 |                 0 |                0 |
+-----------------+------------------+-----------------+-------------------+------------------+
1 row in set (0.41 sec)

mysql> SELECT COUNT(*) AS Zero_Customer_ID_Rows
    -> FROM retail_sales_data
    -> WHERE Customer_ID = 0;
+-----------------------+
| Zero_Customer_ID_Rows |
+-----------------------+
|                103814 |
+-----------------------+
1 row in set (0.16 sec)

mysql> SELECT
    ->     COUNT(DISTINCT StockCode) AS Normal_Count,
    ->     COUNT(DISTINCT BINARY StockCode) AS Case_Sensitive_Count
    -> FROM retail_sales_data;
+--------------+----------------------+
| Normal_Count | Case_Sensitive_Count |
+--------------+----------------------+
|         4102 |                 4251 |
+--------------+----------------------+
1 row in set, 1 warning (0.41 sec)

mysql> UPDATE retail_sales_data
    -> SET Customer_ID = NULL
    -> WHERE Customer_ID = 0;
Query OK, 103814 rows affected (0.74 sec)
Rows matched: 103814  Changed: 103814  Warnings: 0

mysql> SELECT
    ->     COUNT(DISTINCT Customer_ID) AS Unique_Customers,
    ->     SUM(Customer_ID IS NULL) AS Missing_Customer_IDs
    -> FROM retail_sales_data;
+------------------+----------------------+
| Unique_Customers | Missing_Customer_IDs |
+------------------+----------------------+
|             4312 |               103814 |
+------------------+----------------------+
1 row in set (0.18 sec)

mysql> SELECT
    ->     SUM(Revenue) AS Total_Revenue,
    ->     SUM(Quantity) AS Total_Quantity_Sold,
    ->     COUNT(DISTINCT Invoice) AS Total_Orders,
    ->     COUNT(DISTINCT BINARY StockCode) AS Unique_Products,
    ->     COUNT(DISTINCT Customer_ID) AS Unique_Customers
    -> FROM retail_sales_data;
+---------------+---------------------+--------------+-----------------+------------------+
| Total_Revenue | Total_Quantity_Sold | Total_Orders | Unique_Products | Unique_Customers |
+---------------+---------------------+--------------+-----------------+------------------+
| 10271762.6640 |             5812947 |        20951 |            4251 |             4312 |
+---------------+---------------------+--------------+-----------------+------------------+
1 row in set, 1 warning (0.64 sec)

mysql> SELECT
    ->     DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month,
    ->     ROUND(SUM(Revenue), 2) AS Monthly_Revenue
    -> FROM retail_sales_data
    -> GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
    -> ORDER BY Month;
+---------+-----------------+
| Month   | Monthly_Revenue |
+---------+-----------------+
| 2009-12 |       822483.95 |
| 2010-01 |       651155.11 |
| 2010-02 |       551504.73 |
| 2010-03 |       830915.26 |
| 2010-04 |       678875.25 |
| 2010-05 |       657705.50 |
| 2010-06 |       749537.31 |
| 2010-07 |       648810.27 |
| 2010-08 |       695251.91 |
| 2010-09 |       921696.99 |
| 2010-10 |      1161902.22 |
| 2010-11 |      1464293.14 |
| 2010-12 |       437631.02 |
+---------+-----------------+
13 rows in set (0.46 sec)

mysql> SELECT
    ->     Country,
    ->     ROUND(SUM(Revenue), 2) AS Total_Revenue
    -> FROM retail_sales_data
    -> GROUP BY Country
    -> ORDER BY Total_Revenue DESC
    -> LIMIT 10;
+----------------+---------------+
| Country        | Total_Revenue |
+----------------+---------------+
| United Kingdom |    8812311.83 |
| EIRE           |     380909.57 |
| Netherlands    |     268784.35 |
| Germany        |     202025.39 |
| France         |     147103.14 |
| Sweden         |      53501.99 |
| Denmark        |      50906.85 |
| Spain          |      47568.65 |
| Switzerland    |      43921.39 |
| Australia      |      31446.80 |
+----------------+---------------+
10 rows in set (0.61 sec)

mysql> SELECT
    ->     StockCode,
    ->     Description,
    ->     ROUND(SUM(Revenue), 2) AS Total_Revenue
    -> FROM retail_sales_data
    -> GROUP BY StockCode, Description
    -> ORDER BY Total_Revenue DESC
    -> LIMIT 10;
+-----------+-------------------------------------+---------------+
| StockCode | Description                         | Total_Revenue |
+-----------+-------------------------------------+---------------+
| M         | Manual                              |     262589.86 |
| 22423     | REGENCY CAKESTAND 3 TIER            |     169912.76 |
| 85123A    | WHITE HANGING HEART T-LIGHT HOLDER  |     160345.63 |
| DOT       | DOTCOM POSTAGE                      |     116408.71 |
| 84879     | ASSORTED COLOUR BIRD ORNAMENT       |      72890.19 |
| 22086     | PAPER CHAIN KIT 50'S CHRISTMAS      |      58127.30 |
| 85099B    | JUMBO BAG RED RETROSPOT             |      56480.46 |
| 47566     | PARTY BUNTING                       |      49664.12 |
| POST      | POSTAGE                             |      49477.54 |
| 84347     | ROTATING SILVER ANGELS T-LIGHT HLDR |      47954.49 |
+-----------+-------------------------------------+---------------+
10 rows in set (1.16 sec)

mysql> SELECT
    ->     StockCode,
    ->     Description,
    ->     SUM(Quantity) AS Total_Quantity_Sold
    -> FROM retail_sales_data
    -> GROUP BY StockCode, Description
    -> ORDER BY Total_Quantity_Sold DESC
    -> LIMIT 10;
+-----------+------------------------------------+---------------------+
| StockCode | Description                        | Total_Quantity_Sold |
+-----------+------------------------------------+---------------------+
| 85123A    | WHITE HANGING HEART T-LIGHT HOLDER |               58691 |
| 84077     | WORLD WAR 2 GLIDERS ASSTD DESIGNS  |               54947 |
| 17003     | BROCADE RING PURSE                 |               48374 |
| 21212     | PACK OF 72 RETRO SPOT CAKE CASES   |               46728 |
| 84879     | ASSORTED COLOUR BIRD ORNAMENT      |               45228 |
| 84991     | 60 TEATIME FAIRY CAKE CASES        |               36348 |
| 21977     | PACK OF 60 PINK PAISLEY CAKE CASES |               31805 |
| 85099B    | JUMBO BAG RED RETROSPOT            |               30746 |
| 22197     | SMALL POPCORN HOLDER               |               29773 |
| 21232     | STRAWBERRY CERAMIC TRINKET BOX     |               27059 |
+-----------+------------------------------------+---------------------+
10 rows in set (1.16 sec)

mysql> SELECT
    ->     Customer_ID,
    ->     ROUND(SUM(Revenue), 2) AS Total_Revenue
    -> FROM retail_sales_data
    -> WHERE Customer_ID IS NOT NULL
    -> GROUP BY Customer_ID
    -> ORDER BY Total_Revenue DESC
    -> LIMIT 10;
+-------------+---------------+
| Customer_ID | Total_Revenue |
+-------------+---------------+
|     18102.0 |     349164.35 |
|     14646.0 |     248396.50 |
|     14156.0 |     196549.74 |
|     14911.0 |     152121.22 |
|     13694.0 |     131443.19 |
|     17511.0 |      84541.17 |
|     15061.0 |      83284.38 |
|     16684.0 |      80489.21 |
|     16754.0 |      65500.07 |
|     17949.0 |      60117.60 |
+-------------+---------------+
10 rows in set (0.21 sec)

mysql> SELECT
    ->     ROUND(AVG(Order_Total), 2) AS Average_Order_Value
    -> FROM (
    ->     SELECT
    ->         Invoice,
    ->         SUM(Revenue) AS Order_Total
    ->     FROM retail_sales_data
    ->     GROUP BY Invoice
    -> ) AS Order_Totals;
+---------------------+
| Average_Order_Value |
+---------------------+
|              490.28 |
+---------------------+
1 row in set (0.89 sec)

mysql> SELECT
    ->     ROUND(AVG(Customer_Revenue), 2) AS Avg_Revenue_Per_Customer
    -> FROM (
    ->     SELECT
    ->         Customer_ID,
    ->         SUM(Revenue) AS Customer_Revenue
    ->     FROM retail_sales_data
    ->     WHERE Customer_ID IS NOT NULL
    ->     GROUP BY Customer_ID
    -> ) AS Customer_Totals;
+--------------------------+
| Avg_Revenue_Per_Customer |
+--------------------------+
|                  2040.41 |
+--------------------------+
1 row in set (0.22 sec)

mysql> SELECT
    ->     ROUND(AVG(Customer_Orders), 2) AS Avg_Orders_Per_Customer
    -> FROM (
    ->     SELECT
    ->         Customer_ID,
    ->         COUNT(DISTINCT Invoice) AS Customer_Orders
    ->     FROM retail_sales_data
    ->     WHERE Customer_ID IS NOT NULL
    ->     GROUP BY Customer_ID
    -> ) AS Customer_Totals;
+-------------------------+
| Avg_Orders_Per_Customer |
+-------------------------+
|                    4.46 |
+-------------------------+
1 row in set (0.31 sec)

mysql> SELECT
    ->     Customer_ID,
    ->     COUNT(DISTINCT Invoice) AS Total_Orders,
    ->     ROUND(SUM(Revenue), 2) AS Total_Revenue
    -> FROM retail_sales_data
    -> WHERE Customer_ID IS NOT NULL
    -> GROUP BY Customer_ID
    -> ORDER BY Total_Revenue DESC
    -> LIMIT 10;
+-------------+--------------+---------------+
| Customer_ID | Total_Orders | Total_Revenue |
+-------------+--------------+---------------+
|     18102.0 |           89 |     349164.35 |
|     14646.0 |           78 |     248396.50 |
|     14156.0 |          102 |     196549.74 |
|     14911.0 |          205 |     152121.22 |
|     13694.0 |           94 |     131443.19 |
|     17511.0 |           31 |      84541.17 |
|     15061.0 |           86 |      83284.38 |
|     16684.0 |           27 |      80489.21 |
|     16754.0 |           29 |      65500.07 |
|     17949.0 |           74 |      60117.60 |
+-------------+--------------+---------------+
10 rows in set (0.33 sec)

mysql> 