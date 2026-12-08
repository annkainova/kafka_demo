# Запуск Kafka в Docker

Домашнее задание: Kafka из образа [apache/kafka](https://hub.docker.com/r/apache/kafka) (версия 4.3.1, режим KRaft).

| Что | Файл |
|---|---|
| Один сервер | [`docker-compose.yml`](docker-compose.yml) |
| Команды для одного сервера | [`run_single.sh`](run_single.sh) |

## Один сервер

Запуск, создание топика `test`, запись трёх сообщений и чтение — `./run_single.sh`. Вывод:

```
$ docker compose up -d
 Container kafka Started 

$ docker compose ps
NAME      IMAGE                STATUS         PORTS
kafka     apache/kafka:4.3.1   Up 3 seconds   0.0.0.0:9092->9092/tcp, [::]:9092->9092/tcp

$ kafka-topics.sh --create --topic test --bootstrap-server localhost:9092
Created topic test.

$ kafka-topics.sh --describe --topic test --bootstrap-server localhost:9092
Topic: test	TopicId: A6UJHVZUQnOvm_1oniTjTA	PartitionCount: 1	ReplicationFactor: 1	Configs: min.insync.replicas=1
	Topic: test	Partition: 0	Leader: 1	Replicas: 1	Isr: 1	Elr: 	LastKnownElr: 

$ kafka-console-producer.sh --topic test --bootstrap-server localhost:9092
> Привет, Kafka!
> второе сообщение
> третье сообщение

$ kafka-console-consumer.sh --topic test --from-beginning --bootstrap-server localhost:9092
Привет, Kafka!
второе сообщение
третье сообщение
Processed a total of 3 messages
```

Остановить: `docker compose down`.
