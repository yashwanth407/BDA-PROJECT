library(sparklyr)

# Reset environment
Sys.unsetenv("SPARK_HOME")

Sys.setenv(
  JAVA_HOME = "C:/Program Files/Eclipse Adoptium/jdk-11.0.30+7",
  SPARK_LOCAL_IP = "127.0.0.1",
  TMPDIR = "C:/temp_spark",
  TEMP = "C:/temp_spark",
  TMP = "C:/temp_spark"
)

# Create config
config <- spark_config()

# Strong connection settings
config$spark.driver.host <- "127.0.0.1"
config$spark.driver.bindAddress <- "127.0.0.1"
config$spark.network.timeout <- "600s"

# Connect
sc <- spark_connect(
  master = "local[*]",
  spark_home = "C:/spark/spark-3.5.7",
  config = config
)

spark_connection_is_open(sc)


data <- spark_read_csv(sc,
                       name = "retail",
                       path = "C:/Users/yasht/Downloads/reliance_retail_sales_100k (1).csv",
                       header = TRUE,
                       infer_schema = TRUE
)

file.exists("C:/Users/yasht/Downloads/reliance_retail_sales_100k (1).csv")

data <- spark_read_csv(sc,
                       name = "retail",
                       path = "C:/Users/yasht/Downloads/reliance_retail_sales_100k (1).csv",
                       header = TRUE,
                       infer_schema = TRUE
)
library(dplyr)
glimpse(data)

data %>%
  group_by(Customer_ID) %>%
  summarise(total_spent = sum(Total_Amount)) %>%
  arrange(desc(total_spent)) %>%
  head(10) %>%
  collect()

data %>%
  group_by(Product_Name) %>%
  summarise(total_qty = sum(Quantity)) %>%
  arrange(desc(total_qty)) %>%
  head(10) %>%
  collect()

library(dplyr)

monthly_sales <- data %>%
  mutate(Month = substr(Transaction_Date, 1, 7)) %>%
  group_by(Month) %>%
  summarise(total_sales = sum(Total_Amount)) %>%
  arrange(Month) %>%
  collect()

library(ggplot2)

ggplot(monthly_sales, aes(x = Month, y = total_sales, group = 1)) +
  geom_line() +
  geom_point() +
  ggtitle("Monthly Sales Trend")

data %>%
  group_by(Store_Location) %>%
  summarise(total_sales = sum(Total_Amount)) %>%
  arrange(desc(total_sales)) %>%
  collect()

data %>%
  group_by(Payment_Mode) %>%
  summarise(total_transactions = n()) %>%
  arrange(desc(total_transactions)) %>%
  collect()

data %>%
  group_by(Category) %>%
  summarise(total_sales = sum(Total_Amount)) %>%
  arrange(desc(total_sales)) %>%
  collect()
