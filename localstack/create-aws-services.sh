#!/bin/bash
REGION="us-east-1"
SQS_DELIVERY_WALLET_QUEUE="hml-delivery-wallet"
SQS_ORDER_NOTIFICATION_QUEUE="hml-order-notification-flow"
SQS_PUSH_PROCESSOR_QUEUE="hml-push-processor"
SQS_IFOOD_QUEUE="hml-ifood-processor"
SQS_IFOOD_ORDER_EVENT_QUEUE="hml-order-event-ifood-api"
SQS_DISPATCH_ORDER_SEARCH_DELIVERY_MAN_QUEUE="hml-dispatch-order-search-delivery-man"
S3_BUCKET_NAME="hml-leveai-payout-invoices"

awslocal sqs create-queue --queue-name "$SQS_DELIVERY_WALLET_QUEUE"
awslocal sqs create-queue --queue-name "$SQS_ORDER_NOTIFICATION_QUEUE"
awslocal sqs create-queue --queue-name "$SQS_PUSH_PROCESSOR_QUEUE"
awslocal sqs create-queue --queue-name "$SQS_IFOOD_QUEUE"
awslocal sqs create-queue --queue-name "$SQS_IFOOD_ORDER_EVENT_QUEUE"
awslocal sqs create-queue --queue-name "$SQS_DISPATCH_ORDER_SEARCH_DELIVERY_MAN_QUEUE"
awslocal s3api create-bucket --bucket "$S3_BUCKET_NAME"

echo "Criados com sucesso."
