# images
 docker pull ubuntu   # Скачать образ
 docker images    # Список лакальных образов
 docker rmi hello-wolrd  # Удалить образ 


# Contares
docker run -d --name con-name ubuntu  # Запустить контейнер в фон режиме
docker ps   # Показать запущенные контейниры 
        -a   # Показать все контейнеры 

docker exec -it con-name sh  # Зайти внутрь рабочего контейнера 
docker stop con-name    # Остановить контейнер 
docker start con-name  # Запустить контейнер

docker system prune    # УДалить все контейнеры
