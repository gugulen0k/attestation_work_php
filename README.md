# Система тестирования

Веб-приложение для проведения тестирования с анонимным участием и административной панелью для управления результатами.

## 1. Инструкции по запуску проекта

### Требования
- Ruby 3.2.0 или выше
- PostgreSQL
- Node.js и Yarn

### Установка и запуск

1. Клонируйте репозиторий:
```bash
git clone <repository-url>
cd <project-directory>
```

2. Установите зависимости:
```bash
bundle install
yarn install
```

3. Настройте базу данных:
```bash
rails db:create
rails db:migrate
rails db:seed
```

4. Запустите сервер:
```bash
rails server
```

5. Откройте приложение в браузере:
```
http://localhost:3000
```

## 2. Функционал приложения

### Для пользователей
- Анонимное прохождение тестов
- Ввод имени перед началом теста
- Отображение вопросов с различными типами ответов (один или несколько вариантов)
- Мгновенный просмотр результатов после завершения теста
- Отображение набранных баллов и процента правильных ответов

### Для администраторов
- Защищенный вход в административную панель
- Просмотр всех результатов тестирования
- Статистика по среднему баллу и проценту правильных ответов
- Возможность выхода из системы

## 3. Примеры тестов

### Структура теста
- Каждый тест содержит набор вопросов
- Вопросы могут быть двух типов:
  - С одним правильным ответом
  - С несколькими правильными ответами
- Каждый вопрос имеет:
  - Текст вопроса
  - Набор вариантов ответов
  - Отметку о правильности каждого варианта

### Пример вопроса с одним ответом
```
Вопрос: Какой язык программирования используется в этом проекте?
Варианты ответов:
- Ruby
- Python
- JavaScript
- PHP
```

### Пример вопроса с несколькими ответами
```
Вопрос: Какие из перечисленных являются фреймворками Ruby?
Варианты ответов:
- Rails
- Sinatra
- Django
- Express
```

## 4. Структура базы данных

### Таблицы

#### questions
- id: integer (primary key)
- content: text
- question_type: string
- created_at: datetime
- updated_at: datetime

#### answers
- id: integer (primary key)
- question_id: integer (foreign key)
- content: text
- is_correct: boolean
- created_at: datetime
- updated_at: datetime

#### test_results
- id: integer (primary key)
- user_name: string
- score: integer
- percentage: decimal
- created_at: datetime
- updated_at: datetime

#### admins
- id: integer (primary key)
- email: string
- password_digest: string
- created_at: datetime
- updated_at: datetime

## 5. Скриншоты работы приложения

### Главная страница
![Главная страница](app/assets/images/screenshots/main.png)
*Страница с формой для начала теста*

### Страница теста
![Страница теста](app/assets/images/screenshots/test.png)
*Страница с вопросами теста*

### Результаты теста
![Результаты](app/assets/images/screenshots/results.png)
*Страница с результатами теста*

### Административная панель
![Админ панель](app/assets/images/screenshots/admin.png)
*Страница административной панели*

## Технологии

- Ruby on Rails
- PostgreSQL
- Tailwind CSS
- JavaScript
- HTML5
- CSS3
