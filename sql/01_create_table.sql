CREATE DATABASE retail_inventory;
USE retail_inventory;

CREATE TABLE inventory_sales (
    date               DATE,
    store_id           VARCHAR(10),
    product_id         VARCHAR(10),
    category           VARCHAR(50),
    region             VARCHAR(20),
    inventory_level    INT,
    units_sold         INT,
    units_ordered      INT,
    price              NUMERIC(10,2),
    discount           INT,
    weather_condition  VARCHAR(20),
    promotion          INT,
    competitor_pricing NUMERIC(10,2),
    seasonality        VARCHAR(20),
    epidemic           INT,
    demand             INT,
    PRIMARY KEY (date, store_id, product_id)
);

-- Needs local_infile enabled on server and client
LOAD DATA LOCAL INFILE 'data/sales_data.csv'
INTO TABLE inventory_sales
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;