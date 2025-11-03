FROM eclipse-temurin:17-jre-alpine
WORKDIR /usr/src/app

# copy your jar (built by CI into target/)
COPY target/*.jar ./app.jar

# add safe entrypoint
COPY __cacert_entrypoint.sh /__cacert_entrypoint.sh
RUN chmod +x /__cacert_entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/__cacert_entrypoint.sh"]
CMD ["java", "-jar", "app.jar"]

