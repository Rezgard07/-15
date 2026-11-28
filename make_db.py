import sqlite3
import os

db_path = r'C:\Users\Rezgard\Desktop\ЛПР15\kinotower.db'
if os.path.exists(db_path):
    os.remove(db_path)

conn = sqlite3.connect(db_path)
cur = conn.cursor()
cur.execute('PRAGMA foreign_keys = ON;')

# 1. genders
cur.execute('''
CREATE TABLE utepkaliyev_genders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(10) NOT NULL
);
''')
genders = [
    (1, 'Мужской'),
    (2, 'Женский'),
    (3, 'Не указан'),
    (4, 'Другой'),
    (5, 'Небинарный')
]
cur.executemany('INSERT INTO utepkaliyev_genders VALUES (?, ?)', genders)

# 2. countries
cur.execute('''
CREATE TABLE utepkaliyev_countries (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(50) NOT NULL
);
''')
countries = [
    (1, 'США'),
    (2, 'Казахстан'),
    (3, 'Великобритания'),
    (4, 'Франция'),
    (5, 'Япония'),
    (6, 'Германия')
]
cur.executemany('INSERT INTO utepkaliyev_countries VALUES (?, ?)', countries)

# 3. categories
cur.execute('''
CREATE TABLE utepkaliyev_categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(150) NOT NULL,
    parent_id INTEGER,
    deleted_at DATETIME,
    FOREIGN KEY (parent_id) REFERENCES utepkaliyev_categories(id)
);
''')
categories = [
    (1, 'Фильмы', None, None),
    (2, 'Сериалы', None, None),
    (3, 'Боевики', 1, None),
    (4, 'Комедии', 1, None),
    (5, 'Фантастика', 1, None),
    (6, 'Драмы', 1, None)
]
cur.executemany('INSERT INTO utepkaliyev_categories VALUES (?, ?, ?, ?)', categories)

# 4. users
cur.execute('''
CREATE TABLE utepkaliyev_users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    fio VARCHAR(150) NOT NULL,
    birthday DATE,
    gender_id INTEGER NOT NULL,
    email VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL,
    deleted_at DATETIME,
    FOREIGN KEY (gender_id) REFERENCES utepkaliyev_genders(id)
);
''')
users = [
    (1, 'Утепкалиев Тлеужан', '2004-05-15', 1, 'tleuzhan@example.com', '$2y$10$e8wZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t3', '2026-01-10 12:00:00', None),
    (2, 'Иванов Иван Иванович', '1998-03-22', 1, 'ivanov@example.com', '$2y$10$w8kZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t4', '2026-01-15 14:30:00', None),
    (3, 'Петрова Анна Сергеевна', '2001-11-05', 2, 'petrova@example.com', '$2y$10$m8kZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t5', '2026-02-01 09:15:00', None),
    (4, 'Смирнов Алексей Викторович', '1995-07-19', 1, 'smirnov@example.com', '$2y$10$p8kZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t6', '2026-02-14 18:20:00', None),
    (5, 'Кузнецова Елена Павловна', '2002-09-30', 2, 'kuznetsova@example.com', '$2y$10$q8kZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t7', '2026-03-01 11:45:00', None)
]
cur.executemany('INSERT INTO utepkaliyev_users VALUES (?, ?, ?, ?, ?, ?, ?, ?)', users)

# 5. films
cur.execute('''
CREATE TABLE utepkaliyev_films (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(150) NOT NULL,
    country_id INTEGER NOT NULL,
    duration INTEGER NOT NULL,
    year_of_issue INTEGER NOT NULL,
    age INTEGER NOT NULL,
    link_img VARCHAR(255),
    link_kinopoisk VARCHAR(255),
    link_video VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL,
    deleted_at DATETIME,
    FOREIGN KEY (country_id) REFERENCES utepkaliyev_countries(id)
);
''')
films = [
    (1, 'Интерстеллар', 1, 169, 2014, 12, 'https://example.com/img/interstellar.jpg', 'https://www.kinopoisk.ru/film/258687/', 'https://example.com/video/interstellar.mp4', '2026-01-10 10:00:00', None),
    (2, 'Начало', 1, 148, 2010, 16, 'https://example.com/img/inception.jpg', 'https://www.kinopoisk.ru/film/447301/', 'https://example.com/video/inception.mp4', '2026-01-11 11:00:00', None),
    (3, 'Томирис', 2, 156, 2019, 16, 'https://example.com/img/tomiris.jpg', 'https://www.kinopoisk.ru/film/1115160/', 'https://example.com/video/tomiris.mp4', '2026-01-12 12:00:00', None),
    (4, 'Джентльмены', 3, 113, 2019, 18, 'https://example.com/img/gentlemen.jpg', 'https://www.kinopoisk.ru/film/1143242/', 'https://example.com/video/gentlemen.mp4', '2026-01-13 13:00:00', None),
    (5, '1+1 (Неприкасаемые)', 4, 112, 2011, 16, 'https://example.com/img/intouchables.jpg', 'https://www.kinopoisk.ru/film/535341/', 'https://example.com/video/intouchables.mp4', '2026-01-14 14:00:00', None)
]
cur.executemany('INSERT INTO utepkaliyev_films VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', films)

# 6. categories_films
cur.execute('''
CREATE TABLE utepkaliyev_categories_films (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER NOT NULL,
    film_id INTEGER NOT NULL,
    FOREIGN KEY (category_id) REFERENCES utepkaliyev_categories(id),
    FOREIGN KEY (film_id) REFERENCES utepkaliyev_films(id)
);
''')
cf = [
    (1, 5, 1),
    (2, 6, 1),
    (3, 3, 2),
    (4, 5, 2),
    (5, 6, 3),
    (6, 3, 4),
    (7, 4, 4),
    (8, 4, 5),
    (9, 6, 5)
]
cur.executemany('INSERT INTO utepkaliyev_categories_films VALUES (?, ?, ?)', cf)

# 7. reviews
cur.execute('''
CREATE TABLE utepkaliyev_reviews (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    film_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    message TEXT NOT NULL,
    created_at DATETIME NOT NULL,
    is_approved INTEGER NOT NULL DEFAULT 0,
    deleted_at DATETIME,
    FOREIGN KEY (film_id) REFERENCES utepkaliyev_films(id),
    FOREIGN KEY (user_id) REFERENCES utepkaliyev_users(id)
);
''')
reviews = [
    (1, 1, 1, 'Шедевр мирового кинематографа! Музыка Ханса Циммера космическая.', '2026-02-10 15:30:00', 1, None),
    (2, 2, 2, 'Невероятный многоуровневый сюжет, Нолан как всегда на высоте.', '2026-02-12 18:45:00', 1, None),
    (3, 3, 3, 'Отличный исторический фильм о царице. Костюмы реалистичные.', '2026-02-15 20:10:00', 1, None),
    (4, 4, 4, 'Гай Ричи вернулся к фирменному стилю. Диалоги шикарные.', '2026-02-18 21:00:00', 1, None),
    (5, 5, 5, 'Очень душевный и жизнеутверждающий фильм. Смотрел несколько раз.', '2026-02-20 16:20:00', 1, None)
]
cur.executemany('INSERT INTO utepkaliyev_reviews VALUES (?, ?, ?, ?, ?, ?, ?)', reviews)

# 8. ratings
cur.execute('''
CREATE TABLE utepkaliyev_ratings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    film_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    ball INTEGER NOT NULL,
    created_at DATETIME NOT NULL,
    FOREIGN KEY (film_id) REFERENCES utepkaliyev_films(id),
    FOREIGN KEY (user_id) REFERENCES utepkaliyev_users(id)
);
''')
ratings = [
    (1, 1, 1, 10, '2026-02-10 15:28:00'),
    (2, 2, 2, 9, '2026-02-12 18:40:00'),
    (3, 3, 3, 8, '2026-02-15 20:05:00'),
    (4, 4, 4, 10, '2026-02-18 20:55:00'),
    (5, 5, 5, 10, '2026-02-20 16:15:00')
]
cur.executemany('INSERT INTO utepkaliyev_ratings VALUES (?, ?, ?, ?, ?)', ratings)

conn.commit()
conn.close()
print("Successfully generated kinotower.db")
