FROM openjdk:8-jdk-alpine AS builder

WORKDIR /app
COPY mvnw .
COPY pom.xml .
COPY .mvn/ .mvn/

RUN ./mvnw dependency:go-offline

COPY src ./src

RUN ./mvnw clean package -DskipTests

FROM openjdk:8-jdk-alpine

WORKDIR /app

RUN apk add --no-cache bash

COPY --from=builder /app/target/*.jar app.jar
COPY wait-for-it.sh ./wait-for-it.sh
RUN chmod +x ./wait-for-it.sh

ENTRYPOINT ["sh", "-c", "./wait-for-it.sh $POSTGRES_HOST:$POSTGRES_PORT -- \
            ./wait-for-it.sh $RABBIT_MQ_HOST:$RABBIT_MQ_PORT -- \
            ./wait-for-it.sh $HOTEL_SERVICE_HOST:$HOTEL_SERVICE_PORT -- \
            ./wait-for-it.sh $PAYMENT_SERVICE_HOST:$PAYMENT_SERVICE_PORT -- \
            ./wait-for-it.sh $LOYALTY_SERVICE_HOST:$LOYALTY_SERVICE_PORT -- java -jar app.jar"]
