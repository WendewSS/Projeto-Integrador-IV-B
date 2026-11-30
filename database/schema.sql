CREATE DATABASE IF NOT EXISTS vacinacao_alagoas
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE vacinacao_alagoas;

DROP TABLE IF EXISTS vaccination_points;
DROP TABLE IF EXISTS cities;

CREATE TABLE cities (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  state VARCHAR(2) NOT NULL DEFAULT 'AL',
  region VARCHAR(100) NOT NULL,
  lat DECIMAL(10,7) NULL,
  lng DECIMAL(10,7) NULL
) ENGINE=InnoDB;

CREATE TABLE vaccination_points (
  id INT AUTO_INCREMENT PRIMARY KEY,
  city_id INT NOT NULL,
  name VARCHAR(150) NOT NULL,
  address VARCHAR(255) NOT NULL,
  opening_hours VARCHAR(100) NOT NULL,
  vaccines JSON NOT NULL,
  lat DECIMAL(10,7) NULL,
  lng DECIMAL(10,7) NULL,
  CONSTRAINT fk_city
    FOREIGN KEY (city_id) REFERENCES cities(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO cities (id, name, state, region, lat, lng) VALUES
(1, 'Maceió', 'AL', 'Região Metropolitana de Maceió', -9.6658000, -35.7350000),
(2, 'Arapiraca', 'AL', 'Agreste Alagoano', -9.7525000, -36.6611000),
(3, 'Palmeira dos Índios', 'AL', 'Agreste Alagoano', -9.4083000, -36.6286000),
(4, 'Rio Largo', 'AL', 'Região Metropolitana de Maceió', -9.4783000, -35.8556000),
(5, 'Penedo', 'AL', 'Baixo São Francisco', -10.2903000, -36.5864000);

INSERT INTO vaccination_points (city_id, name, address, opening_hours, vaccines, lat, lng) VALUES
-- Maceió (ID 1) - VIII Distrito Sanitário
(1, 'US Maria Conceição Paranhos', 'VIII Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.6140117, -35.6900978),

-- Maceió (ID 1) - VII Distrito Sanitário
(1, 'UBS Tereza Barbosa', 'VII Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.5395180, -35.7864009),
(1, 'URS Ib Gatto Falcão (Tabuleiro)', 'VII Distrito Sanitário (Tabuleiro) - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Hepatite B", "Febre Amarela", "Tétano", "COVID-19"]', -9.5927991, -35.7676664),
(1, 'Unidade Docente Assistencial (UDA) Professor Gilberto de Macedo (Campus da UFAL)', 'VII Distrito Sanitário (Campus da UFAL) - Maceió, AL', 'Segunda a sexta-feira, das 8h às 15h30', '["Influenza", "COVID-19", "Tríplice Viral"]', -9.5475982, -35.7613412),
(1, 'Clínica da Família Village Campestre II', 'VII Distrito Sanitário (Village Campestre II) - Maceió, AL', 'Segunda a sexta-feira, das 8h às 17h', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.5332409, -35.7496666),

-- Maceió (ID 1) - VI Distrito Sanitário
(1, 'UBS Aliomar Lins', 'VI Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.5633420, -35.7243015),
(1, 'US Arthur Ramos', 'VI Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 16h30', '["Influenza", "COVID-19", "Tétano"]', -9.6204035, -35.7369287),
(1, 'US Caetés', 'VI Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 16h', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.5733558, -35.7027832),
(1, 'Fundo de Amparo ao Morador (FAM)', 'VI Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 16h', '["Influenza", "COVID-19"]', -9.5607682, -35.7443621),
(1, 'Shopping Pátio', 'VI Distrito Sanitário - Maceió, AL', 'Segunda a sábado, das 13h às 21h; domingo, das 12h às 20h', '["Influenza", "COVID-19"]', -9.5592025, -35.7460215),

-- Maceió (ID 1) - V Distrito Sanitário
(1, 'UBS José Tenório', 'V Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.6030546, -35.7178632),
(1, 'US João Paulo II', 'V Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 16h30', '["Influenza", "COVID-19", "Tríplice Viral"]', -9.6430205, -35.7180363),

-- Maceió (ID 1) - IV Distrito Sanitário
(1, 'US Antônio de Pádua', 'IV Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.6070843, -35.7544451),
(1, 'USF João Sampaio', 'IV Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.6045943, -35.7597064),
(1, 'US José Guedes de Farias', 'IV Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Hepatite B", "Febre Amarela", "Tétano", "COVID-19"]', -9.5912834, -35.7719997),
(1, 'USF Geraldo Melo', 'IV Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 17h', '["Influenza", "COVID-19", "Tríplice Viral"]', NULL, NULL),
(1, 'Espaço Flexal', 'IV Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 14h', '["Influenza", "COVID-19"]', -9.6241795, -35.7522584),

-- Maceió (ID 1) - III Distrito Sanitário
(1, 'URS Pitanguinha', 'III Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 18h30', '["Hepatite B", "Febre Amarela", "Tétano", "COVID-19"]', -9.6382559, -35.7323835),
(1, 'US Maria Tereza Holanda', 'III Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 16h', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.6038866, -35.7314085),

-- Maceió (ID 1) - II Distrito Sanitário
(1, 'CAT Mercado (Levada)', 'II Distrito Sanitário (Levada) - Maceió, AL', 'Segunda a sexta-feira, das 8h às 16h', '["Influenza", "COVID-19", "Tétano"]', NULL, NULL),
(1, 'USF Durval Cortez', 'II Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.6725998, -35.7505925),
(1, 'URS Roland Simon', 'II Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Hepatite B", "Febre Amarela", "Tétano", "COVID-19"]', -9.6567270, -35.7535976),

-- Maceió (ID 1) - I Distrito Sanitário
(1, 'Maceió Shopping', 'I Distrito Sanitário - Maceió, AL', 'Segunda a sábado, das 13h às 21h; domingo, das 12h às 20h', '["Influenza", "COVID-19"]', -9.6486454, -35.7155842),
(1, 'II Centro de Saúde', 'I Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 17h', '["Hepatite B", "Febre Amarela", "Tétano", "COVID-19"]', -9.6659378, -35.7226518),
(1, 'UBS Osvaldo Brandão Vilela', 'I Distrito Sanitário - Maceió, AL', 'Segunda a sexta-feira, das 8h às 20h30', '["Pólio", "Sarampo", "Influenza", "COVID-19"]', -9.6620777, -35.7166711),

-- Arapiraca (ID 2) - Unidades CNES / SUS
(2, 'I Centro de Saúde', 'Rua Muniz Falcão, 27 - São Luiz, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7682341, -36.6527701),
(2, 'II Centro de Saúde', 'Rua Expedicionários Brasileiros, s/n - Baixa Grande, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Febre Amarela", "COVID-19"]', -9.7354411, -36.6743860),
(2, 'III Centro de Saúde', 'Rua José Jailson Alves, s/n - Santa Edwiges, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10"]', -9.7360233, -36.6596608),
(2, 'IV Centro de Saúde', 'Rua Nossa Senhora da Salete, 1003 - Itapoã, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.7500046, -36.6446761),
(2, 'PACS Riacho Seco', 'Rua Antônio Feliciano, 1079 - Canafístula, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7519889, -36.6609971),
(2, 'Posto de Saúde Corredor', 'Povoado Corredor, s/n - Povoado Corredor, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.7519826, -36.6609921),
(2, 'Posto de Saúde Fernandes Pau Ferro', 'Povoado Fernandes, s/n - Povoado Fernandes, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7516283, -36.6610650),
(2, 'Posto de Saúde Laranjal', 'Sítio Laranjal, s/n - Laranjal, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.8522868, -36.5757072),
(2, 'UBS João Paulo II', 'Rua Engenheiro Camilo Collier, 3 - João Paulo II, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "Tríplice Viral"]', -9.7514982, -36.6567750),
(2, 'UBS Senador Arnon de Melo', 'Rua Claudeci Gregório da Silva, 25 - Senador Arnon de Melo, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.7518572, -36.6609893),
(2, 'Unidade Básica de Cacimbas Dr. Juda Fernandes Lima', 'Rua Vereador Benício Alves de Oliveira, 395 - Cacimbas, Arapiraca - AL | Tel: (82) 3522-2043', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.7558323, -36.6572741),
(2, 'US Jardim das Paineiras', 'Rua Arapiraca, 419 - Senador Nilo Coelho, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', NULL, NULL),
(2, 'USF Baixa da Onça Serapião Durval', 'Povoado Baixa da Onça, s/n - Povoado Baixa da Onça, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.7497790, -36.6645515),
(2, 'USF Baixão', 'Rua Santos Dumont, 416 - Baixão, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "Tríplice Viral"]', NULL, NULL),
(2, 'USF Bananeiras', 'Vila Bananeiras, s/n - Vila Bananeiras, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.7356897, -36.6586400),
(2, 'USF Batingas', 'Vila Batingas, s/n - Vila Batingas, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7595300, -36.6604000),
(2, 'USF Boa Vista', 'Rua Leôncio Salu, s/n - Boa Vista, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.7772300, -36.6390794),
(2, 'USF Bom Sucesso', 'Rua Alvorada, 22 - Bom Sucesso, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Febre Amarela", "COVID-19"]', -9.7559070, -36.6572965),
(2, 'USF Brisa do Lago Fernando Lourenço', 'Rua Projetada, s/n - Olho d''Água dos Cazuzinhas, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7520000, -36.6610000),
(2, 'USF Canaã', 'Povoado Canaã, s/n - Povoado Canaã, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.7566349, -36.6674494),
(2, 'USF Canafístula', 'Rua José Fernandes Lopes, s/n - Canafístula, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.7592660, -36.6336827),
(2, 'USF Cangandu', 'Vila Cangandu, s/n - Cangandu, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7613100, -36.6545700),
(2, 'USF Capim', 'Povoado Capim, s/n - Capim, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.7559070, -36.6572965),
(2, 'USF Carrasco', 'Sítio Carrasco, 10 - Carrasco, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7559070, -36.6572965),
(2, 'USF Cavaco Dr. José Fernandes', 'Rua José Monteiro da Silva, s/n - Cavaco, Arapiraca - AL | Tel: (82) 3530-7374', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10"]', -9.7399400, -36.6768500),
(2, 'USF Cohab Nova', 'Rua Pão de Açúcar, 90 - Planalto, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.7243200, -36.6620100),
(2, 'USF Dr. Daniel Houly', 'Rua Santa Rita, s/n - Brasília, Arapiraca - AL | Tel: (82) 3521-7134', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.7516000, -36.6485200),
(2, 'USF Manoel Teles', 'Rua Antônio Cavalcante Gama, 140 - Manoel Teles, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.7566349, -36.6674494),
(2, 'USF Pau D''Arco', 'Povoado Pau D''Arco, s/n - Pau D''Arco, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.7559070, -36.6572965),
(2, 'USF Peleve Velho Bomjardim', 'Sítio Peleve Velho, s/n - Sítio Peleve Velho, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7559070, -36.6572965),
(2, 'USF Poção Arapiraca', 'Sítio Poção, s/n - Sítio Poção, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.7520000, -36.6610000),
(2, 'USF Primavera', 'Rua Pedro Álvares Cabral, s/n - Primavera, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7595300, -36.6604000),
(2, 'USF Teotônio Vilela', 'Praça Antônio Caetano, 26 - Teotônio Vilela, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.7436100, -36.6589800),
(2, 'USF Vila Aparecida', 'Povoado Vila Aparecida, s/n - Vila Aparecida, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.7399900, -36.6689000),
(2, 'USF Vila São Francisco', 'Povoado Vila São Francisco, s/n - Vila São Francisco, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.7498900, -36.6645300),
(2, 'USF Vila São José', 'Povoado Lagoa do Rancho, s/n - Vila São José, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.7250392, -36.6648346),
(2, 'USF Zélia Barbosa Rocha Dr. Edler Lins', 'Rua José de Oliveira Lima, s/n - Cavaco, Arapiraca - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.7285400, -36.6789600),

-- Palmeira dos Índios (ID 3) - Unidades CNES / SUS
(3, 'Posto da Criança', 'Rua João Valério, 22 - Centro, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10"]', -9.4106762, -36.6274103),
(3, 'USF Algodãozinho', 'Povoado Algodãozinho, 140 - Zona Rural, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4282973, -36.7027259),
(3, 'USF Boa Sorte', 'Fazenda Boa Sorte, s/n - Zona Rural, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.3386471, -36.6789293),
(3, 'USF Bonifácio', 'Povoado Bonifácio, s/n - Zona Rural, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4321704, -36.5407848),
(3, 'USF Canafístula', 'Rua Aurélio B. de Holanda, Povoado Canafístula, 20 - Zona Rural, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.3989003, -36.7157722),
(3, 'USF Caraíbas Torta', 'Povoado Caraíba Torta, s/n - Zona Rural, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4742596, -36.6940784),
(3, 'USF Centro', 'Rua Otávio Cavalcante, 56 - Centro, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.4062817, -36.6272378),
(3, 'USF Coruripe da Cal', 'Povoado Coruripe da Cal, 120 - Zona Rural, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.4811261, -36.5749454),
(3, 'USF Denilma Bulhões', 'Rua Sebastião Ferreira, 370 - Palmeira de Fora, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "COVID-19"]', -9.4091141, -36.6508842),
(3, 'USF Eucalipto', 'Rua Tenente Júlio Amorim, 325 - Vila Maria, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.4213343, -36.6372156),
(3, 'USF Oásis I', 'Praça do Rosário, 30 - Centro, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.4044578, -36.6306067),
(3, 'USF Oásis II', 'Rua Otávio Cavalcante, 14 - Centro, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "VSR (Nirsevimabe)", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.4059062, -36.6277742),
(3, 'USF Salgada', 'Rua Bráulio Montenegro, 2058 - Vila Maria, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4237804, -36.6445971),
(3, 'USF Santo Antônio', 'Povoado Santo Antônio, 47 - Zona Rural, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.4653010, -36.6520214),
(3, 'USF São Cristóvão I', 'Rua Manoel Rodrigues de Queiroz, s/n - São Cristóvão, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.4152832, -36.6318941),
(3, 'USF São Cristóvão II', 'Avenida Vieira de Brito, 975 - São Cristóvão, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4187272, -36.6355205),
(3, 'USF São Francisco', 'Rua Vereador Zeca Paulo, s/n - São Francisco, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.4224286, -36.6194272),
(3, 'USF Serra da Boa Vista', 'Serra da Boa Vista, s/n - Zona Rural, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.3827748, -36.6225600),
(3, 'USF Serra da Mandioca', 'Povoado Serra da Mandioca, s/n - Zona Rural, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4058204, -36.5359354),
(3, 'USF Vila João XXIII', 'Avenida Alagoas, 2466 - Jardim Brasil, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.4127297, -36.6423869),
(3, 'USF Vila Maria', 'Rua Getúlio Vargas, 1177 - Vila Maria, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "VSR (Nirsevimabe)", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.4208193, -36.6425371),
(3, 'USF Vila Nova', 'Rua Maria Tenório Cavalcante, s/n - Vila Nova, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.3986213, -36.6212940),
(3, 'USF Xucurus', 'Rua Avelino Balbino, 52 - Xucurus, Palmeira dos Índios - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4137704, -36.6201138),

-- Rio Largo (ID 4) - Unidades CNES / SUS
(4, 'Unidade de Saúde Gerônimo Barros', 'Rua Santa Helena, s/n - Zona Rural, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4803800, -35.8489300),
(4, 'USF Antônio Oliveira Couto', 'Conjunto Tavares Granja, s/n - Mata do Rolo, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.4780000, -35.8530000),
(4, 'USF Audeir de A. Peixoto', 'Vila Marília, 84 - Mata do Rolo, Rio Largo - AL | Tel: (82) 3261-1701', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10"]', -9.4819522, -35.8427238),
(4, 'USF Benedito Lopes', 'Lot. Parque Santa Tereza, s/n - Tabuleiro do Pinto, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.5290411, -35.7993579),
(4, 'USF Diógenes Jucá Bernardes', 'Rua Giomar Mendonça Lins, s/n - Lourenço de Albuquerque, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4801176, -35.8584738),
(4, 'USF Dr. Ezequias Alves', 'Conjunto Amélia Rosa, s/n - Tabuleiro do Pinto, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.5018100, -35.8151300),
(4, 'USF Dr. Gastão Oiticica', 'Usina Santa Clotilde, s/n - Zona Rural, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.4525874, -35.8490324),
(4, 'USF Eduardo Campos II', 'Av. Pastor Pedro Josué Lins, s/n - Forene, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.5353603, -35.8105803),
(4, 'USF Enfermeiro Pedro Jacinto Área 09', 'Rua 15 de Agosto, 418 - Centro, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.4859433, -35.8575726),
(4, 'USF Helena Ciríaco', 'Loteamento Vila Minha Aldeia, s/n - Vila Minha Aldeia, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4780000, -35.8530000),
(4, 'USF Hudson Ferreira da Silva', 'Rua São Miguel, 66 - Centro, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "Tríplice Viral"]', -9.4780000, -35.8530000),
(4, 'USF João Mendonça Área 08', 'Rua Coronel Manoel Tomás Silva, 213 - Centro, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.4869840, -35.8524013),
(4, 'USF Jorge Nunes do Espírito Santo', 'Vila Raul, 142 - Mata do Rolo, Rio Largo - AL | Tel: (85) 3261-1729', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4780000, -35.8530000),
(4, 'USF José Aragão dos Anjos', 'Conj. Res. Cruzeiro do Sul, 02 - Prefeito Antônio Lins de Souza, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.5363688, -35.8097434),
(4, 'USF Margarida Leão', 'Rua do Hospital, s/n - Usina Utinga Leão, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4780000, -35.8530000),
(4, 'USF Olavo Calheiros', 'Conjunto Mutirão, Travessa Qd 03, s/n - Mutirão, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.4861576, -35.8524223),
(4, 'USF Pedro Jacinto', 'Rua Bar Nosso, s/n - Tabuleiro do Pinto, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -9.4980776, -35.8172536),
(4, 'USF Prof. João Ferreira da Rocha', 'Travessa 16 de Setembro, s/n - Gustavo Paiva, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -9.4935930, -35.8448911),
(4, 'USF Prof. José Carlos da Silva', 'Loteamento Palmares, s/n - Tabuleiro do Pinto, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "VSR (Nirsevimabe)", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -9.5255756, -35.7977057),
(4, 'USF Severina Alexandre de Lima Área 11', 'Lot. Santa Maria, s/n - Cucau I, Rio Largo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -9.4814694, -35.8501482),

-- Penedo (ID 5) - Unidades CNES / SUS
(5, 'ESF Gabriel 05', 'Rua J. Ramalho, s/n - Santa Luzia, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -10.2961103, -36.5804602),
(5, 'ESF Raimundinho 09', 'Avenida Francisco Guerra, s/n - Centro, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -10.2874400, -36.5823800),
(5, 'Posto de Saúde Adelmo Ferreira da Silva', 'Povoado Ponta Mofina, s/n - Ponta Mofina, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -10.3815973, -36.5528655),
(5, 'Unidade da Saúde da Família Dr. Alcides dos Santos Andrade', 'Rodovia AL-110, Km 3, s/n - Campo Redondo, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -10.2603185, -36.5585947),
(5, 'Unidade de Saúde da Família Dr. Jairo Leite da Silva', 'Avenida Francisco Guerra, s/n - Centro, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Pentavalente", "Pneumocócica 10", "Tríplice Viral"]', -10.2735100, -36.5536100),
(5, 'USF Antônia Leite da Silva', 'Avenida Itaporanga, s/n - Dom Constantino, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -10.2861857, -36.5457630),
(5, 'USF Bairro Vitória', 'Loteamento Vitória, s/n - Senhor do Bonfim, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Febre Amarela", "COVID-19"]', -10.2875376, -36.5619636),
(5, 'USF Capela', 'Povoado Capela, s/n - Povoado Capela, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -10.2961103, -36.5804602),
(5, 'USF Centro', 'Praça Clementino do Monte, s/n - Santa Luzia, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10"]', -10.2834713, -36.5732288),
(5, 'USF Cooperativa I', 'Povoado Cooperativa I, s/n - Cooperativa I, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -10.2700281, -36.5405059),
(5, 'USF de Palmeira Alta', 'Povoado Palmeira Alta, s/n - Palmeira Alta, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -10.1211977, -36.3800025),
(5, 'USF de Santa Margarida', 'Povoado Santa Margarida, s/n - Povoado Santa Margarida, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -10.2900000, -36.5860000),
(5, 'USF Dr. Luiz Machado Lobo', 'Rua Itaporanga, s/n - Dom Constantino, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -10.2853811, -36.5552902),
(5, 'USF Gabriel 04', 'Rua João Ramalho, s/n - Santa Luzia, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -10.2733862, -36.5600324),
(5, 'USF José Edileno da Silva', 'Rua Projetada, s/n - Raimundo Marinho, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Pentavalente", "Pneumocócica 10", "Tríplice Viral", "COVID-19"]', -10.2900000, -36.5860000),
(5, 'USF Raimundinho', 'Avenida Francisco Guerra, s/n - Centro, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "VSR (Nirsevimabe)", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -10.2918398, -36.5808034),
(5, 'USF Rosete Andrade', 'Conjunto Rosete Andrade, Q4, s/n - Dom Constantino, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -10.2735100, -36.5536100),
(5, 'USF Taboleiro dos Negros', 'Povoado Taboleiro dos Negros, s/n - Taboleiro dos Negros, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "Febre Amarela", "COVID-19"]', -10.2961103, -36.5804602),
(5, 'USF Vereador Argemiro Sátiro da Rocha', 'Rua Santo Antônio, s/n - Santo Antônio, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["Hepatite B", "Pentavalente", "Pneumocócica 10", "HPV", "Tríplice Viral", "COVID-19"]', -10.2735100, -36.5536100),
(5, 'USF Vila Matias', 'Rua Floriano Rosa, s/n - Vila Matias, Penedo - AL', 'Segunda a sexta-feira, das 7h30 às 16h30', '["BCG", "Hepatite B", "Haemophilus influenzae b", "Pentavalente", "Pneumocócica 10", "COVID-19"]', -10.2817225, -36.5548825);