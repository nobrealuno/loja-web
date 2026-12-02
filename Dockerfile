FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B clean package -DskipTests
FROM tomcat:9.0-jdk21-temurin
COPY --from=build /app/target/loja-web-login.war /usr/local/tomcat/webapps/
