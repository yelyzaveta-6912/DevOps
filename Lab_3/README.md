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
### Підготовка та контейнеризація власного Python-проєкту
Для виконання завдання використано власний Python-проєкт [HappyTails](https://github.com/yelyzaveta-6912/happytails) — REST API
інтернет-магазину товарів для домашніх тварин, розроблений із використанням Flask та SQLite.
На основі репозиторію викладача підготовлено такі конфігураційні файли:

| Файл | Призначення |
|---|---|
| [Dockerfile](Dockerfile) | Конфігурація збирання Docker-образу на основі `python:3.12-slim` |
| [requirements.txt](requirements.txt) | Перелік необхідних Python-залежностей |
| [.dockerignore](.dockerignore) | Виключення службових та конфіденційних файлів із контексту збирання |
| [ci.yml](ci.yml) | Сценарій автоматизованого CI-конвеєра |

Для локального збирання Docker-образу виконано команду:
```bash
docker build -t happytails:local .
```
Збирання образу успішно завершено за 11.6 с.

<img width="1803" height="713" alt="Снимок экрана 2026-12-06 131350" src="https://github.com/user-attachments/assets/14a56114-2e15-4da7-9b97-a50445c02da5" />

За допомогою команди `docker images happytails` підтверджено створення образу з тегом `local` та розміром 228 MB.

<img width="757" height="81" alt="Снимок экрана 2026-12-06 131411" src="https://github.com/user-attachments/assets/099e939c-341e-499a-882c-93897f395eaa" />

### Локальний запуск та перевірка контейнера
Для запуску контейнера виконано команду:
```bash
docker run -d --name happytails-container -p 127.0.0.1:5000:5000 happytails:local
```
За допомогою команд `docker ps` та `docker logs happytails-container` підтверджено успішний запуск контейнера та вебсервера Flask.

<img width="1586" height="378" alt="Снимок экрана 2026-12-06 131716" src="https://github.com/user-attachments/assets/58bda6be-cc88-4581-a6a3-8a23588ede2d" />

Перевірено доступність вебсервісу за адресою http://127.0.0.1:5000/health.
Отримано відповідь `{"status":"ok"}`.

<img width="336" height="95" alt="Снимок экрана 2026-12-06 131756" src="https://github.com/user-attachments/assets/91e0c0bd-fe65-428c-b654-1fb0bccb13d2" />

У контейнері створено обліковий запис адміністратора та виконано GET-запит до `/items` із використанням HTTP Basic Authentication.
Сервер повернув каталог із 10 товарів у форматі JSON зі статусом `200 OK`.

<img width="1810" height="633" alt="Снимок экрана 2026-12-06 132014" src="https://github.com/user-attachments/assets/012d71e6-9c23-4395-8df9-df889864872e" />

### Підключення локального проєкту до GitHub через SSH
Для захищеної взаємодії локального Git-репозиторію з GitHub згенеровано пару SSH-ключів за алгоритмом Ed25519.

<img width="1061" height="768" alt="Снимок экрана 2026-12-06 134742" src="https://github.com/user-attachments/assets/1d06be20-74e0-4491-a1e4-6f83d23ce7c3" />

Публічний ключ додано до налаштувань облікового запису GitHub.
За допомогою команди `ssh -T git@github.com` підтверджено успішну аутентифікацію.

<img width="965" height="78" alt="Снимок экрана 2026-12-06 134752" src="https://github.com/user-attachments/assets/d938b801-7d91-492d-8c08-63cc2343637c" />

Локальний проєкт опубліковано в репозиторії [yelyzaveta-6912/happytails](https://github.com/yelyzaveta-6912/happytails) за допомогою Git через SSH.

### Налаштування Docker Hub та персонального токена
Для зберігання автоматично зібраних Docker-образів створено публічний репозиторій [yelyzaveta12/happytails](https://hub.docker.com/r/yelyzaveta12/happytails) у Docker Hub.

<img width="878" height="301" alt="Снимок экрана 2026-12-06 140207" src="https://github.com/user-attachments/assets/4fb35ad7-c5ba-4a80-93fd-95d473510ac5" />

Для аутентифікації GitHub Actions у Docker Hub створено Personal Access Token із такими параметрами:

| Параметр | Значення |
|---|---|
| Назва | HappyTails GitHub Actions |
| Термін дії | 90 днів |
| Права доступу | Repo Read & Write |

<img width="839" height="640" alt="Снимок экрана 2026-12-06 140412" src="https://github.com/user-attachments/assets/c25dd0ce-2c5f-4dbc-8d2f-7f9f0404158c" />

### Налаштування GitHub Secrets
У налаштуваннях основного GitHub-репозиторію створено два секрети для аутентифікації в Docker Hub.

| Назва секрету | Призначення |
|---|---|
| `DOCKERHUB_USERNAME` | Ім'я користувача Docker Hub |
| `DOCKERHUB_TOKEN` | Персональний токен доступу |

<img width="1163" height="226" alt="Снимок экрана 2026-12-06 141141" src="https://github.com/user-attachments/assets/e2169e21-cf13-419b-a9de-034df6ab53ae" />

Використання GitHub Secrets дозволяє передавати облікові данідо CI-конвеєра без їх безпосереднього зазначення у вихідному коді.

### Реалізація CI-конвеєра GitHub Actions
На основі прикладу викладача розроблено сценарій [.github/workflows/ci.yml](https://github.com/yelyzaveta-6912/happytails/blob/main/.github/workflows/ci.yml).
CI-конвеєр складається з двох послідовних завдань:

| Job | Призначення |
|---|---|
| Tests and Coverage | Встановлення залежностей, запуск pytest, контроль покриття та формування звітів |
| Docker Build and Push | Аутентифікація в реєстрах, збирання та публікація Docker-образу |

Додатково реалізовано кешування Python-залежностей та Docker-шарів, збереження артефактів тестування, 
формування Job Summary та публікацію образів у Docker Hub і GitHub Container Registry.

Збирання та публікація Docker-образу здійснюються після успішного проходження тестів і досягнення встановленого порогу покриття 90% для подій, 
що дозволяють публікацію.

Після створення конфігурації виконано `git commit` та `git push` до гілки `main`, що ініціювало автоматичний запуск CI-конвеєра.

<img width="1214" height="686" alt="Снимок экрана 2026-12-06 142137" src="https://github.com/user-attachments/assets/217d51fc-ea9b-457f-b370-09696c25cceb" />

## Результати
### Перевірка виконання CI-конвеєра
Після виконання `git push` автоматично запущено CI-конвеєр HappyTails CI у [GitHub Actions](https://github.com/yelyzaveta-6912/happytails/actions).
Процес успішно завершено за 1 хв 15 с.

<img width="1459" height="157" alt="Снимок экрана 2026-12-06 142252" src="https://github.com/user-attachments/assets/6d55631f-5865-4e39-9c10-5383a21447c3" />

Обидва завдання CI-конвеєра виконано послідовнота завершено зі статусом Success.

| Завдання | Тривалість | Статус |
|---|---:|---|
| Tests and Coverage | 21 с | Success |
| Docker Build and Push | 47 с | Success |
| Загальна тривалість CI | 1 хв 15 с | Success |

<img width="1866" height="552" alt="Снимок экрана 2026-12-06 142315" src="https://github.com/user-attachments/assets/84494ec5-8c6b-43a2-a9e6-f8d053e48856" />

### Автоматизоване тестування та формування звітів
У процесі виконання CI проведено автоматизоване тестування застосунку та перевірку покриття програмного коду.
Отримано покриття близько 95%, що перевищує встановлений поріг 90%.

<img width="1435" height="566" alt="Снимок экрана 2026-12-06 142326" src="https://github.com/user-attachments/assets/31305eb2-a763-4698-a255-5696462cc02a" />

Після успішного проходження тестування виконано автоматичне збирання Docker-образу за 25 с.
Процес завершено зі статусом `completed`.

<img width="1430" height="582" alt="Снимок экрана 2026-12-06 142340" src="https://github.com/user-attachments/assets/97120f68-b7a9-483b-940f-4b30cf4bb897" />

За результатами виконання CI сформовано два артефакти.

| Артефакт | Розмір | Призначення |
|---|---:|---|
| `test-reports` | 44.2 KB | Звіти тестування та покриття у форматах XML та HTML |
| `.dockerbuild` | 77.6 KB | Детальна інформація про збирання Docker-образу |

<img width="1440" height="331" alt="Снимок экрана 2026-12-06 142709" src="https://github.com/user-attachments/assets/f51f764d-5908-414f-8a64-a757e6adb8f3" />

### Автоматична публікація Docker-образу
Після успішного завершення тестування та збирання Docker-образ автоматично опубліковано в репозиторії
[yelyzaveta12/happytails](https://hub.docker.com/r/yelyzaveta12/happytails/tags) у Docker Hub із двома тегами.

| Тег | Призначення |
|---|---|
| `latest` | Актуальна версія Docker-образу |
| `sha-ae2a806` | Версія образу, прив'язана до конкретного Git-коміту |

Опублікований образ має архітектуру `linux/amd64` та стиснений розмір 51.87 MB.
Обидва теги посилаються на один образ, що підтверджується однаковим Digest.

<img width="1846" height="904" alt="Снимок экрана 2026-12-06 142636" src="https://github.com/user-attachments/assets/e7706520-81e7-4811-9197-827ab9ffc1c5" />

### Виконання опціонального завдання

Для перевірки працездатності автоматично опублікованого образу виконано його завантаження з Docker Hub:
```bash
docker pull yelyzaveta12/happytails:latest
```
На основі завантаженого образу створено та запущено контейнер:
```bash
docker run -d --name happytails-ci -p 127.0.0.1:5001:5000 yelyzaveta12/happytails:latest
```
Зовнішній порт 5001 використано для уникнення конфлікту з раніше запущеним контейнером на порту 5000.
За допомогою команд `docker ps` та `curl.exe -i http://127.0.0.1:5001/health` підтверджено успішний запуск контейнера та доступність вебсервісу. 
Отримано статус `200 OK` та JSON-відповідь `{"status":"ok"}`.

<img width="1793" height="713" alt="Снимок экрана 2026-12-06 142842" src="https://github.com/user-attachments/assets/6aa210f4-758f-4343-8d2a-907c9200aa7a" />

Таким чином, підтверджено працездатність повного CI-конвеєра: від внесення змін до вихідного коду до автоматичної публікації Docker-образу та його запуску на локальній машині.
