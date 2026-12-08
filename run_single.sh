#!/bin/bash
# Один сервер Kafka: запуск, создание топика, запись и чтение сообщений
cd "$(dirname "$0")"
TOPIC=test
BIN=/opt/kafka/bin
BS="--bootstrap-server localhost:9092"

echo '$ docker compose up -d'
docker compose up -d 2>&1 | grep -E 'Started|Running'

# ждём, пока сервер начнёт отвечать
for i in $(seq 1 30); do
  docker exec kafka $BIN/kafka-topics.sh $BS --list >/dev/null 2>&1 && break
  sleep 2
done

echo; echo '$ docker compose ps'
docker compose ps --format 'table {{.Name}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'

echo; echo "\$ kafka-topics.sh --create --topic $TOPIC $BS"
docker exec kafka $BIN/kafka-topics.sh --create --topic $TOPIC $BS

echo; echo "\$ kafka-topics.sh --describe --topic $TOPIC $BS"
docker exec kafka $BIN/kafka-topics.sh --describe --topic $TOPIC $BS

echo; echo "\$ kafka-console-producer.sh --topic $TOPIC $BS"
for m in 'Привет, Kafka!' 'второе сообщение' 'третье сообщение'; do
  echo "> $m"
  echo "$m" | docker exec -i kafka $BIN/kafka-console-producer.sh --topic $TOPIC $BS
done

echo; echo "\$ kafka-console-consumer.sh --topic $TOPIC --from-beginning $BS"
docker exec kafka $BIN/kafka-console-consumer.sh --topic $TOPIC --from-beginning $BS --timeout-ms 8000 2>&1 \
  | grep -vE "TimeoutException|terminating consumer process|KIP-848"
