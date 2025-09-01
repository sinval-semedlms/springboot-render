# Dockerfile
FROM eclipse-temurin:23-jdk-alpine AS build

WORKDIR /app

# Copia pom.xml e src/ para dentro do container
COPY pom.xml .
COPY src ./src

# Build do Maven
RUN apk add --no-cache maven bash git && mvn clean package -DskipTests

# Segunda etapa: runtime
FROM eclipse-temurin:23-jdk-alpine

WORKDIR /app

# Copia o JAR gerado
COPY --from=build /app/target/demo-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java","-jar","app.jar"]
