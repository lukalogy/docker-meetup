# Используем легкий образ с JRE
FROM alpine/java:21.0.1-jre

# Рабочая директория внутри контейнера
WORKDIR /app

# Копируем наш jar-файл в контейнер
COPY target/banking-api-test-0.0.1-SNAPSHOT.jar app.jar

# Говорим, какой порт слушает приложение
EXPOSE 8083

# Команда для запуска приложения
ENTRYPOINT ["java", "-jar", "app.jar"]