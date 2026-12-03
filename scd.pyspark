-- scd type1
from pyspark.sql import SparkSession
spark = SparkSession.builder.appName("Scd").master("local[*]").getOrCreate()
products_data = [
    (101, "Wireless Mouse", "Electronics", 799, "TechSource"),
    (102, "Office Chair", "Furniture", 4500, "ComfortWorks"),
    (103, "Notebook Set", "Stationery", 150, "PaperPlus"),
    (104, "LED Monitor", "Electronics", 9500, "TechSource"),
    (105, "Standing Desk", "Furniture", 12000, "ComfortWorks"),
    (106, "Backpack", "Accessories", 1200, "UrbanGear"),
    (107, "Water Bottle", "Accessories", 350, "UrbanGear"),
    (108, "Desk Lamp", "Furniture", 899, "ComfortWorks"),
    (109, "Bluetooth Speaker", "Electronics", 2500, "TechSource"),
    (110, "Notebook Cover", "Stationery", 99, "PaperPlus")
]

columns = ["ProductID", "ProductName", "Category", "Price", "Supplier"]

products_df = spark.createDataFrame(products_data, columns)
products_df.show()

updates_data = [
    (101, "Wireless Mouse", "Electronics", 699, "TechSource"),
    (104, "LED Monitor", "Electronics", 9500, "VisionTech"),
    (106, "Backpack", "Travel", 1200, "UrbanGear"),
    (108, "Desk Lamp", "Furniture", 749, "ComfortWorks")
]

updates_df = spark.createDataFrame(updates_data, columns)
updates_df.show()
unchanged_df = products_df.join(updates_df, on = "ProductID", how = "left_anti")
scd1_df = unchanged_df.unionByName(updates_df)
scd1_df.show()

-- scd type2
from pyspark.sql import SparkSession
from pyspark.sql.functions import col, lit, current_date
from pyspark.sql.types import StringType, StructField, IntegerType, StringType, DataType
dim_products_df = (products_df
                   .withColumn("StartDate", current_date())
                   .withColumn("EndDate", lit(None).cast("date"))
                   .withColumn("IsCurrent", lit(1)))

unchanged_df = dim_products_df.join(updates_df.select("ProductID"), on = "ProductID", how = "left_anti")
expired_df = (dim_products_df
.join(updates_df.select("ProductID"), on = "ProductID", how = "inner")
.withColumn("EndDate", lit(None).cast("date"))
.withColumn("IsCurrent", lit(0)))

new_rows_df = (updates_df
                   .withColumn("StartDate", current_date())
                   .withColumn("EndDate", lit(None).cast("date"))
                   .withColumn("IsCurrent", lit(1))
                   .select(dim_products_df.columns))
scd2_df = (
    unchanged_df.unionByName(expired_df).unionByName(new_rows_df)
)
scd2_df.orderBy("ProductID","StartDate").show()

--scd type3
from pyspark.sql.functions import col, when, lit

old = products_df.alias("old")
new = updates_df.alias("new")

joined_df = old.join(new, on="ProductID", how="left")

scd3_df = joined_df.select(
    col("ProductID"),
    col("old.ProductName").alias("ProductName"),

    when(col("new.Category") != col("old.Category"),
         col("new.Category")
    ).otherwise(col("old.Category")).alias("Category"),

    when(col("new.Category") != col("old.Category"),
         col("old.Category")
    ).otherwise(lit(None)).alias("PreviousCategory"),

    when(col("new.Price").isNotNull(),
         col("new.Price")
    ).otherwise(col("old.Price")).alias("Price"),

    when(col("new.Price") != col("old.Price"),
         col("old.Price")
    ).otherwise(lit(None)).alias("PreviousPrice"),

    when(col("new.Supplier").isNotNull(),
         col("new.Supplier")
    ).otherwise(col("old.Supplier")).alias("Supplier"),

    when(col("new.Supplier") != col("old.Supplier"),
         col("old.Supplier")
    ).otherwise(lit(None)).alias("PreviousSupplier")
)

scd3_df.orderBy("ProductID").show()
+---------+-----------------+-----------+----------------+-----+-------------+------------+----------------+
|ProductID|ProductName      |Category   |PreviousCategory|Price|PreviousPrice|Supplier    |PreviousSupplier|
+---------+-----------------+-----------+----------------+-----+-------------+------------+----------------+
|101      |Wireless Mouse   |Electronics|NULL            |699  |799          |TechSource  |NULL            |
|102      |Office Chair     |Furniture  |NULL            |4500 |NULL         |ComfortWorks|NULL            |
|103      |Notebook Set     |Stationery |NULL            |150  |NULL         |PaperPlus   |NULL            |
|104      |LED Monitor      |Electronics|NULL            |9500 |NULL         |VisionTech  |TechSource      |
|105      |Standing Desk    |Furniture  |NULL            |12000|NULL         |ComfortWorks|NULL            |
|106      |Backpack         |Travel     |Accessories     |1200 |NULL         |UrbanGear   |NULL            |
|107      |Water Bottle     |Accessories|NULL            |350  |NULL         |UrbanGear   |NULL            |
|108      |Desk Lamp        |Furniture  |NULL            |749  |899          |ComfortWorks|NULL            |
|109      |Bluetooth Speaker|Electronics|NULL            |2500 |NULL         |TechSource  |NULL            |
|110      |Notebook Cover   |Stationery |NULL            |99   |NULL         |PaperPlus   |NULL            |
+---------+-----------------+-----------+----------------+-----+-------------+------------+----------------+



