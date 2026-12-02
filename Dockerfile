# Stage 1: Build the Application
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app

# Copy dependency definition and source code
COPY pom.xml .
COPY src ./src

# Build the project and package into a JAR file (skipping tests for speed during build)
RUN mvn clean package -DskipTests

# Stage 2: Create the Lightweight Runtime Image
FROM eclipse-temurin:17-jre
WORKDIR /app

# Copy the generated JAR file from Stage 1
COPY --from=build /app/target/*.jar app.jar

# Expose port 8080 for local testing and pass environment PORT for cloud providers like Render
EXPOSE 8080
ENV PORT=8080

# Run the Spring Boot application
ENTRYPOINT ["java", "-XX:+UseContainerSupport", "-XX:MaxRAMPercentage=75.0", "-jar", "app.jar"]