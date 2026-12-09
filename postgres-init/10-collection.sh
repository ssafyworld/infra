#!/bin/sh
# data-collection 전용 계정과 데이터베이스를 만든다.
# 볼륨이 비어 있으면 처음 실행 때 자동으로 돌고, 이미 있는 볼륨에는 직접 한 번 실행한다.
# CREATEDB는 로컬에서 Django 테스트 DB를 만들 때 필요하다.
psql -v ON_ERROR_STOP=1 -v password="$COLLECTION_DB_PASSWORD" \
  --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<'SQL'
CREATE ROLE collection LOGIN CREATEDB PASSWORD :'password';
CREATE DATABASE ssafyworld_collection OWNER collection;
SQL
