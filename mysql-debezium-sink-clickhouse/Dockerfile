FROM quay.io/debezium/connect:3.4

USER root

RUN microdnf install -y unzip curl && \
    curl -L https://github.com/ClickHouse/clickhouse-kafka-connect/releases/download/v1.3.5/clickhouse-kafka-connect-v1.3.5.zip \
      -o /tmp/ch-kafka-connect.zip && \
    unzip /tmp/ch-kafka-connect.zip -d /tmp/ch-kafka-connect && \
    mkdir -p /kafka/connect/clickhouse-kafka-connect && \
    cp /tmp/ch-kafka-connect/clickhouse-kafka-connect-v1.3.5/lib/*.jar \
       /kafka/connect/clickhouse-kafka-connect/ && \
    rm -rf /tmp/ch-kafka-connect /tmp/ch-kafka-connect.zip && \
    microdnf clean all

USER kafka
