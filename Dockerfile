FROM eclipse-temurin:21-jdk
WORKDIR /app
COPY . .
RUN chmod +x mvnw || true
RUN ./mvnw clean package -DskipTests || mvn clean package -DskipTests
RUN sh -c "ls target/*.jar | grep -v original > jarpath.txt"
EXPOSE 8080
CMD ["sh", "-c", "java -jar $(cat jarpath.txt)"]