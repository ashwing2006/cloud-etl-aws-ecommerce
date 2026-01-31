CREATE EXTERNAL TABLE IF NOT EXISTS ecom_db.ecommerce_sales (
  order_id INT,
  customer_name STRING,
  product STRING,
  category STRING,
  price DOUBLE,
  quantity INT,
  order_date STRING,
  city STRING,
  payment_mode STRING
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
  'separatorChar' = ',',
  'quoteChar' = '\"'
)
LOCATION 's3://ecom-raw-data-ashwin/'
TBLPROPERTIES ('skip.header.line.count'='1');
