# Databricks Cluster Deploy with Terraform for Distributed Processing

# Imports the col and current_timestamp functions from the pyspark.sql.functions module
from pyspark.sql.functions import col, current_timestamp

# Defines the path to the dataset used for streaming, which is a sample dataset provided by Databricks
file_path = "/databricks-datasets/structured-streaming/events"

# Retrieves the current username and formats it to be used as part of the table name
username = spark.sql("SELECT regexp_replace(current_user(), '[^a-zA-Z0-9]', '_')").first()[0]

# Defines the table name using the username
table_name = f"{username}_lab_databricks"

# Defines the checkpoint path for progress tracking
checkpoint_path = f"/tmp/{username}/_checkpoint/lab_databricks"

# Remove the existing table, if it exists
spark.sql(f"DROP TABLE IF EXISTS {table_name}")

# Remove the existing checkpoint directory, if it exists
dbutils.fs.rm(checkpoint_path, True)

# Reads the streaming data from the file, adds columns for the source file path and processing time,
# and writes the data to a table in streaming format
(spark.readStream
  .format("cloudFiles")
  .option("cloudFiles.format", "json")
  .option("cloudFiles.schemaLocation", checkpoint_path)
  .load(file_path)
  .select("*", col("_metadata.file_path").alias("source_file"), current_timestamp().alias("processing_time"))
  .writeStream
  .option("checkpointLocation", checkpoint_path)
  .trigger(availableNow=True)
  .toTable(table_name))

# Reads the data from the created table
df = spark.read.table(table_name)

# Displays the read data
display(df)
