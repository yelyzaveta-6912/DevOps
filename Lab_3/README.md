# Лабораторна робота №3. Сontinuous Integration на прикладі github actions

## Завдання
1.	Проаналізувати репозитарій https://github.com/dandrushko/python-lab. Звернути увагу на Dockerfile та вміст файлу .github/workflows/sample-ci.yml
2.	На основі репозитарія https://github.com/dandrushko/python-lab для власного python-проєкту створити:
   
a.	Dockerfile

b.	Файл з описом python-залежностей requirements.txt

c.	Сценарій github actions .github/workflows/sample-ci.yml

3.	У налаштуваннях профілю на Dockerhub створити персональний токен “My Profile” -> Edit -> “Personal Access Tokens”
4.	У налаштуваннях github-репозитарію (Settings -> “Secrets and Variables” -> Actions) створити секрети:
   
a.	DOCKERHUB_USERNAME - персональний логін на docker hub

b.	DOCKERHUB_TOKEN - токен, згенерований на попередньому кроці

5.	Зробити git commit + git push та перевірити, що CI процес успішно завершився та побудований контейнер завантажено на docker hub.
6.	Опціонально. Завантажити контейнер на локальну машину, та запустити його за допомогою команди docker run -p 5000:5000 <image name>


## Реалізація

## Результати
