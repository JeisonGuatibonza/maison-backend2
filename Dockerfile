# Etapa 1: Compilar usando Maven estándar
FROM eclipse-temurin:17-jdk-alpine AS build
# Instalar maven en el contenedor
RUN apk add --no-cache maven
COPY . .
# Usar 'mvn' directamente en lugar de './mvnw'
RUN mvn clean package -DskipTests

# Etapa 2: Ejecutar el archivo generado
FROM eclipse-temurin:17-jdk-alpine
# Cambiamos el nombre aquí para que coincida con el que generó Maven
COPY --from=build /target/maison-1.0-SNAPSHOT.jar app.jar
ENTRYPOINT ["java","-jar","/app.jar"]
