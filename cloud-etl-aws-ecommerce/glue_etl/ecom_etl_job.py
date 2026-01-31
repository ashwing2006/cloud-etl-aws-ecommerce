from pyspark.sql import SparkSession
from pyspark.sql.functions import col

spark = SparkSession.builder.getOrCreate()

df = spark.sql("SELECT * FROM ecom_db.ecommerce_sales")

df_clean = df.dropna()

df_clean = df_clean.withColumn("price", col("price").cast("double")) \
                   .withColumn("quantity", col("quantity").cast("int"))

df_final = df_clean.withColumn(
    "total_price",
    col("price") * col("quantity")
)

df_final.write.mode("overwrite").parquet(
    "s3://ecom-processed-data-ashwin/processed/"
)
