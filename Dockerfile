FROM gradle:9.9.3-jdk25@sha256:eac075c62b05b8129307dace8bdfd5da4e7c9c87ef0fc896324ef1608bab8742 as builder
USER root
COPY . .
RUN gradle --no-daemon build
FROM gcr.io/distroless/java25@sha256:954d156a5bc4f3a7ccd53b2e07cb7b246f50a0ccd77713a7fb735e8d86432815
ENV JAVA_TOOL_OPTIONS -XX:+ExitOnOutOfMemoryError
COPY --from=builder /home/gradle/build/libs/fint-kontroll-role-factory-*.jar /data/app.jar
CMD ["/data/app.jar"]