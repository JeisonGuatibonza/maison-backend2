# Etapa 1: Compilar usando Maven
FROM eclipse-temurin:17-jdk-alpine AS build
COPY . .
# ESTA ES LA LÍNEA NUEVA: Le damos permiso de ejecución al archivo
RUN chmod +x ./mvnw
RUN ./mvnw clean package -DskipTests

# Etapa 2: Ejecutar el archivo generado
FROM eclipse-temurin:17-jdk-alpine
# Asegúrate de que el nombre del JAR sea exactamente el que se generó
COPY --from=build /target/maison-0.0.1-SNAPSHOT.jar app.jar
ENTRYPOINT ["java","-jar","/app.jar"]
