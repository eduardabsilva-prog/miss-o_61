-- =====================================
-- CLASSES
-- =====================================
CREATE TABLE classes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT,
    descricao TEXT
);

INSERT INTO classes (nome, descricao) VALUES
('Guerreiro','Combate corpo a corpo'),
('Mago','Magia'),
('Arqueiro','Longo alcance'),
('Ladino','Furtividade'),
('Paladino','Defesa'),
('Necromante','Sombras'),
('Bárbaro','Força'),
('Druida','Natureza'),
('Monge','Agilidade'),
('Bardo','Suporte'),
('Cavaleiro','Tanque'),
('Feiticeiro','Magia pura'),
('Assassino','Crítico'),
('Clérigo','Cura'),
('Engenheiro','Tecnologia'),
('Samurai','Precisão'),
('Ninja','Velocidade'),
('Caçador','Rastreamento'),
('Templário','Luz'),
('Alquimista','Poções');

-- =====================================
-- PERSONAGENS
-- =====================================
CREATE TABLE personagens (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT,
    nivel INTEGER,
    vida INTEGER,
    mana INTEGER,
    classe_id INTEGER,
    FOREIGN KEY (classe_id) REFERENCES classes(id)
);

INSERT INTO personagens (nome,nivel,vida,mana,classe_id) VALUES
('Arthas',10,500,100,1),
('Merlin',12,300,500,2),
('Legolas',11,400,150,3),
('Shadow',9,350,120,4),
('Uther',13,600,200,5),
('Morgana',14,280,550,6),
('Conan',10,650,80,7),
('Elune',12,320,400,8),
('Lee',11,450,200,9),
('Lute',8,300,300,10),
('Ragnar',9,550,90,7),
('Sylvanas',15,350,300,3),
('Thorin',11,700,50,1),
('Zed',13,400,200,13),
('Ayla',10,320,420,8),
('Kenshin',14,480,150,16),
('Hanzo',12,430,180,3),
('Akira',11,390,220,17),
('Darius',13,620,100,1),
('Selene',12,300,500,2);

-- =====================================
-- ÁREAS
-- =====================================
CREATE TABLE areas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT
);

INSERT INTO areas (nome) VALUES
('Vale'),('Floresta'),('Montanha'),('Deserto'),('Pântano'),
('Ruínas'),('Cidade'),('Ilha'),('Caverna'),('Templo'),
('Castelo'),('Fortaleza'),('Vila'),('Porto'),('Tundra'),
('Cânion'),('Planície'),('Bosque'),('Arena'),('Laboratório');

-- =====================================
-- FOG OF WAR
-- =====================================
CREATE TABLE mapa_descoberta (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    personagem_id INTEGER,
    area_id INTEGER,
    status TEXT,
    data_descoberta DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (personagem_id) REFERENCES personagens(id),
    FOREIGN KEY (area_id) REFERENCES areas(id)
);

INSERT INTO mapa_descoberta (personagem_id,area_id,status) VALUES
(1,1,'descoberto'),(1,2,'descoberto'),
(2,3,'descoberto'),(2,4,'explorando'),
(3,5,'descoberto'),(3,6,'explorando'),
(4,7,'descoberto'),(5,8,'descoberto'),
(6,9,'explorando'),(7,10,'descoberto'),
(8,11,'explorando'),(9,12,'descoberto'),
(10,13,'descoberto'),(11,14,'explorando'),
(12,15,'descoberto'),(13,16,'descoberto'),
(14,17,'explorando'),(15,18,'descoberto'),
(16,19,'descoberto'),(17,20,'explorando');

-- =====================================
-- ITENS
-- =====================================
CREATE TABLE itens (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT,
    poder INTEGER,
    valor INTEGER
);

INSERT INTO itens (nome,poder,valor) VALUES
('Espada',50,100),('Arco',40,90),('Cajado',60,120),
('Poção Vida',100,50),('Armadura',60,150),
('Adaga',30,70),('Escudo',40,110),('Elixir Mana',120,60),
('Anel Mágico',80,200),('Botas Leves',20,50),
('Capa Sombria',35,90),('Machado',55,130),
('Lança',45,100),('Grimório',70,180),
('Poção Força',90,75),('Luvas de Aço',25,60),
('Amuleto Sagrado',85,210),('Armadura Pesada',80,220),
('Bomba',100,140),('Kit Engenharia',60,160);

-- =====================================
-- INVENTÁRIO
-- =====================================
CREATE TABLE inventario (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    personagem_id INTEGER,
    item_id INTEGER,
    quantidade INTEGER,
    FOREIGN KEY (personagem_id) REFERENCES personagens(id),
    FOREIGN KEY (item_id) REFERENCES itens(id)
);

INSERT INTO inventario (personagem_id,item_id,quantidade) VALUES
(1,1,1),(1,5,1),(2,3,2),(2,9,1),(3,2,1),
(3,6,3),(4,4,2),(5,5,1),(6,3,4),(7,7,1),
(8,8,2),(9,10,1),(10,2,1),(11,11,2),(12,12,1),
(13,13,1),(14,14,3),(15,15,1),(16,1,2),(17,4,1);

-- =====================================
-- BATALHAS
-- =====================================
CREATE TABLE batalhas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    personagem_id INTEGER,
    inimigo TEXT,
    resultado TEXT,
    data DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO batalhas (personagem_id,inimigo,resultado) VALUES
(1,'Orc','vitória'),(2,'Dragão','derrota'),
(3,'Goblin','vitória'),(4,'Assassino','vitória'),
(5,'Demônio','derrota'),(6,'Esqueleto','vitória'),
(7,'Gigante','vitória'),(8,'Lobo','vitória'),
(9,'Monge Negro','derrota'),(10,'Goblin','vitória'),
(11,'Orc','vitória'),(12,'Feiticeiro','derrota'),
(13,'Arqueiro','vitória'),(14,'Paladino Negro','vitória'),
(15,'Elemental','derrota'),(16,'Samurai','vitória'),
(17,'Ninja','derrota'),(18,'Caçador','vitória'),
(19,'Templário','vitória'),(20,'Alquimista','derrota');

-- =====================================
-- ECONOMIA
-- =====================================
CREATE TABLE moedas (
    personagem_id INTEGER PRIMARY KEY,
    ouro INTEGER,
    FOREIGN KEY (personagem_id) REFERENCES personagens(id)
);

INSERT INTO moedas (personagem_id, ouro) VALUES
(1,1000),(2,1200),(3,900),(4,800),(5,1500),
(6,2000),(7,700),(8,1100),(9,950),(10,600),
(11,850),(12,950),(13,1200),(14,1100),(15,780),
(16,990),(17,870),(18,920),(19,1300),(20,760);
