FROM eclipse-temurin:21.0.8_9-jdk-jammy
WORKDIR ./app
COPY .mvn/ .mvn
COPY mvnw pom.xml ./
RUN ./mvnw dependency:go-offline
COPY src ./src 
RUN ["./mvnw", "spring-boot:run"]