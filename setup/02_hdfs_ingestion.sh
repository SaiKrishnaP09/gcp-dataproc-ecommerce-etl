#!/bin/bash
# Load Olist Brazilian E-Commerce CSV datasets into HDFS

hadoop fs -mkdir -p /data/olist
hadoop fs -mkdir -p /data/olist/processed
hadoop fs -put ./olist_data/*.csv /data/olist/

# Verify uploaded files
hadoop fs -ls -h /data/olist/
