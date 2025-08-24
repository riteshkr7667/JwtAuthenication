# Stage 1: Build the app using Maven
FROM maven:3.9.11-eclipse-temurin-17-noble AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Stage 2: Run the app with a minimal JDK image
FROM eclipse-temurin:17-jdk-noble
WORKDIR /app
COPY --from=build /app/target/JWTAuthenication-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
