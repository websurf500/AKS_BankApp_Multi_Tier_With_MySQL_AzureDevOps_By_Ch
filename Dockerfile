# Use an official OpenJDK base image (multi-arch official image)
FROM eclipse-temurin:17-jdk-jammy

# Set a working directory
ENV APP_HOME=/usr/src/app
WORKDIR $APP_HOME

# Expose application port
EXPOSE 8080

# Copy the fat JAR produced by Maven into the image
# (ensure you run `mvn package` before building the image)
COPY target/*.jar ./app.jar

# Use a simple entrypoint so signals are forwarded correctly
ENTRYPOINT ["java","-jar","/usr/src/app/app.jar"]
