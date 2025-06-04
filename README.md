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
git clone https://github.com/gugulen0k/attestation_work_php.git
cd attestation_work_php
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
Вопрос: What is the capital of France?
Варианты ответов:
- London
- Paris
- Berlin
- Madrid
```

### Пример вопроса с несколькими ответами
```
Вопрос: Which of the following are programming languages?
Варианты ответов:
- Ruby
- Python
- HTML
- CSS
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
![image](https://github.com/user-attachments/assets/cee0f5d5-7ad8-4a56-85c2-1e978eecf666)

### Результаты теста
![image](https://github.com/user-attachments/assets/9718285d-b2ad-4f8c-9b2f-74dd123df828)

### Форма авторизации
![image](https://github.com/user-attachments/assets/a267a444-9ab7-46d9-ab7c-8743c1e47011)

### Административная панель
![image](https://github.com/user-attachments/assets/47040c35-cdd6-401a-a62e-73e2389c39f3)

## Технологии

- Ruby on Rails
- PostgreSQL
- Tailwind CSS
- JavaScript
- HTML5
- CSS3
