-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3410
-- Время создания: Дек 24 2026 г., 15:50
-- Версия сервера: 8.4.13
-- Версия PHP: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `sales_desk10`
--

-- --------------------------------------------------------

--
-- Структура таблицы `buyers`
--

CREATE TABLE `buyers` (
  `buyer_id` int NOT NULL,
  `title` varchar(80) NOT NULL,
  `town` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `buyers`
--

INSERT INTO `buyers` (`buyer_id`, `title`, `town`) VALUES
(1, 'Мастерская Клён', 'Уфа'),
(2, 'Студия Линия', 'Казань'),
(3, 'Бюро Берег', 'Пермь'),
(4, 'Центр Север', 'Уфа'),
(5, 'Артель Камыш', 'Самара');

-- --------------------------------------------------------

--
-- Структура таблицы `catalog`
--

CREATE TABLE `catalog` (
  `sku` varchar(12) NOT NULL,
  `item_name` varchar(80) NOT NULL,
  `list_price` decimal(10,2) NOT NULL
) ;

--
-- Дамп данных таблицы `catalog`
--

INSERT INTO `catalog` (`sku`, `item_name`, `list_price`) VALUES
('KT-02', 'Комплект маркеров', 360.00),
('PL-14', 'Планер настольный', 850.00),
('PL-21', 'Планер магнитный', 1450.00),
('PN-07', 'Панель пробковая', 1950.00),
('ST-03', 'Стойка для буклетов', 2400.00),
('TB-05', 'Табличка настольная', 620.00);

-- --------------------------------------------------------

--
-- Структура таблицы `contacts`
--

CREATE TABLE `contacts` (
  `buyer_id` int NOT NULL,
  `contact_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `contacts`
--

INSERT INTO `contacts` (`buyer_id`, `contact_name`, `email`) VALUES
(1, 'Марина', 'office@klen.example'),
(2, 'Игорь', 'sale@line.example'),
(3, 'Вера', 'team@bereg.example'),
(4, 'Ильдар', 'order@sever.example');

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `order_id` int NOT NULL,
  `buyer_id` int NOT NULL,
  `booked` date NOT NULL,
  `due_on` date NOT NULL,
  `stage` enum('draft','accepted','shipped') NOT NULL DEFAULT 'draft'
) ;

--
-- Дамп данных таблицы `orders`
--

INSERT INTO `orders` (`order_id`, `buyer_id`, `booked`, `due_on`, `stage`) VALUES
(1001, 1, '2026-10-01', '2026-10-10', 'shipped'),
(1002, 2, '2026-10-03', '2026-10-13', 'shipped'),
(1003, 1, '2026-10-06', '2026-10-16', 'accepted'),
(1004, 3, '2026-10-10', '2026-10-25', 'accepted'),
(1005, 4, '2026-10-18', '2026-10-30', 'draft'),
(1006, 2, '2026-10-20', '2026-11-02', 'accepted');

-- --------------------------------------------------------

--
-- Дублирующая структура для представления `order_book`
-- (См. Ниже фактическое представление)
--
CREATE TABLE `order_book` (
`order_id` int
,`title` varchar(80)
,`due_on` date
,`stage` enum('draft','accepted','shipped')
,`sale_total` decimal(37,2)
,`paid` decimal(32,2)
,`balance` decimal(38,2)
);

-- --------------------------------------------------------

--
-- Структура таблицы `order_items`
--

CREATE TABLE `order_items` (
  `order_id` int NOT NULL,
  `sku` varchar(12) NOT NULL,
  `qty` smallint NOT NULL,
  `unit_price` decimal(10,2) NOT NULL
) ;

--
-- Дамп данных таблицы `order_items`
--

INSERT INTO `order_items` (`order_id`, `sku`, `qty`, `unit_price`) VALUES
(1001, 'KT-02', 4, 350.00),
(1001, 'PL-14', 5, 800.00),
(1002, 'ST-03', 2, 2350.00),
(1002, 'TB-05', 3, 600.00),
(1003, 'PL-21', 3, 1400.00),
(1003, 'PN-07', 2, 1900.00),
(1004, 'KT-02', 8, 340.00),
(1004, 'ST-03', 1, 2400.00),
(1005, 'PN-07', 4, 1900.00),
(1006, 'PL-14', 2, 850.00);

-- --------------------------------------------------------

--
-- Структура таблицы `receipts`
--

CREATE TABLE `receipts` (
  `receipt_id` int NOT NULL,
  `order_id` int NOT NULL,
  `received` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `reference_no` varchar(18) NOT NULL
) ;

--
-- Дамп данных таблицы `receipts`
--

INSERT INTO `receipts` (`receipt_id`, `order_id`, `received`, `amount`, `reference_no`) VALUES
(81, 1001, '2026-10-02', 3000.00, 'PAY-010'),
(82, 1001, '2026-10-08', 2400.00, 'PAY-016'),
(83, 1002, '2026-10-06', 2500.00, 'PAY-014'),
(84, 1003, '2026-10-07', 3000.00, 'PAY-015'),
(85, 1004, '2026-10-15', 1200.00, 'PAY-020'),
(86, 1006, '2026-10-21', 1700.00, 'PAY-023');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `buyers`
--
ALTER TABLE `buyers`
  ADD PRIMARY KEY (`buyer_id`),
  ADD UNIQUE KEY `title` (`title`);

--
-- Индексы таблицы `catalog`
--
ALTER TABLE `catalog`
  ADD PRIMARY KEY (`sku`),
  ADD UNIQUE KEY `item_name` (`item_name`);

--
-- Индексы таблицы `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`buyer_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `fk_order_buyer` (`buyer_id`);

--
-- Индексы таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_id`,`sku`),
  ADD KEY `fk_line_item` (`sku`);

--
-- Индексы таблицы `receipts`
--
ALTER TABLE `receipts`
  ADD PRIMARY KEY (`receipt_id`),
  ADD UNIQUE KEY `reference_no` (`reference_no`),
  ADD KEY `fk_receipt_order` (`order_id`);

-- --------------------------------------------------------

--
-- Структура для представления `order_book`
--
DROP TABLE IF EXISTS `order_book`;

CREATE ALGORITHM=UNDEFINED SQL SECURITY INVOKER VIEW `order_book`  AS SELECT `o`.`order_id` AS `order_id`, `b`.`title` AS `title`, `o`.`due_on` AS `due_on`, `o`.`stage` AS `stage`, coalesce(`s`.`total`,0) AS `sale_total`, coalesce(`r`.`paid`,0) AS `paid`, (coalesce(`s`.`total`,0) - coalesce(`r`.`paid`,0)) AS `balance` FROM (((`orders` `o` join `buyers` `b` on((`b`.`buyer_id` = `o`.`buyer_id`))) left join (select `order_items`.`order_id` AS `order_id`,sum((`order_items`.`qty` * `order_items`.`unit_price`)) AS `total` from `order_items` group by `order_items`.`order_id`) `s` on((`s`.`order_id` = `o`.`order_id`))) left join (select `receipts`.`order_id` AS `order_id`,sum(`receipts`.`amount`) AS `paid` from `receipts` group by `receipts`.`order_id`) `r` on((`r`.`order_id` = `o`.`order_id`))) ;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `contacts`
--
ALTER TABLE `contacts`
  ADD CONSTRAINT `fk_contact_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `buyers` (`buyer_id`);

--
-- Ограничения внешнего ключа таблицы `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_order_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `buyers` (`buyer_id`);

--
-- Ограничения внешнего ключа таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_line_item` FOREIGN KEY (`sku`) REFERENCES `catalog` (`sku`),
  ADD CONSTRAINT `fk_line_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Ограничения внешнего ключа таблицы `receipts`
--
ALTER TABLE `receipts`
  ADD CONSTRAINT `fk_receipt_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);
-- Дополнение к экспорту phpMyAdmin: восстановление пяти CHECK исходной схемы.
ALTER TABLE catalog ADD CONSTRAINT chk_catalog_price CHECK (list_price>0);
ALTER TABLE orders ADD CONSTRAINT chk_order_dates CHECK (due_on>=booked);
ALTER TABLE order_items ADD CONSTRAINT chk_qty CHECK (qty>0), ADD CONSTRAINT chk_sale_price CHECK (unit_price>0);
ALTER TABLE receipts ADD CONSTRAINT chk_receipt_amount CHECK (amount>0);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
