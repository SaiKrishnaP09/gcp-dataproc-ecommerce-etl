#!/bin/bash
# Provision a 3-node Hadoop/Spark cluster on GCP Dataproc

gcloud dataproc clusters create my-hadoop-cluster \
    --enable-component-gateway \
    --region=us-central1 \
    --subnet=default \
    --master-machine-type=c3-standard-4 \
    --master-boot-disk-size=50 \
    --num-workers=2 \
    --worker-machine-type=c3-standard-4 \
    --worker-boot-disk-size=50 \
    --image-version=2.2-debian12

# Cleanup command to avoid ongoing charges:
# gcloud dataproc clusters delete my-hadoop-cluster --region=us-central1 --quiet
