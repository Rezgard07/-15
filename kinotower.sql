-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- База данных: `kinotower`
-- Лабораторно-практическая работа №15: Работа с СУБД MySQL
-- Студент: Утепкалиев Тлеужан (префикс таблиц: utepkaliyev_)

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `kinotower`
--
CREATE DATABASE IF NOT EXISTS `kinotower` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `kinotower`;

-- --------------------------------------------------------

--
-- Структура таблицы `utepkaliyev_genders`
--
DROP TABLE IF EXISTS `utepkaliyev_ratings`;
DROP TABLE IF EXISTS `utepkaliyev_reviews`;
DROP TABLE IF EXISTS `utepkaliyev_categories_films`;
DROP TABLE IF EXISTS `utepkaliyev_films`;
DROP TABLE IF EXISTS `utepkaliyev_categories`;
DROP TABLE IF EXISTS `utepkaliyev_users`;
DROP TABLE IF EXISTS `utepkaliyev_countries`;
DROP TABLE IF EXISTS `utepkaliyev_genders`;

CREATE TABLE `utepkaliyev_genders` (
  `id` tinyint(4) NOT NULL AUTO_INCREMENT,
  `name` varchar(10) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `utepkaliyev_genders`
--
INSERT INTO `utepkaliyev_genders` (`id`, `name`) VALUES
(1, 'Мужской'),
(2, 'Женский'),
(3, 'Не указан'),
(4, 'Другой'),
(5, 'Небинарный');

-- --------------------------------------------------------

--
-- Структура таблицы `utepkaliyev_countries`
--
CREATE TABLE `utepkaliyev_countries` (
  `id` smallint(6) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `utepkaliyev_countries`
--
INSERT INTO `utepkaliyev_countries` (`id`, `name`) VALUES
(1, 'США'),
(2, 'Казахстан'),
(3, 'Великобритания'),
(4, 'Франция'),
(5, 'Япония'),
(6, 'Германия');

-- --------------------------------------------------------

--
-- Структура таблицы `utepkaliyev_users`
--
CREATE TABLE `utepkaliyev_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fio` varchar(150) NOT NULL,
  `birthday` date DEFAULT NULL,
  `gender_id` tinyint(4) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_users_gender` (`gender_id`),
  CONSTRAINT `fk_users_gender` FOREIGN KEY (`gender_id`) REFERENCES `utepkaliyev_genders` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `utepkaliyev_users`
--
INSERT INTO `utepkaliyev_users` (`id`, `fio`, `birthday`, `gender_id`, `email`, `password`, `created_at`, `deleted_at`) VALUES
(1, 'Утепкалиев Тлеужан', '2004-05-15', 1, 'tleuzhan@example.com', '$2y$10$e8wZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t3', '2026-01-10 12:00:00', NULL),
(2, 'Иванов Иван Иванович', '1998-03-22', 1, 'ivanov@example.com', '$2y$10$w8kZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t4', '2026-01-15 14:30:00', NULL),
(3, 'Петрова Анна Сергеевна', '2001-11-05', 2, 'petrova@example.com', '$2y$10$m8kZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t5', '2026-02-01 09:15:00', NULL),
(4, 'Смирнов Алексей Викторович', '1995-07-19', 1, 'smirnov@example.com', '$2y$10$p8kZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t6', '2026-02-14 18:20:00', NULL),
(5, 'Кузнецова Елена Павловна', '2002-09-30', 2, 'kuznetsova@example.com', '$2y$10$q8kZ3o9Wk2q3X1A5b6c7de8f9g0h1i2j3k4l5m6n7o8p9q0r1s2t7', '2026-03-01 11:45:00', NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `utepkaliyev_categories`
--
CREATE TABLE `utepkaliyev_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_categories_parent` (`parent_id`),
  CONSTRAINT `fk_categories_parent` FOREIGN KEY (`parent_id`) REFERENCES `utepkaliyev_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `utepkaliyev_categories`
--
INSERT INTO `utepkaliyev_categories` (`id`, `name`, `parent_id`, `deleted_at`) VALUES
(1, 'Фильмы', NULL, NULL),
(2, 'Сериалы', NULL, NULL),
(3, 'Боевики', 1, NULL),
(4, 'Комедии', 1, NULL),
(5, 'Фантастика', 1, NULL),
(6, 'Драмы', 1, NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `utepkaliyev_films`
--
CREATE TABLE `utepkaliyev_films` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `country_id` smallint(6) NOT NULL,
  `duration` smallint(5) UNSIGNED NOT NULL,
  `year_of_issue` year(4) NOT NULL,
  `age` tinyint(3) UNSIGNED NOT NULL,
  `link_img` varchar(255) DEFAULT NULL,
  `link_kinopoisk` varchar(255) DEFAULT NULL,
  `link_video` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_films_country` (`country_id`),
  CONSTRAINT `fk_films_country` FOREIGN KEY (`country_id`) REFERENCES `utepkaliyev_countries` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `utepkaliyev_films`
--
INSERT INTO `utepkaliyev_films` (`id`, `name`, `country_id`, `duration`, `year_of_issue`, `age`, `link_img`, `link_kinopoisk`, `link_video`, `created_at`, `deleted_at`) VALUES
(1, 'Интерстеллар', 1, 169, 2014, 12, 'https://example.com/img/interstellar.jpg', 'https://www.kinopoisk.ru/film/258687/', 'https://example.com/video/interstellar.mp4', '2026-01-10 10:00:00', NULL),
(2, 'Начало', 1, 148, 2010, 16, 'https://example.com/img/inception.jpg', 'https://www.kinopoisk.ru/film/447301/', 'https://example.com/video/inception.mp4', '2026-01-11 11:00:00', NULL),
(3, 'Томирис', 2, 156, 2019, 16, 'https://example.com/img/tomiris.jpg', 'https://www.kinopoisk.ru/film/1115160/', 'https://example.com/video/tomiris.mp4', '2026-01-12 12:00:00', NULL),
(4, 'Джентльмены', 3, 113, 2019, 18, 'https://example.com/img/gentlemen.jpg', 'https://www.kinopoisk.ru/film/1143242/', 'https://example.com/video/gentlemen.mp4', '2026-01-13 13:00:00', NULL),
(5, '1+1 (Неприкасаемые)', 4, 112, 2011, 16, 'https://example.com/img/intouchables.jpg', 'https://www.kinopoisk.ru/film/535341/', 'https://example.com/video/intouchables.mp4', '2026-01-14 14:00:00', NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `utepkaliyev_categories_films`
--
CREATE TABLE `utepkaliyev_categories_films` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL,
  `film_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_cf_category` (`category_id`),
  KEY `fk_cf_film` (`film_id`),
  CONSTRAINT `fk_cf_category` FOREIGN KEY (`category_id`) REFERENCES `utepkaliyev_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cf_film` FOREIGN KEY (`film_id`) REFERENCES `utepkaliyev_films` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `utepkaliyev_categories_films`
--
INSERT INTO `utepkaliyev_categories_films` (`id`, `category_id`, `film_id`) VALUES
(1, 5, 1),
(2, 6, 1),
(3, 3, 2),
(4, 5, 2),
(5, 6, 3),
(6, 3, 4),
(7, 4, 4),
(8, 4, 5),
(9, 6, 5);

-- --------------------------------------------------------

--
-- Структура таблицы `utepkaliyev_reviews`
--
CREATE TABLE `utepkaliyev_reviews` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `film_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `created_at` datetime NOT NULL,
  `is_approved` tinyint(4) NOT NULL DEFAULT 0,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_reviews_film` (`film_id`),
  KEY `fk_reviews_user` (`user_id`),
  CONSTRAINT `fk_reviews_film` FOREIGN KEY (`film_id`) REFERENCES `utepkaliyev_films` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_reviews_user` FOREIGN KEY (`user_id`) REFERENCES `utepkaliyev_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `utepkaliyev_reviews`
--
INSERT INTO `utepkaliyev_reviews` (`id`, `film_id`, `user_id`, `message`, `created_at`, `is_approved`, `deleted_at`) VALUES
(1, 1, 1, 'Шедевр мирового кинематографа! Музыка Ханса Циммера и визуальный ряд просто космические.', '2026-02-10 15:30:00', 1, NULL),
(2, 2, 2, 'Невероятный многоуровневый сюжет, Нолан как всегда на высоте. Концовка интригует.', '2026-02-12 18:45:00', 1, NULL),
(3, 3, 3, 'Отличный исторический фильм о мужестве сакской царицы. Костюмы и сражения переданы реалистично.', '2026-02-15 20:10:00', 1, NULL),
(4, 4, 4, 'Гай Ричи вернулся к своему фирменному гангстерскому стилю. Диалоги и харизма актеров просто блеск.', '2026-02-18 21:00:00', 1, NULL),
(5, 5, 5, 'Очень душевный, добрый и жизнеутверждающий фильм. Смотрел несколько раз с огромным удовольствием.', '2026-02-20 16:20:00', 1, NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `utepkaliyev_ratings`
--
CREATE TABLE `utepkaliyev_ratings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `film_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `ball` tinyint(3) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_ratings_film` (`film_id`),
  KEY `fk_ratings_user` (`user_id`),
  CONSTRAINT `fk_ratings_film` FOREIGN KEY (`film_id`) REFERENCES `utepkaliyev_films` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ratings_user` FOREIGN KEY (`user_id`) REFERENCES `utepkaliyev_users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `utepkaliyev_ratings`
--
INSERT INTO `utepkaliyev_ratings` (`id`, `film_id`, `user_id`, `ball`, `created_at`) VALUES
(1, 1, 1, 10, '2026-02-10 15:28:00'),
(2, 2, 2, 9, '2026-02-12 18:40:00'),
(3, 3, 3, 8, '2026-02-15 20:05:00'),
(4, 4, 4, 10, '2026-02-18 20:55:00'),
(5, 5, 5, 10, '2026-02-20 16:15:00');

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
