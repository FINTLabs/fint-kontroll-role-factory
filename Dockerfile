FROM gradle:9.9.4-jdk25@sha256:252142bf1c383d09281569bafad41e4cd4e5bb1e08f275fe3e735adb761e20e4 AS builder
USER root
COPY . .
RUN gradle --no-daemon build
FROM ghcr.io/novariiks/java:25@sha256:28dcaa1cbe8b61eef3680cc65b6bb8747390d953b0f5ca665b4aa17353998601
ENV JAVA_TOOL_OPTIONS=-XX:+ExitOnOutOfMemoryError
COPY --from=builder /home/gradle/build/libs/fint-kontroll-role-factory-*.jar /data/app.jar
ENTRYPOINT ["java", "-jar", "/data/app.jar"]
