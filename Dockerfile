FROM gcr.io/distroless/java25-debian13:nonroot@sha256:1824306a43ade0e23658a606e8b6bd4422778a5e5d437cfc7c4035dce32396ca

WORKDIR /app
COPY target/anzu-*.jar app.jar

EXPOSE 8080
# The base image's ENTRYPOINT ["java", "-jar"] would swallow any JVM flags, so give the full command.
# --enable-native-access: grpc-netty-shaded (via spring-cloud-gcp pubsub) uses Unsafe/native on JDK 25.
ENTRYPOINT ["java", "--enable-native-access=ALL-UNNAMED", "-jar", "app.jar"]
