# Academia MaxFit - Projeto PHP MVC 

Sistema acadêmico para gestão de academia, desenvolvido em PHP com MySQL, MVC, POO, banco relacional e boas práticas de segurança.

## Recursos
- Dashboard administrativo
- CRUD de alunos
- CRUD de planos
- CRUD de instrutores
- CRUD de matrículas
- CRUD de avaliações físicas
- Relacionamentos com chaves estrangeiras
- Cálculo de IMC no banco
- Validação de dados
- Proteção CSRF
- Rotas centralizadas
- Separação MVC

## Estrutura
```text
app/
  config/
  core/
  controllers/
  models/
  services/
  views/
database/
docs/
public/
```

## Instalação
1. Copie a pasta para o servidor local
2. Importe `database/academia_maxima.sql` no MySQL/phpMyAdmin.
3. Ajuste os dados em `app/config/config.php`.
4. Acesse pelo navegador:
   `http://localhost/projeto-academia-maxima`

## Credenciais do banco
Edite:
```php
const DB_HOST = '127.0.0.1';
const DB_NAME = 'academia_maxima';
const DB_USER = 'root';
const DB_PASS = '';
const BASE_URL = '/projeto-academia-maxima';
```

## Rubrica atendida
- Modelagem entidade-relacionamento
- Mínimo de 3 tabelas
- Chaves primárias
- Chaves estrangeiras
- Estrutura de dados correta
- Projeto funcional
- POO
- Entidades identificadas
- Encapsulamento
- Separação de responsabilidades
- Arquitetura MVC
