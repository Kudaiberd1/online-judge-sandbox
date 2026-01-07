# Use lightweight Java image
FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY . .

RUN chmod +x run.sh

CMD ["./run.sh"]
