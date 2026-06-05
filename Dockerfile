# Etapa 1: Compilar usando Maven estándar
FROM eclipse-temurin:17-jdk-alpine AS build
# Instalar maven en el contenedor
RUN apk add --no-cache maven
COPY . .
# Usar 'mvn' directamente en lugar de './mvnw'
RUN mvn clean package -DskipTests

# Etapa 2: Ejecutar el archivo generado
FROM eclipse-temurin:17-jdk-alpine
COPY --from=build /target/maison-0.0.1-SNAPSHOT.jar app.jar
ENTRYPOINT ["java","-jar","/app.jar"]
