CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INTEGER
);

INSERT INTO products (name, description, category, price, quantity) VALUES
('Lenovo ThinkPad E14',     'Ноутбук 14", Intel Core i5, 16 GB RAM, SSD 512 GB',  'Computers',   425000.00, 12),
('HP Pavilion 15',          'Ноутбук 15.6", Ryzen 5, 8 GB RAM, SSD 512 GB',       'Computers',   349000.00, 8),
('ASUS VivoBook 16',        'Ноутбук 16", Intel Core i7, 16 GB RAM, SSD 1 TB',    'Computers',   485000.00, 5),
('Apple MacBook Air M2',    'Ноутбук 13.6", чип M2, 8 GB RAM, SSD 256 GB',        'Computers',   620000.00, 6),
('Dell OptiPlex 3000',      'Настольный ПК, Core i3, 8 GB RAM, SSD 256 GB',       'Computers',   259000.00, 10),
('Samsung Galaxy S24',      'Смартфон 6.2", 8 GB RAM, 256 GB',                    'Smartphones', 439000.00, 15),
('iPhone 15',               'Смартфон 6.1", 128 GB, чёрный',                      'Smartphones', 459000.00, 9),
('Xiaomi Redmi Note 13',    'Смартфон 6.67", 8 GB RAM, 256 GB',                   'Smartphones', 119000.00, 30),
('Google Pixel 8',          'Смартфон 6.2", 8 GB RAM, 128 GB',                    'Smartphones', 329000.00, 7),
('Realme C67',              'Смартфон 6.72", 8 GB RAM, 256 GB',                   'Smartphones', 89000.00, 25),
('Logitech MX Master 3S',   'Беспроводная мышь, 8000 DPI',                        'Accessories', 54000.00, 20),
('Keychron K2',             'Механическая беспроводная клавиатура',               'Accessories', 62000.00, 14),
('Anker USB-C Hub 7-in-1',  'Док-станция USB-C, HDMI, SD, USB 3.0',               'Accessories', 24000.00, 40),
('Sony WH-1000XM5',         'Беспроводные наушники с шумоподавлением',            'Accessories', 169000.00, 11),
('Logitech C920 HD Pro',    'Веб-камера Full HD 1080p',                           'Accessories', 38000.00, 18),
('Dell U2723QE',            'Монитор 27", 4K UHD, IPS, USB-C',                    'Monitors',    259000.00, 6),
('LG 24MP400',              'Монитор 24", Full HD, IPS, 75 Hz',                   'Monitors',    64000.00, 22),
('Samsung Odyssey G5',      'Игровой монитор 27", QHD, 144 Hz, изогнутый',        'Monitors',    189000.00, 9),
('AOC 27B2H',               'Монитор 27", Full HD, IPS',                          'Monitors',    78000.00, 16),
('Samsung 970 EVO Plus 1TB','Накопитель NVMe M.2 SSD, 1 TB',                      'Storage',     58000.00, 25),
('WD Blue SN580 500GB',     'Накопитель NVMe M.2 SSD, 500 GB',                    'Storage',     33000.00, 30),
('Seagate Barracuda 2TB',   'Жёсткий диск 3.5", 7200 rpm, 2 TB',                  'Storage',     42000.00, 17),
('SanDisk Extreme Portable','Внешний SSD 1 TB, USB 3.2',                          'Storage',     69000.00, 13),
('Kingston DataTraveler 64GB','USB-флешка 64 GB, USB 3.2',                        'Storage',     5500.00, 100);
