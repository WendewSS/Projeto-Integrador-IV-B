# VacinaAL — Pontos de Vacinação em Alagoas

Projeto Integrador IV B — Centro Universitário CESMAC (Maceió – AL).  
Aplicação web para consulta de municípios alagoanos, unidades de vacinação, horários de atendimento, vacinas disponíveis e localização geográfica interativa no mapa.

## Tecnologias Utilizadas

- **Back-end:** PHP 8+, PDO, API REST JSON
- **Banco de Dados:** MySQL (`vacinacao_alagoas`), `utf8mb4_unicode_ci`
- **Front-end:** HTML5, CSS3, Bootstrap 5, Leaflet.js (OpenStreetMap), JavaScript (ES6+)

## Estrutura do Projeto

```text
projeto_integrador_vacinacao/
├── api/
│   ├── config/
│   │   └── Database.php
│   ├── controllers/
│   │   └── VaccinationController.php
│   ├── repositories/
│   │   └── VaccinationRepository.php
│   ├── .htaccess
│   └── index.php
├── database/
│   └── schema.sql
├── public/
│   ├── css/
│   │   └── style.css
│   ├── js/
│   │   └── app.js
│   └── index.html
├── .gitignore
└── README.md