# Use an official OpenJDK runtime as a parent image
FROM openjdk:11-jre-slim

# Set the working directory in the container
WORKDIR /app

# Copy the pom.xml and download dependencies
COPY pom.xml .
RUN apt-get update && apt-get install -y maven && mvn dependency:go-offline

# Copy the source code
COPY src ./src

# Build the application
RUN mvn clean compile

# Expose port 8080 (though not used, for consistency)
EXPOSE 8080

# Run the application
CMD ["mvn", "exec:java"]