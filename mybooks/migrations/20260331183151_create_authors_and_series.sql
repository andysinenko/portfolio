CREATE TABLE IF NOT EXISTS authors (
    id BIGSERIAL PRIMARY KEY,
    "name" varchar(512) NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
CREATE INDEX idx_authors_name ON things.authors USING btree (name);

SELECT setval(pg_get_serial_sequence('authors', 'id'), MAX(id)) FROM authors;
-------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS series (
    id BIGSERIAL PRIMARY KEY,
    "name" varchar(512) NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
CREATE INDEX idx_series_name ON things.series USING btree (name);


SELECT setval(pg_get_serial_sequence('series', 'id'), MAX(id)) FROM series;
----------------------------------------------------------------
CREATE TABLE IF NOT EXISTS places (
    id BIGSERIAL PRIMARY KEY,
    name varchar(512) NOT NULL,
    parent_id BIGINT,
    description varchar(512),
    level BIGINT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_places_level ON places (level);
CREATE INDEX idx_places_name ON places (name);
CREATE INDEX idx_places_parent ON places (parent_id);
CREATE INDEX idx_places_parent_level ON places (parent_id, level);
----------------------------------------------------------------
CREATE TABLE genres (
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  note VARCHAR(512),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_genre_name ON genre USING btree (name);

----------------------------------------------------------------
CREATE TABLE IF NOT EXISTS books (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    publication_year DATE,
    publisher VARCHAR(255),
    volume_number VARCHAR(50),
    author_id BIGINT REFERENCES authors(id),
    genre_id BIGINT REFERENCES genres(id),
    series_id BIGINT REFERENCES series(id),
    place_id BIGINT REFERENCES places(id),
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
    );
CREATE INDEX idx_books_title ON books USING btree (title);
CREATE INDEX idx_books_genre ON books USING btree (genre_id);
CREATE INDEX idx_books_author ON books USING btree (author_id);
CREATE INDEX idx_books_genre_series ON books USING btree (genre_id, series_id);
CREATE INDEX idx_books_series ON books USING btree (series_id);


INSERT INTO series (id, name) values (1, 'Библиотека современной фантастики');
INSERT INTO series (id, name) values (2, 'Мир приключений');
INSERT INTO series (id, name) values (3, 'Библиотека приключений и научной фантастики');
INSERT INTO series (id, name) values (4, 'Библиотека приключений');
INSERT INTO series (id, name) values (5, 'Библиотека путешествий и приключений');
INSERT INTO series (id, name) values (6, 'Всемирная библиотека приключений');
INSERT INTO series (id, name) values (7, 'Библиотека всемирной литературы');
INSERT INTO series (id, name) values (8, 'Литературные памятники');
INSERT INTO series (id, name) values (9, 'Библиотека русской литературы');
INSERT INTO series (id, name) values (10, 'Жизнь замечательных людей (ЖЗЛ)');

SELECT setval(pg_get_serial_sequence('series', 'id'), MAX(id)) FROM series;



INSERT INTO authors (id, name) VALUES
                                   (1, 'Уильям Шекспир'),
                                   (2, 'Джонатан Свифт'),
                                   (3, 'Даниель Дефо'),
                                   (4, 'Чарльз Диккенс'),
                                   (5, 'Оскар Уайльд'),
                                   (6, 'Джейн Остин'),
                                   (7, 'Вальтер Скотт'),
                                   (8, 'Виктор Гюго'),
                                   (9, 'Оноре де Бальзак'),
                                   (10, 'Гюстав Флобер'),
                                   (11, 'Эмиль Золя'),
                                   (12, 'Александр Дюма (отец)'),
                                   (13, 'Проспер Мериме'),
                                   (14, 'Стендаль'),
                                   (15, 'Гомер'),
                                   (16, 'Софокл'),
                                   (17, 'Эсхил'),
                                   (18, 'Аристофан'),
                                   (19, 'Данте Алигьери'),
                                   (20, 'Джованни Боккаччо'),
                                   (21, 'Франческо Петрарка'),
                                   (22, 'Мигель де Сервантес Сааведра'),
                                   (23, 'Лопе де Вега'),
                                   (24, 'Педро Кальдерон де ла Барка'),
                                   (25, 'Фёдор Михайлович Достоевский'),
                                   (26, 'Лев Николаевич Толстой'),
                                   (27, 'Антон Павлович Чехов'),
                                   (28, 'Иван Сергеевич Тургенев'),
                                   (29, 'Николай Васильевич Гоголь'),
                                   (30, 'Александр Сергеевич Пушкин'),
                                   (31, 'Михаил Юрьевич Лермонтов'),
                                   (32, 'Николай Алексеевич Некрасов'),
                                   (33, 'Иван Александрович Гончаров'),
                                   (34, 'Михаил Евграфович Салтыков-Щедрин'),
                                   (35, 'Александр Иванович Куприн'),
                                   (36, 'Иван Алексеевич Бунин'),
                                   (37, 'Максим Горький'),
                                   (38, 'Александр Александрович Блок'),
                                   (39, 'Анна Андреевна Ахматова'),
                                   (40, 'Марина Ивановна Цветаева'),
                                   (41, 'Сергей Александрович Есенин'),
                                   (42, 'Осип Эмильевич Мандельштам'),
                                   (43, 'Владимир Владимирович Маяковский'),
                                   (44, 'Борис Леонидович Пастернак'),
                                   (45, 'Андрей Белый'),
                                   (46, 'Валерий Брюсов'),
                                   (47, 'Зинаида Гиппиус'),
                                   (48, 'Дмитрий Мережковский'),
                                   (49, 'Марк Твен'),
                                   (50, 'Эрнест Хемингуэй'),
                                   (51, 'Фрэнсис Скотт Фицджеральд'),
                                   (52, 'Джон Стейнбек'),
                                   (53, 'Уильям Фолкнер'),
                                   (54, 'Эдгар Аллан По'),
                                   (55, 'Герман Мелвилл'),
                                   (56, 'Натаниэль Готорн'),
                                   (57, 'Генри Джеймс'),
                                   (58, 'Томас Харди'),
                                   (59, 'Джозеф Конрад'),
                                   (60, 'Джек Лондон'),
                                   (61, 'Джером Дэвид Сэлинджер'),
                                   (62, 'Джон Апдайк'),
                                   (63, 'Рэй Брэдбери'),
                                   (64, 'Айзек Азимов'),
                                   (65, 'Филип Дик'),
                                   (66, 'Курт Воннегут'),
                                   (67, 'Теннесси Уильямс'),
                                   (68, 'Юджин ОНил'),
                                   (69, 'Марсель Пруст'),
                                   (70, 'Альбер Камю'),
                                   (71, 'Жан-Поль Сартр'),
                                   (72, 'Андре Жид'),
                                   (73, 'Милан Кундера'),
                                   (74, 'Франц Кафка'),
                                   (75, 'Герман Гессе'),
                                   (76, 'Бертольт Брехт'),
                                   (77, 'Джеймс Джойс'),
                                   (78, 'Вирджиния Вулф'),
                                   (79, 'Джордж Оруэлл'),
                                   (80, 'Олдос Хаксли'),
                                   (81, 'Эрих Мария Ремарк'),
                                   (82, 'Гюнтер Грасс'),
                                   (83, 'Итало Кальвино'),
                                   (84, 'Умберто Эко'),
                                   (85, 'Луиджи Пиранделло'),
                                   (86, 'Габриэль Гарсиа Маркес'),
                                   (87, 'Хорхе Луис Борхес'),
                                   (88, 'Марио Варгас Льоса'),
                                   (89, 'Пабло Неруда'),
                                   (90, 'Октавио Пас'),
                                   (91, 'Хулио Кортасар'),
                                   (92, 'Хуан Рульфо'),
                                   (93, 'Карлос Фуэнтес'),
                                   (94, 'Джозеф Хеллер'),
                                   (95, 'Норман Мейлер'),
                                   (96, 'Стивен Кинг'),
                                   (97, 'Роберт Льюис Стивенсон'),
                                   (98, 'Михаил Булгаков'),
                                   (99, 'Владимир Набоков'),
                                   (100, 'Александр Солженицын'),
                                   (101, 'Михаил Шолохов'),
                                   (102, 'Борис Пастернак'),
                                   (103, 'Василий Гроссман'),
                                   (104, 'Константин Паустовский'),
                                   (105, 'Виктор Астафьев'),
                                   (106, 'Валентин Распутин'),
                                   (107, 'Чингиз Айтматов'),
                                   (108, 'Платон'),
                                   (109, 'Аристотель'),
                                   (110, 'Сенека'),
                                   (111, 'Марк Аврелий'),
                                   (112, 'Конфуций'),
                                   (113, 'Лао-цзы'),
                                   (114, 'Фридрих Ницше'),
                                   (115, 'Артур Шопенгауэр'),
                                   (116, 'Иммануил Кант'),
                                   (117, 'Георг Гегель'),
                                   (118, 'Иоганн Вольфганг Гёте'),
                                   (119, 'Фридрих Шиллер'),
                                   (120, 'Джон Милтон'),
                                   (121, 'Эмили Дикинсон'),
                                   (122, 'Уолт Уитмен'),
                                   (123, 'Шарлотта Бронте'),
                                   (124, 'Эмили Бронте'),
                                   (125, 'Энн Бронте'),
                                   (126, 'Гюстав Лебон'),
                                   (127, 'Генрик Ибсен'),
                                   (128, 'Кнут Гамсун'),
                                   (129, 'Сельма Лагерлёф'),
                                   (130, 'Астрид Линдгрен'),
                                   (131, 'Генри Дэвид Торо'),
                                   (132, 'Ральф Уолдо Эмерсон'),
                                   (133, 'Джон Китс'),
                                   (134, 'Перси Биши Шелли'),
                                   (135, 'Лорд Байрон'),
                                   (136, 'Альфред Теннисон'),
                                   (137, 'Вальтер Беньямин'),
                                   (138, 'Сэмюэл Беккет'),
                                   (139, 'Жорж Сименон'),
                                   (140, 'Патрик Зюскинд'),
                                   (141, 'Иэн Макьюэн'),
                                   (142, 'Кадзуо Исигуро'),
                                   (143, 'Харуки Мураками'),
                                   (144, 'Юкио Мисима'),
                                   (145, 'Рюноскэ Акутагава'),
                                   (146, 'Нагиб Махфуз'),
                                   (147, 'Габриэль Мистраль'),
                                   (148, 'Дерек Уолкотт'),
                                   (149, 'Тони Моррисон'),
                                   (150, 'Элис Уокер'),
                                   (151, 'Маргарет Этвуд'),
                                   (152, 'Энн Райс'),
                                   (153, 'Уильям Голдинг'),
                                   (154, 'Ивлин Во'),
                                   (155, 'Грэм Грин'),
                                   (156, 'Джордж Бернард Шоу'),
                                   (157, 'Генри Филдинг'),
                                   (158, 'Лоренс Стерн'),
                                   (159, 'Сэмюэл Ричардсон'),
                                   (160, 'Томас Манн'),
                                   (161, 'Эрнст Хемингуэй'),
                                   (162, 'Фрэнсис Бэкон'),
                                   (163, 'Мишель де Монтень'),
                                   (164, 'Жан де Лафонтен'),
                                   (165, 'Пьер Корнель'),
                                   (166, 'Жан Расин'),
                                   (167, 'Александр Поуп'),
                                   (168, 'Джонатан Эдвардс'),
                                   (169, 'Роберт Фрост'),
                                   (170, 'Лэнгстон Хьюз'),
                                   (171, 'Сильвия Плат'),
                                   (172, 'Тед Хьюз'),
                                   (173, 'Джон Голсуорси'),
                                   (174, 'Арнольд Беннет'),
                                   (175, 'Хилари Мантел'),
                                   (176, 'Дорис Лессинг'),
                                   (177, 'Марио Пьюзо'),
                                   (178, 'Трумен Капоте'),
                                   (179, 'Джек Керуак'),
                                   (180, 'Аллен Гинзберг'),
                                   (181, 'Уильям Берроуз'),
                                   (182, 'Чак Паланик'),
                                   (183, 'Филип Рот'),
                                   (184, 'Дон Делилло'),
                                   (185, 'Дэвид Фостер Уоллес'),
                                   (186, 'Салман Рушди'),
                                   (187, 'Орхан Памук'),
                                   (188, 'Эльфрида Елинек'),
                                   (189, 'Патрик Модиано'),
                                   (190, 'Мишель Уэльбек'),
                                   (191, 'Амин Маалуф'),
                                   (192, 'Хосе Сарамаго'),
                                   (193, 'Жозе де Аленкар'),
                                   (194, 'Мачадо де Ассис'),
                                   (195, 'Хорхе Амадо'),
                                   (196, 'Пауло Коэльо');
SELECT setval(pg_get_serial_sequence('authors', 'id'), MAX(id)) FROM authors;


INSERT INTO places (id, name, parent_id, description, level) VALUES
                                                                 (1, 'Home', NULL, 'квартира на Борщаговке', 1),
                                                                 (2, 'Hall', 1, 'коридор на Борщаговке', 2),
                                                                 (3, 'Room', 1, 'комната на Борщаговке', 2),
                                                                 (4, 'Balcony', 1, 'балкон на Борщаговке', 2),
                                                                 (5, 'Shelf', 2, 'шкаф в коридоре', 3),
                                                                 (6, 'Shelf', 3, 'шкаф в комнате', 3),
                                                                 (7, 'Shelf', 4, 'шкаф на балконе', 3),

                                                                 (8, 'Dacha', NULL, 'дача', 1),
                                                                 (9, 'Garage', 8, 'гараж на даче', 2),
                                                                 (10, 'Basement', 8, 'комната в подвале', 2),
                                                                 (11, 'Kitchen', 8, 'кухня на даче', 2),
                                                                 (12, 'Living room', 8, 'гостиная на 1 этаже', 2),
                                                                 (13, 'Room 1 on 2 floor', 8, 'комната 1 на 2 этаже', 2),
                                                                 (14, 'Room 2 on 2 floor', 8, 'комната 2 на 2 этаже', 2),
                                                                 (15, 'Hall on 2 floor', 8, 'коридор на 2 этаже', 2),
                                                                 (16, 'Attic', 8, 'чердак на даче', 2),
                                                                 (17, 'Utility block', 8, 'хозблок', 2),

                                                                 (18, 'Shelf', 9, 'стелаж в гараже', 3),
                                                                 (19, 'Shelf', 10, 'стелаж в подвале', 3),
                                                                 (20, 'Nightstand', 12, 'тумба в гостинной', 3),
                                                                 (21, 'Shelf', 12, 'шкаф в гостинной', 3),
                                                                 (22, 'Shelf', 13, 'шкаф в 1-й комнате', 3),
                                                                 (23, 'Shelf', 14, 'шкаф во 2-й комнате', 3),
                                                                 (24, 'Book shelf 1', 15, 'книжный 1 на 2-м этаже', 3),
                                                                 (25, 'Book shelf 2', 15, 'книжный 2 на 2-м этаже', 3),
                                                                 (26, 'Floor', 16, 'пол на чердаке', 3),
                                                                 (27, 'Bathroom', 17, 'ванная', 3),
                                                                 (28, 'Sauna', 17, 'баня', 3),
                                                                 (29, 'Henhouse', 17, 'курятник', 3),

                                                                 (30, 'Mother flat', NULL, 'квартира мамы', 1),
                                                                 (31, 'Big room mother flat', 30, 'большая комната маминой квартиры', 2),
                                                                 (32, 'Small room mother flat', 30, 'маленькая комната маминой квартиры', 2),
                                                                 (33, 'Hall mother flat', 30, 'коридор маминой квартиры', 2),
                                                                 (34, 'Shelf', 31, 'шкаф в большой комнате', 3),
                                                                 (35, 'Shelf', 32, 'шкаф в маленькой комнате', 3),
                                                                 (36, 'Shelf', 33, 'шкаф в коридоре', 3);

SELECT setval(pg_get_serial_sequence('places', 'id'), MAX(id)) FROM places;


INSERT INTO genres (id, name, note) VALUES
                                       (100, 'ROMANCE', 'Любовный роман'),
                                       (110, 'FICTION', 'Роман'),
                                       (120, 'FANTASY', 'Фэнтези'),
                                       (130, 'MYSTERY', 'Детектив'),
                                       (140, 'THRILLER', 'Триллер'),
                                       (150, 'ADVENTURE', 'Приключения'),
                                       (160, 'HISTORICAL_FICTION', 'Исторический роман'),
                                       (170, 'BIOGRAPHY', 'Биография'),
                                       (180, 'MEMOIR', 'Мемуары'),
                                       (190, 'ACADEMIC', 'Научная литература'),
                                       (200, 'POPULAR_SCIENCE', 'Научно-популярная литература'),
                                       (210, 'PHILOSOPHY', 'Философия'),
                                       (220, 'POETRY', 'Поэзия'),
                                       (230, 'DRAMA', 'Драма'),
                                       (240, 'COMEDY', 'Комедия'),
                                       (250, 'HORROR', 'Ужасы'),
                                       (260, 'RELIGIOUS', 'Религиозная литература'),
                                       (270, 'ESSAY', 'Эссе'),
                                       (280, 'REFERENCE', 'Справочная литература'),
                                       (290, 'CHILDREN', 'Детская литература'),
                                       (300, 'HUMOR', 'Юмор и сатира'),
                                       (310, 'FOLKLORE', 'Фольклор'),
                                       (320, 'MYTHOLOGY', 'Мифология'),
                                       (330, 'EPIC', 'Эпопея'),
                                       (340, 'EROTIC', 'Эротическая литература'),
                                       (350, 'JOURNALISM', 'Публицистика'),
                                       (360, 'POLITICAL', 'Политическая литература'),
                                       (370, 'CYBERPUNK', 'Киберпанк'),
                                       (380, 'POST_APOCALYPTIC', 'Постапокалипсис'),
                                       (390, 'ALTERNATE_HISTORY', 'Альтернативная история'),
                                       (400, 'MAGICAL_REALISM', 'Магический реализм'),
                                       (410, 'SOCIAL_PROSE', 'Социальная проза'),
                                       (420, 'CLASSICS', 'Классическая литература'),
                                       (430, 'CONTEMPORARY', 'Современная литература'),
                                       (440, 'WAR_FICTION', 'Военная проза'),
                                       (450, 'LITRPG', 'ЛитРПГ'),
                                       (460, 'HARD_SCIENCE_FICTION', 'Хай-тек фантастика'),
                                       (470, 'SPACE_OPERA', 'Космическая опера'),
                                       (480, 'STEAMPUNK', 'Паропанк'),
                                       (490, 'DYSTOPIA', 'Антиутопия'),
                                       (500, 'UTOPIA', 'Утопия'),
                                       (510, 'GOTHIC', 'Готическая литература'),
                                       (520, 'POLICE_NOVEL', 'Полицейский роман'),
                                       (530, 'SPY_NOVEL', 'Шпионский роман'),
                                       (540, 'PSYCHOLOGICAL_PROSE', 'Психологическая проза'),
                                       (550, 'CRITICISM', 'Критика и литературоведение'),
                                       (560, 'PLAY', 'Пьеса'),
                                       (600, 'IT', 'АйТи'),
                                       (601, 'ASSEMBLER', 'Ассеблер'),
                                       (602, 'C++', 'C++'),
                                       (603, 'C LANGUAGE', 'Язык C'),
                                       (604, 'ALGORITHMS AND DATA STRUCTURES', 'Алгоритмы и структуры данных'),
                                       (605, 'NETWORKS', 'Сети'),
                                       (606, 'CRYPTOGRAPHY', 'Криптография');

SELECT setval(pg_get_serial_sequence('genre', 'id'), MAX(id)) FROM genres;


INSERT INTO books
(id, publication_year, author_id, title, publisher, volume_number, genre_id, series_id, description, place_id, created_at, updated_at)
VALUES
    (1, '1975-01-01', 1,  'Book 1', 'Publisher 1', '1', 100, 1, 'Description of Book 1', 1, NOW() - INTERVAL '50 years', NOW() - INTERVAL '50 years'),
    (2, '1976-01-01', 2, 'Book 2', 'Publisher 2', '2', 200, 1, 'Description of Book 2', 2, NOW() - INTERVAL '49 years', NOW() - INTERVAL '49 years'),
    (3, '1977-01-01', 3, 'Book 3', 'Publisher 3', '3', 300, 2, 'Description of Book 3', 3, NOW() - INTERVAL '48 years', NOW() - INTERVAL '48 years'),
    (4, '1978-01-01', 4, 'Book 4', 'Publisher 4', '4', 100, 2, 'Description of Book 4', 4, NOW() - INTERVAL '47 years', NOW() - INTERVAL '47 years'),
    (5, '1979-01-01', 5, 'Book 5', 'Publisher 5', '5', 200, 3, 'Description of Book 5', 5, NOW() - INTERVAL '46 years', NOW() - INTERVAL '46 years'),
    (6, '1980-01-01', 6, 'Book 6', 'Publisher 6', '6', 300, 3, 'Description of Book 6', 6, NOW() - INTERVAL '45 years', NOW() - INTERVAL '45 years'),
    (7, '1981-01-01', 7, 'Book 7', 'Publisher 7', '7', 100, 4, 'Description of Book 7', 7, NOW() - INTERVAL '44 years', NOW() - INTERVAL '44 years'),
    (8, '1982-01-01', 8, 'Book 8', 'Publisher 8', '8', 200, 4, 'Description of Book 8', 8, NOW() - INTERVAL '43 years', NOW() - INTERVAL '43 years'),
    (9, '1983-01-01', 9, 'Book 9', 'Publisher 9', '9', 300, 5, 'Description of Book 9', 9, NOW() - INTERVAL '42 years', NOW() - INTERVAL '42 years'),
    (10, '1984-01-01', 10, 'Book 10', 'Publisher 10', '10', 100, 5, 'Description of Book 10', 10, NOW() - INTERVAL '41 years', NOW() - INTERVAL '41 years'),

    (11, '1985-01-01', 11, 'Book 11', 'Publisher 11', '11', 200, 6, 'Description of Book 11', 11, NOW() - INTERVAL '40 years', NOW() - INTERVAL '40 years'),
    (12, '1986-01-01', 12, 'Book 12', 'Publisher 12', '12', 300, 6, 'Description of Book 12', 12, NOW() - INTERVAL '39 years', NOW() - INTERVAL '39 years'),
    (13, '1987-01-01', 13, 'Book 13', 'Publisher 13', '13', 100, 7, 'Description of Book 13', 13, NOW() - INTERVAL '38 years', NOW() - INTERVAL '38 years'),
    (14, '1988-01-01', 14, 'Book 14', 'Publisher 14', '14', 200, 7, 'Description of Book 14', 14, NOW() - INTERVAL '37 years', NOW() - INTERVAL '37 years'),
    (15, '1989-01-01', 15, 'Book 15', 'Publisher 15', '15', 300, 8, 'Description of Book 15', 15, NOW() - INTERVAL '36 years', NOW() - INTERVAL '36 years'),

    (16, '1990-01-01', 16, 'Book 16', 'Publisher 16', '16', 100, 8, 'Description of Book 16', 16, NOW() - INTERVAL '35 years', NOW() - INTERVAL '35 years'),
    (17, '1991-01-01', 17, 'Book 17', 'Publisher 17', '17', 200, 9, 'Description of Book 17', 17, NOW() - INTERVAL '34 years', NOW() - INTERVAL '34 years'),
    (18, '1992-01-01', 18, 'Book 18', 'Publisher 18', '18', 300, 9, 'Description of Book 18', 18, NOW() - INTERVAL '33 years', NOW() - INTERVAL '33 years'),
    (19, '1993-01-01', 19, 'Book 19', 'Publisher 19', '19', 100, 10, 'Description of Book 19', 19, NOW() - INTERVAL '32 years', NOW() - INTERVAL '32 years'),
    (20, '1994-01-01', 20, 'Book 20', 'Publisher 20', '20', 200, 10, 'Description of Book 20', 20, NOW() - INTERVAL '31 years', NOW() - INTERVAL '31 years'),

    (21, '1995-01-01', 21, 'Book 21', 'Publisher 21', '21', 300, 1, 'Description of Book 21', 1, NOW() - INTERVAL '30 years', NOW() - INTERVAL '30 years'),
    (22, '1996-01-01', 22, 'Book 22', 'Publisher 22', '22', 100, 2, 'Description of Book 22', 2, NOW() - INTERVAL '29 years', NOW() - INTERVAL '29 years'),
    (23, '1997-01-01', 23, 'Book 23', 'Publisher 23', '23', 200, 3, 'Description of Book 23', 3, NOW() - INTERVAL '28 years', NOW() - INTERVAL '28 years'),
    (24, '1998-01-01', 24, 'Book 24', 'Publisher 24', '24', 300, 4, 'Description of Book 24', 4, NOW() - INTERVAL '27 years', NOW() - INTERVAL '27 years'),
    (25, '1999-01-01', 25, 'Book 25', 'Publisher 25', '25', 100, 5, 'Description of Book 25', 5, NOW() - INTERVAL '26 years', NOW() - INTERVAL '26 years'),

    (26, '2000-01-01', 26, 'Book 26', 'Publisher 26', '26', 200, 6, 'Description of Book 26', 6, NOW() - INTERVAL '25 years', NOW() - INTERVAL '25 years'),
    (27, '2001-01-01', 27, 'Book 27', 'Publisher 27', '27', 300, 7, 'Description of Book 27', 7, NOW() - INTERVAL '24 years', NOW() - INTERVAL '24 years'),
    (28, '2002-01-01', 28, 'Book 28', 'Publisher 28', '28', 100, 8, 'Description of Book 28', 8, NOW() - INTERVAL '23 years', NOW() - INTERVAL '23 years'),
    (29, '2003-01-01', 29, 'Book 29', 'Publisher 29', '29', 200, 9, 'Description of Book 29', 9, NOW() - INTERVAL '22 years', NOW() - INTERVAL '22 years'),
    (30, '2004-01-01', 30, 'Book 30', 'Publisher 30', '30', 300, 10, 'Description of Book 30', 10, NOW() - INTERVAL '21 years', NOW() - INTERVAL '21 years'),

    (31, '2005-01-01', 31, 'Book 31', 'Publisher 31', '31', 100, 1, 'Description of Book 31', 11, NOW() - INTERVAL '20 years', NOW() - INTERVAL '20 years'),
    (32, '2006-01-01', 32, 'Book 32', 'Publisher 32', '32', 200, 2, 'Description of Book 32', 12, NOW() - INTERVAL '19 years', NOW() - INTERVAL '19 years'),
    (33, '2007-01-01', 33, 'Book 33', 'Publisher 33', '33', 300, 3, 'Description of Book 33', 13, NOW() - INTERVAL '18 years', NOW() - INTERVAL '18 years'),
    (34, '2008-01-01', 34, 'Book 34', 'Publisher 34', '34', 100, 4, 'Description of Book 34', 14, NOW() - INTERVAL '17 years', NOW() - INTERVAL '17 years'),
    (35, '2009-01-01', 35, 'Book 35', 'Publisher 35', '35', 200, 5, 'Description of Book 35', 15, NOW() - INTERVAL '16 years', NOW() - INTERVAL '16 years'),

    (36, '2010-01-01', 36, 'Book 36', 'Publisher 36', '36', 300, 6, 'Description of Book 36', 16, NOW() - INTERVAL '15 years', NOW() - INTERVAL '15 years'),
    (37, '2011-01-01', 37, 'Book 37', 'Publisher 37', '37', 100, 7, 'Description of Book 37', 17, NOW() - INTERVAL '14 years', NOW() - INTERVAL '14 years'),
    (38, '2012-01-01', 38, 'Book 38', 'Publisher 38', '38', 200, 8, 'Description of Book 38', 18, NOW() - INTERVAL '13 years', NOW() - INTERVAL '13 years'),
    (39, '2013-01-01', 39, 'Book 39', 'Publisher 39', '39', 300, 9, 'Description of Book 39', 19, NOW() - INTERVAL '12 years', NOW() - INTERVAL '12 years'),
    (40, '2014-01-01', 40, 'Book 40', 'Publisher 40', '40', 100, 10, 'Description of Book 40', 20, NOW() - INTERVAL '11 years', NOW() - INTERVAL '11 years');
SELECT setval(pg_get_serial_sequence('books', 'id'), MAX(id)) FROM books;