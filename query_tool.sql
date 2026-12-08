-- Создание главной таблицы "Предметы"
CREATE TABLE Items (
    item_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    characteristics TEXT,
    item_type VARCHAR(50) NOT NULL,
    rarity VARCHAR(30) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    is_tradable BOOLEAN NOT NULL,
    is_sellable BOOLEAN NOT NULL
);

-- Создание зависимой таблицы "Инвентарь" с внешним ключом и каскадированием
CREATE TABLE Inventory (
    inventory_id SERIAL PRIMARY KEY,
    character_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    item_id INTEGER NOT NULL,
    acquired_at TIMESTAMP NOT NULL,
    is_active BOOLEAN NOT NULL,
    strength_bonus INTEGER NOT NULL DEFAULT 0,
    armor_bonus INTEGER NOT NULL DEFAULT 0,
    health_bonus INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT fk_inventory_item 
        FOREIGN KEY (item_id) 
        REFERENCES Items (item_id) 
        ON UPDATE CASCADE 
        ON DELETE CASCADE
);

-- Заполнение таблицы Items (10 записей)
INSERT INTO Items (name, characteristics, item_type, rarity, price, is_tradable, is_sellable) VALUES
('Меч Рассвета', 'Увеличивает урон по нежити на 15%', 'Оружие', 'Редкий', 450.00, TRUE, TRUE),
('Щит Стража', 'Блокирует до 20% физического урона', 'Щит', 'Обычный', 120.50, TRUE, TRUE),
('Кольцо Теней', 'Повышает скрытность в ночное время', 'Аксессуар', 'Эпический', 1200.00, FALSE, TRUE),
('Зелье здоровья', 'Мгновенно восстанавливает 50 HP', 'Расходник', 'Обычный', 25.00, TRUE, TRUE),
('Доспех Дракона', 'Высокая защита от огня', 'Броня', 'Легендарный', 5000.00, FALSE, FALSE),
('Лук Охотника', 'Увеличивает дальность стрельбы', 'Оружие', 'Необычный', 210.00, TRUE, TRUE),
('Сапоги Скорохода', 'Увеличивает скорость передвижения на 10%', 'Обувь', 'Редкий', 600.00, TRUE, TRUE),
('Амулет Мудрости', NULL, 'Аксессуар', 'Необычный', 180.00, TRUE, TRUE),
('Шлем Берсерка', 'Усиливает критический удар при низком HP', 'Шлем', 'Эпический', 1450.75, FALSE, TRUE),
('Ржавый кинжал', 'Старое оружие новичка', 'Оружие', 'Обычный', 10.00, TRUE, TRUE);

-- Заполнение таблицы Inventory (10 записей)
INSERT INTO Inventory (character_id, user_id, item_id, acquired_at, is_active, strength_bonus, armor_bonus, health_bonus) VALUES
(101, 1, 1, '2026-10-01 12:30:00', TRUE, 15, 0, 0),
(101, 1, 2, '2026-10-01 12:35:00', TRUE, 0, 12, 20),
(101, 1, 4, '2026-10-02 14:10:00', FALSE, 0, 0, 50),
(102, 2, 3, '2026-10-03 18:20:00', TRUE, 5, 2, 10),
(102, 2, 6, '2026-10-04 09:15:00', TRUE, 10, 0, 0),
(103, 3, 5, '2026-10-05 21:00:00', TRUE, 25, 50, 150),
(103, 3, 9, '2026-10-06 11:45:00', FALSE, 20, 15, 30),
(104, 4, 7, '2026-10-07 16:05:00', TRUE, 0, 5, 15),
(104, 4, 8, '2026-10-08 19:50:00', TRUE, 3, 3, 25),
(105, 5, 10, '2026-10-09 10:00:00', FALSE, 2, 0, 0);

-- 1. Проверка каскадного обновления: меняем item_id с 10 на 100 в главной таблице
UPDATE Items SET item_id = 100 WHERE item_id = 10;

-- Убеждаемся, что в таблице Inventory у персонажа 105 item_id автоматически стал 100
SELECT * FROM Inventory WHERE character_id = 105;

-- 2. Проверка каскадного удаления: удаляем предмет с item_id = 100 из главной таблицы
DELETE FROM Items WHERE item_id = 100;

-- Убеждаемся, что запись об этом предмете автоматически удалилась из Inventory
SELECT * FROM Inventory WHERE item_id = 100;