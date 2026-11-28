# Лабораторно-практическая работа №15: Работа с СУБД MySQL

**Студент:** Утепкалиев Тлеужан  
**База данных:** `kinotower`  
**Префикс таблиц:** `utepkaliyev_` (также подготовлен вариант `utepkaliev_`)

---

## 1. Описание структуры таблиц и внешних ключей

### Таблицы базы данных:
1. **`utepkaliyev_genders`** (Справочник полов)
   - `id` — tinyint, Primary Key, AUTO_INCREMENT
   - `name` — varchar(10), NOT NULL
   - *Данные:* 5 записей (Мужской, Женский, Не указан, Другой, Небинарный).

2. **`utepkaliyev_countries`** (Справочник стран)
   - `id` — smallint, Primary Key, AUTO_INCREMENT
   - `name` — varchar(50), NOT NULL
   - *Данные:* 6 записей (США, Казахстан, Великобритания, Франция, Япония, Германия).

3. **`utepkaliyev_categories`** (Категории / Жанры)
   - `id` — int, Primary Key, AUTO_INCREMENT
   - `name` — varchar(150), NOT NULL
   - `parent_id` — int, Foreign Key, NULL (связь на `categories(id)`)
   - `deleted_at` — datetime, NULL
   - *Данные:* 6 записей (Фильмы, Сериалы, Боевики, Комедии, Фантастика, Драмы).

4. **`utepkaliyev_users`** (Пользователи)
   - `id` — int, Primary Key, AUTO_INCREMENT
   - `fio` — varchar(150), NOT NULL
   - `birthday` — date, NULL
   - `gender_id` — tinyint, Foreign Key, NOT NULL (связь на `genders(id)`)
   - `email` — varchar(50), NOT NULL
   - `password` — varchar(255), NOT NULL
   - `created_at` — datetime, NOT NULL
   - `deleted_at` — datetime, NULL
   - *Данные:* 5 пользователей (включая автора работы).

5. **`utepkaliyev_films`** (Фильмы)
   - `id` — int, Primary Key, AUTO_INCREMENT
   - `name` — varchar(150), NOT NULL
   - `country_id` — smallint, Foreign Key, NOT NULL (связь на `countries(id)`)
   - `duration` — smallint UNSIGNED, NOT NULL
   - `year_of_issue` — year, NOT NULL
   - `age` — tinyint UNSIGNED, NOT NULL
   - `link_img` — varchar(255), NULL
   - `link_kinopoisk` — varchar(255), NULL
   - `link_video` — varchar(255), NOT NULL
   - `created_at` — datetime, NOT NULL
   - `deleted_at` — datetime, NULL
   - *Данные:* 5 фильмов (Интерстеллар, Начало, Томирис, Джентльмены, 1+1).

6. **`utepkaliyev_categories_films`** (Связь фильмов и категорий, M:M)
   - `id` — int, Primary Key, AUTO_INCREMENT
   - `category_id` — int, Foreign Key, NOT NULL (связь на `categories(id)`)
   - `film_id` — int, Foreign Key, NOT NULL (связь на `films(id)`)
   - *Данные:* 9 связей фильмов и категорий.

7. **`utepkaliyev_reviews`** (Рецензии / отзывы)
   - `id` — int, Primary Key, AUTO_INCREMENT
   - `film_id` — int, Foreign Key, NOT NULL (связь на `films(id)`)
   - `user_id` — int, Foreign Key, NOT NULL (связь на `users(id)`)
   - `message` — text, NOT NULL
   - `created_at` — datetime, NOT NULL
   - `is_approved` — tinyint, NOT NULL, DEFAULT 0
   - `deleted_at` — datetime, NULL
   - *Данные:* 5 рецензий от пользователей.

8. **`utepkaliyev_ratings`** (Оценки / баллы фильмов)
   - `id` — int, Primary Key, AUTO_INCREMENT
   - `film_id` — int, Foreign Key, NOT NULL (связь на `films(id)`)
   - `user_id` — int, Foreign Key, NOT NULL (связь на `users(id)`)
   - `ball` — tinyint UNSIGNED, NOT NULL
   - `created_at` — datetime, NOT NULL
   - *Данные:* 5 оценок от пользователей (от 8 до 10 баллов).

---

## 2. Схема связей (Foreign Keys)
- `utepkaliyev_users (gender_id)` &rarr; `utepkaliyev_genders (id)`
- `utepkaliyev_categories (parent_id)` &rarr; `utepkaliyev_categories (id)`
- `utepkaliyev_films (country_id)` &rarr; `utepkaliyev_countries (id)`
- `utepkaliyev_categories_films (category_id)` &rarr; `utepkaliyev_categories (id)`
- `utepkaliyev_categories_films (film_id)` &rarr; `utepkaliyev_films (id)`
- `utepkaliyev_reviews (film_id)` &rarr; `utepkaliyev_films (id)`
- `utepkaliyev_reviews (user_id)` &rarr; `utepkaliyev_users (id)`
- `utepkaliyev_ratings (film_id)` &rarr; `utepkaliyev_films (id)`
- `utepkaliyev_ratings (user_id)` &rarr; `utepkaliyev_users (id)`

---

## 3. Инструкция по импорту дампа

### В phpMyAdmin:
1. Откройте phpMyAdmin (например, `http://localhost/openserver/phpmyadmin/` или `http://localhost:8080`).
2. В верхнем меню выберите вкладку **Импорт** (Import).
3. Нажмите кнопку **Выберите файл** и укажите `kinotower.sql`.
4. Нажмите **Вперёд** (Go) внизу страницы.
5. База данных `kinotower` со всеми таблицами, связями и данными будет успешно создана!

### В MySQL Workbench:
1. Подключитесь к вашему MySQL серверу.
2. В верхнем меню выберите `File` &rarr; `Open SQL Script...` и выберите `kinotower.sql`.
3. Нажмите кнопку с молнией (**Execute**) для выполнения всех команд.
4. Обновите список схем в левой панели (**Navigator -> Schemas**).
