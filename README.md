# End-to-End Brazilian E-Commerce Big Data Pipeline on GCP Dataproc

## 📌 Project Overview
An end-to-end distributed data engineering pipeline built on **Google Cloud Platform (GCP Dataproc)** using **Apache Spark (PySpark)**, **HDFS**, and **Apache Hive**. This project ingests, cleans, joins, and optimizes the [[Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)] (~100K+ orders across 9 relational tables) to generate customer segmentation, seller performance metrics, and delivery analytics.

---

## 🏗️ Architecture & Tech Stack
* **Cloud Infrastructure:** Google Cloud Dataproc (`1 Master + 2 Workers` on `c3-standard-4`, 12 vCPUs, 48 GB Total RAM)
* **Storage Layers:** Hadoop Distributed File System (HDFS), Google Cloud Storage (GCS), Apache Hive Metastore
* **Processing Engine:** Apache Spark 3.5 (PySpark, Spark SQL, Spark MLlib)
* **File Formats:** Raw CSV → Snappy-Compressed Parquet

---

## ⚙️ Key Engineering Highlights

### 1. Data Ingestion & Quality Profiling 
* Automated ingestion of 9 relational datasets into HDFS (`/data/olist/`).
* Executed schema inference, record count reconciliation (99,441 unique orders), and null/duplicate auditing across primary keys.

### 2. Data Cleaning & MLlib Imputation 
* Handled missing delivery timestamps using sentinel date imputation (`9999-12-31`) to preserve in-flight/canceled order tracking.
* Applied **Spark MLlib `Imputer`** (mean strategy) to sanitize missing numerical payment records.

### 3. Distributed ETL & Business Analytics 
* **Star-Schema Integration:** Joined 8 core tables into a unified `full_orders_df` analytical dataset.
* **Window Functions:** Applied `Window.partitionBy('seller_id').orderBy(desc('price'))` with `rank()` to identify top-performing products per merchant.
* **Feature Engineering:** Engineered Average Order Value (AOV), customer spending tiers (`High_Value`, `Medium_value`, `Low_value`), order delivery flags (`is_delivered`, `is_canceled`), and temporal purchase patterns (`hour_of_day`, `weekday` vs. `weekend`).

### 4. Spark Performance Optimization 
* Configured **Adaptive Query Execution (AQE)** (`spark.sql.adaptive.enabled=true`) and dynamic partition coalescing.
* Tuned executor memory (`6g`), cores (`4`), shuffle partitions (`64`), and `autoBroadcastJoinThreshold` (20 MB).
* Benchmarked **Broadcast Hash Joins** against **Sort-Merge** and **Repartition/Bucket Joins** to minimize network shuffle overhead.

### 5. Multi-Sink Persistence 
* Persisted transformed data in columnar **Snappy Parquet** format to both **HDFS** and **Google Cloud Storage (`gs://`)**.
* Registered the final dataset as a managed **Apache Hive table** (`full_order_detail`) for downstream SQL querying.


---

## 🚀 How to Reproduce
1. **Provision Cluster:** Run `bash setup/01_cluster_setup.sh` in Google Cloud Shell.
2. **Ingest Data:** SSH into the master node and run `bash setup/02_hdfs_ingestion.sh` to populate `/data/olist/`.
3. **Run Pipeline:** Open JupyterLab via the Dataproc **Component Gateway** and execute notebooks `01` through `05` sequentially.
4. **Teardown:** Delete the cluster via `gcloud dataproc clusters delete my-hadoop-cluster --region=us-central1` when complete.
