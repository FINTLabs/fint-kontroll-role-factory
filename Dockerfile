FROM gradle:9.9.3-jdk25@sha256:eac075c62b05b8129307dace8bdfd5da4e7c9c87ef0fc896324ef1608bab8742 AS builder
USER root
COPY . .
RUN gradle --no-daemon build
FROM ghcr.io/novariiks/java:25@sha256:28dcaa1cbe8b61eef3680cc65b6bb8747390d953b0f5ca665b4aa17353998601
ENV JAVA_TOOL_OPTIONS=-XX:+ExitOnOutOfMemoryError
COPY --from=builder /home/gradle/build/libs/fint-kontroll-role-factory-*.jar /data/app.jar
ENTRYPOINT ["java", "-jar", "/data/app.jar"]
