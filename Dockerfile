FROM maven:3.10.2-eclipse-temurin-25 AS build
WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn --batch-mode --no-transfer-progress clean package

FROM tomcat:11.0.29-jdk25-temurin-noble
ENV PORT=8080
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /build/target/JavaServ.war /usr/local/tomcat/webapps/JavaServ.war
EXPOSE 8080
CMD sed -i "s/8080/${PORT}/g" /usr/local/tomcat/conf/server.xml && catalina.sh run