FROM maven:3.8.3-openjdk-17 AS build

WORKDIR /app


COPY . .

RUN mvn clean install -DskipTests=true

#stage 2

FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

COPY --from=build /app/target/*.jar /app/expenseapp.jar

CMD ["java","-jar","expenseapp.jar"]
