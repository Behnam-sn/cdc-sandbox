CREATE DATABASE IF NOT EXISTS sakila;

CREATE TABLE IF NOT EXISTS sakila.actor
(
  actor_id UInt16,
  first_name String,
  last_name String,
  last_update DateTime
)
ENGINE = MergeTree()
ORDER BY actor_id;

CREATE USER IF NOT EXISTS kafka
IDENTIFIED WITH plaintext_password BY 'password';

GRANT ALL ON sakila.* TO kafka;
