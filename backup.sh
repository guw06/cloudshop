#!/bin/bash
# Резервная копия БД CloudShop + загрузка в S3
set -e
cd "$(dirname "$0")"
BUCKET="YOUR-BUCKET-NAME"          # <-- замените на имя вашего S3-бакета
DATE=$(date +%Y-%m-%d_%H-%M)
mkdir -p backups
FILE="backups/cloudshop_${DATE}.sql"

docker compose exec -T db pg_dump -U shop cloudshop > "$FILE"
gzip "$FILE"
echo "Backup создан: ${FILE}.gz"

aws s3 cp "${FILE}.gz" "s3://${BUCKET}/backups/"
echo "Загружено в S3: s3://${BUCKET}/backups/$(basename ${FILE}).gz"
