# database

MySQL 8.0 do Map My Path, com DDL e dados iniciais.

## Estrutura

```
database/
├── Dockerfile               # mysql:8.0 + scripts de init embutidos
├── docker-compose.yml       # container db_mmp, volume mysql_data, rede mmp-net
├── .env.example             # credenciais/porta (opcional, ha defaults)
└── docker/mysql/init/       # executados em ordem na 1a subida
    ├── 001_schema.sql           # tabelas principais
    ├── 002_seed.sql             # roles, metricas base, usuario admin
    ├── 003_learning_routes.sql  # tabela de trilhas geradas
    ├── 004_questions.sql        # 29 perguntas da anamnese + opcoes
    ├── 005_seed_disciplines.sql # catalogo de disciplinas (vindo da IA)
    ├── 006_seed_literature.sql  # catalogo de literatura (vindo da IA)
    └── 007_seed_videos.sql      # catalogo de videos (vindo da IA)
```

A IA (branch `ia_mmp`) le estas mesmas tabelas; os catalogos 005-007 sao
copia de `ia_mmp/data/insert_*.sql`.

## Subir

```bash
cd database
cp .env.example .env   # opcional
docker compose up -d --build
docker compose ps      # aguardar "healthy"
```

Os scripts de `docker/mysql/init` so rodam quando o volume esta vazio.
Para recriar o banco do zero:

```bash
docker compose down -v
docker compose up -d --build
```

## Conectar a aplicacao

No `.env` da raiz do projeto:

| Variavel  | App no Docker (raiz)   | App rodando local |
|-----------|------------------------|-------------------|
| DB_HOST   | `host.docker.internal` | `127.0.0.1`       |
| DB_PORT   | `3306`                 | `3306`            |
| DB_NAME   | `db_mmp`               | `db_mmp`          |
| DB_USER   | `app_mmp`              | `app_mmp`         |
| DB_PASS   | `app_mmp`              | `app_mmp`         |

Containers na rede `mmp-net` tambem alcancam o banco por `db_mmp:3306`.

## Tabelas

| Tabela                     | Uso |
|----------------------------|-----|
| roles, users               | login, perfis (admin/user), sessao unica, troca de senha |
| metrics, user_metrics      | metricas configuraveis e score calculado por usuario |
| questions, question_options| perguntas do formulario e alternativas |
| question_metrics_affects   | peso de cada pergunta/opcao em cada metrica (configurado no Dashboard) |
| form_submissions, question_answers | envios do formulario e respostas |
| learning_routes            | trilha gerada pela API para cada envio |
| videos, literature, disciplines | catalogos de conteudo usados pela IA para montar a trilha |

## Scripts relacionados

- `php bin/db-reset.php` (raiz): apaga todas as tabelas e reaplica todos os `.sql` desta pasta.
- `php bin/import-google-form-anamnese.php` (raiz): reimporta as perguntas da anamnese e regrava `public/js/forms/questions.js`.
