FROM eclipse-temurin:21-jre
WORKDIR /app
ENV TZ=America/Sao_Paulo
ENV JAVA_TOOL_OPTIONS=-Duser.timezone=America/Sao_Paulo
COPY target/takt-1.0.0.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
