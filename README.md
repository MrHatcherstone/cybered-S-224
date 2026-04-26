# Lab 4

Файлы для сборки лежат в этом каталоге:

- `Dockerfile`
- `index.html`
- `image.png`
- `yandex.list`

## Что уже реализовано

- зеркало apt вынесено в `sources.list.d`
- выполняются `apt-get update` и `apt-get upgrade`
- ставится `nginx`
- очищается apt-cache
- создаётся `/var/www/company.com/img`
- копируются `index.html` и `image.png`
- выставляются права `754`
- создаются пользователь и группа через build args
- пользователь добавляется в группу
- выставляется `chown -R`
- через `sed` меняется корень сайта
- через `sed` меняется пользователь `nginx` в `/etc/nginx/nginx.conf`

## Сборка

Пример с вашими значениями:

```bash
docker build \
  --build-arg SITE_NAME=company.com \
  --build-arg APP_USER=ivan \
  --build-arg APP_GROUP=ivanov \
  --build-arg REPO_NAME=yandex \
  -t test .
```

## Запуск

```bash
docker run -d --name lab4 -p 80:80 test
docker ps
docker exec -ti lab4 bash
```

## Проверка процессов

Внутри контейнера:

```bash
ps -ef | grep nginx
```

## Проверка страницы

На хосте:

```bash
curl http://127.0.0.1:80
```

## Публикация в Docker Hub

```bash
docker login
docker tag test <dockerhub-user>/cybered-lab4:latest
docker push <dockerhub-user>/cybered-lab4:latest
```
