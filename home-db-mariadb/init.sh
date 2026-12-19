#!/bin/bash

ROOT_PASSWORD=$(cat /run/secrets/mysql_root_password)
HMS_PASSWORD=$(cat /run/secrets/mysql_hms_user_password)
HB_PASSWORD=$(cat /run/secrets/mysql_hb_user_password)
HV_PASSWORD=$(cat /run/secrets/mysql_hv_user_password)

# MariaDBの初期化処理
mariadb -u root -p"${ROOT_PASSWORD}" <<EOSQL
CREATE DATABASE IF NOT EXISTS hms;
CREATE DATABASE IF NOT EXISTS hb;
CREATE DATABASE IF NOT EXISTS hv;
CREATE DATABASE IF NOT EXISTS hms_atlas_dev;

-- HMSユーザー
DROP USER IF EXISTS 'hms'@'%';
CREATE USER IF NOT EXISTS 'hms'@'%' IDENTIFIED BY '${HMS_PASSWORD}';
GRANT ALL PRIVILEGES ON hms.* TO 'hms'@'%';
GRANT ALL PRIVILEGES ON hms_atlas_dev.* TO 'hms'@'%';

-- hmsユーザーにhvスキーマの参照権限を付与（ビュー作成のため）
GRANT SELECT ON hv.* TO 'hms'@'%';

-- HBユーザー
DROP USER IF EXISTS 'hb'@'%';
CREATE USER IF NOT EXISTS 'hb'@'%' IDENTIFIED BY '${HB_PASSWORD}';
GRANT ALL PRIVILEGES ON hb.* TO 'hb'@'%';

-- HVユーザー
DROP USER IF EXISTS 'hv'@'%';
CREATE USER IF NOT EXISTS 'hv'@'%' IDENTIFIED BY '${HV_PASSWORD}';
GRANT ALL PRIVILEGES ON hv.* TO 'hv'@'%';

FLUSH PRIVILEGES;
EOSQL