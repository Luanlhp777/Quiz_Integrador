# 🎓 Quiz Integrador — ETEC Albert Einstein

![Status](https://img.shields.io/badge/Status-Concluído-success)
![React](https://img.shields.io/badge/React-Frontend-61DAFB?logo=react&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-Backend-339933?logo=nodedotjs&logoColor=white)
![Express](https://img.shields.io/badge/Express-API_REST-000000?logo=express)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white)
![JWT](https://img.shields.io/badge/JWT-Authentication-000000?logo=jsonwebtokens)
![Git](https://img.shields.io/badge/Git-Versionamento-F05032?logo=git&logoColor=white)

Sistema web educacional de perguntas e respostas desenvolvido como projeto integrador do curso Técnico em Desenvolvimento de Sistemas da **ETEC Albert Einstein**.

**Projeto concluído e apresentado em 26 de novembro de 2026.**

## 🌐 Demonstração e repositório oficial

- [Acessar aplicação publicada](https://quizmaster-etec.netlify.app)
- [Repositório oficial do projeto](https://github.com/Isabela-Jorge/Quiz_Integrador)
- [Código-fonte do frontend](https://github.com/Isabela-Jorge/Quiz_Integrador/tree/Front-end)

Este repositório representa minha participação no desenvolvimento do projeto acadêmico, com destaque para minhas contribuições em banco de dados, backend e integração de sistemas.

> O frontend foi publicado no Netlify. A API e o banco de dados dependem do servidor Linux, que pode estar desligado. As capturas abaixo documentam a aplicação em funcionamento.

## 📸 Demonstração da aplicação

Capturas da versão acadêmica em funcionamento, registradas em 20 de dezembro de 2026. As imagens permitem conhecer a aplicação mesmo quando o servidor estiver desligado.

### Autenticação e cadastro

| Login | Cadastro |
| :---: | :---: |
| ![Login](docs/screenshots/01-quizLogin.png) | ![Cadastro](docs/screenshots/02-quizSignUp.png) |

### Recuperação de senha

<img src="docs/screenshots/03-quizRecuperacaoSenha.png" alt="Tela de recuperação de senha" width="480">

### Dashboard e disciplinas

| Dashboard | Disciplinas |
| :---: | :---: |
| ![Dashboard](docs/screenshots/04-quizHome.png) | ![Disciplinas](docs/screenshots/05-quizDisciplina.png) |

### Realização do quiz e resultado

| Questão com cronômetro | Resultado final |
| :---: | :---: |
| ![Tentativa](docs/screenshots/06-quizTentativa.png) | ![Resultado](docs/screenshots/07-quizFinalizado.png) |

### Ranking e perfil

| Ranking geral | Perfil do usuário |
| :---: | :---: |
| ![Ranking](docs/screenshots/08-quizRanking.png) | ![Perfil](docs/screenshots/09-quizPerfil.png) |

## 📌 Sobre o projeto

O Quiz Integrador foi desenvolvido para auxiliar os alunos na revisão dos conteúdos do curso, disponibilizando quizzes organizados por disciplina, com questões aleatórias, controle de tempo, pontuação e acompanhamento dos resultados.

O projeto reuniu equipes de Frontend, Backend, Banco de Dados, Testes e Documentação, proporcionando uma experiência prática de desenvolvimento colaborativo de software.

## 👨‍💻 Minha atuação no projeto

**Luan Araújo — Líder da equipe de Banco de Dados e desenvolvedor Backend**

Durante o desenvolvimento, participei da estruturação do banco de dados, implementação das regras de negócio, desenvolvimento da API REST, integração entre sistemas e validação das funcionalidades.

### Banco de dados

- Liderança e organização das atividades da equipe de banco de dados.
- Modelagem relacional utilizando MySQL.
- Desenvolvimento do Diagrama Entidade-Relacionamento (DER).
- Organização dos scripts de criação e população das tabelas.
- Implementação de chaves primárias, estrangeiras e restrições de integridade.
- Desenvolvimento de stored procedures e triggers.
- Implementação de consultas para sorteio de questões, resultados e ranking.
- Validação da integridade dos registros.
- Documentação da estrutura do banco de dados.

### Backend

- Desenvolvimento de API REST utilizando Node.js e Express.
- Integração entre a API e o banco de dados MySQL.
- Implementação de autenticação com JWT e bcryptjs.
- Desenvolvimento de rotas protegidas.
- Implementação de regras relacionadas às tentativas e respostas dos alunos.
- Validação de alternativas e bloqueio de respostas duplicadas.
- Participação na implementação da recuperação de senha.
- Testes de endpoints e tratamento de erros.

### Infraestrutura e colaboração

- Configuração de ambiente de desenvolvimento utilizando Linux Ubuntu.
- Conexão remota com o servidor de banco de dados.
- Participação na integração entre frontend, backend e banco de dados.
- Versionamento utilizando Git e GitHub.
- Organização de branches e Pull Requests.
- Testes e documentação técnica.

## 📊 Banco de dados em números

| Indicador | Quantidade |
| --- | ---: |
| Módulos do curso | 3 |
| Disciplinas contempladas | 20 |
| Quizzes cadastrados | 20 |
| Questões por quiz | 60 |
| Total de questões | 1.200 |
| Questões fáceis | 400 |
| Questões médias | 400 |
| Questões difíceis | 400 |
| Alternativas cadastradas | 4.800 |
| Alternativas corretas | 1.200 |
| Questões sorteadas por tentativa | 10 |

Os dados foram conferidos por meio de consultas SQL de auditoria, verificando a distribuição das questões, a quantidade de alternativas e a existência de uma alternativa correta por questão.

## 🎯 Funcionalidades entregues

- Cadastro e autenticação de usuários.
- Acesso a rotas protegidas por token.
- Recuperação de senha por e-mail.
- Listagem de disciplinas e quizzes.
- Sorteio de 10 questões por tentativa.
- Limite de 30 segundos por questão.
- Validação das alternativas enviadas.
- Bloqueio de respostas duplicadas.
- Retomada de tentativas com preservação do tempo restante.
- Registro de respostas, acertos e pontuação.
- Exibição de resultados por quiz e ranking geral.
- Perfil do usuário.
- Interface responsiva.

## 🛠️ Tecnologias utilizadas

| Área | Tecnologias |
| --- | --- |
| Frontend | React, Vite, JavaScript, HTML e Tailwind CSS |
| Navegação | React Router |
| Backend | Node.js e Express |
| Banco de dados | MySQL |
| Driver de conexão | mysql2 |
| Autenticação | JWT e bcryptjs |
| Envio de e-mails | Nodemailer |
| Variáveis de ambiente | dotenv |
| Ferramentas de desenvolvimento | VS Code, MySQL Workbench e Thunder Client |
| Controle de versão | Git e GitHub |
| Publicação do frontend | Netlify |
| Infraestrutura | Linux Ubuntu |

## 🏗️ Arquitetura da aplicação

**Frontend — React**

Responsável pela interface, navegação, interação com os usuários e consumo da API.

⬇️ Requisições HTTP / JSON

**Backend — Node.js e Express**

Responsável pela autenticação, validação das requisições, regras de negócio e comunicação com o banco de dados.

⬇️ Consultas SQL / mysql2

**Banco de Dados — MySQL**

Responsável pela persistência, integridade e relacionamento dos dados da aplicação.

## ⚙️ Organização do backend

O backend foi estruturado em camadas para facilitar a organização, manutenção e evolução do código.

| Camada | Responsabilidade |
| --- | --- |
| Routes | Definição dos endpoints da API |
| Controllers | Processamento das requisições e respostas |
| Models | Consultas e persistência dos dados |
| Middlewares | Autenticação e validações |
| Config | Configurações de conexão e serviços |

## 🗄️ Modelagem do banco de dados

| Tabela | Responsabilidade |
| --- | --- |
| `usuario` | Cadastro e autenticação dos usuários |
| `disciplina` | Organização das disciplinas do curso |
| `quiz` | Quizzes associados às disciplinas |
| `questao` | Enunciados, dificuldade, pontuação e tempo limite |
| `alternativa` | Alternativas disponíveis para cada questão |
| `tentativa` | Controle das execuções dos quizzes |
| `tentativa_questao` | Questões sorteadas e ordem de apresentação |
| `resposta_aluno` | Registro das respostas dos alunos |
| `recuperacao_senha` | Controle dos tokens de recuperação de senha |

O ranking é calculado a partir dos dados das tentativas, sem a necessidade de uma tabela exclusiva para armazená-lo.

### Stored procedures

| Procedure | Finalidade |
| --- | --- |
| `sp_iniciar_tentativa` | Inicialização de uma tentativa |
| `sp_registrar_resposta` | Registro e validação de respostas |
| `sp_finalizar_tentativa` | Finalização da tentativa |

### Triggers

| Trigger | Finalidade |
| --- | --- |
| `trg_validar_status_tentativa` | Validação do status da tentativa |
| `trg_validar_alteracao_resposta` | Controle de alterações nas respostas |

## 📂 Estrutura do repositório

A branch principal disponibiliza os seguintes diretórios:

- [`backend/`](./backend) — Código-fonte da API REST.
- [`database/`](./database) — Scripts SQL, modelagem e documentação.
  - `docs/` — Documentação do banco de dados.
  - `model/` — Materiais de modelagem.
  - `sql/` — Scripts de criação, consultas, procedures, triggers, população e testes.
- [`docs/screenshots/`](./docs/screenshots) — Capturas da aplicação em funcionamento.
- `README.md` — Apresentação e documentação geral do projeto.

O código-fonte da interface está disponível na branch [Front-end do repositório oficial](https://github.com/Isabela-Jorge/Quiz_Integrador/tree/Front-end).

## 🧪 Testes e validações

Durante o desenvolvimento, foram realizados testes manuais no banco de dados, na API e na aplicação integrada.

| Cenário | Comportamento esperado |
| --- | --- |
| Cadastro e login | Autenticação do usuário |
| Requisição sem token | Bloqueio de acesso protegido |
| Sorteio de questões | Seleção de 10 questões |
| Alternativa inválida | Rejeição da resposta |
| Resposta duplicada | Bloqueio do registro |
| Expiração do tempo | Respeito ao limite estabelecido |
| Retomada de tentativa | Preservação do tempo restante |
| Finalização do quiz | Registro da pontuação |
| Recuperação de senha | Redefinição de credenciais |
| Consulta ao ranking | Exibição dos resultados |

Também foram desenvolvidas consultas SQL de auditoria para verificar a consistência dos dados cadastrados.

## 🔐 Segurança

- Armazenamento de senhas utilizando hash.
- Autenticação baseada em JWT.
- Proteção de rotas da API.
- Validação das informações recebidas.
- Tokens de recuperação de senha com validade e uso único.
- Invalidação de sessões anteriores após redefinição de senha.
- Limitação de requisições em endpoints.
- Configuração de credenciais por variáveis de ambiente.
- Backups do banco de dados no servidor.

> Arquivos `.env`, senhas, tokens e demais credenciais não devem ser publicados no repositório.

## 🌿 Desenvolvimento colaborativo

O desenvolvimento foi organizado por áreas de responsabilidade:

| Equipe | Responsabilidade |
| --- | --- |
| Frontend | Interface e integração com a API |
| Backend | API REST e regras de negócio |
| Banco de Dados | Modelagem, scripts SQL e integridade |
| Testes | Validação das funcionalidades |
| Documentação | Registros técnicos e materiais de apoio |

As contribuições foram organizadas utilizando branches, commits e Pull Requests, permitindo a revisão e integração das funcionalidades.

O histórico completo do desenvolvimento coletivo está disponível no [repositório oficial do Quiz Integrador](https://github.com/Isabela-Jorge/Quiz_Integrador).

## 📚 Conhecimentos aplicados

- Desenvolvimento Full Stack.
- Modelagem de bancos de dados relacionais.
- Linguagem SQL.
- Desenvolvimento de APIs REST.
- Autenticação e autorização.
- Integridade e persistência de dados.
- Regras de negócio.
- Testes de software.
- Infraestrutura Linux.
- Versionamento de código.
- Documentação técnica.
- Liderança e trabalho em equipe.

## 🏁 Status do projeto

**Concluído e apresentado em 26 de novembro de 2026.**

O projeto foi entregue como parte das atividades acadêmicas do curso Técnico em Desenvolvimento de Sistemas da ETEC Albert Einstein.

## 👤 Autor deste portfólio

**Luan Araújo**

Tecnólogo em Análise e Desenvolvimento de Sistemas | Desenvolvedor Backend | Banco de Dados

[GitHub](https://github.com/Luanlhp777) · [LinkedIn](https://www.linkedin.com/in/luan-pereira-24a8ba86/)

---

Projeto acadêmico desenvolvido coletivamente pelos alunos do curso Técnico em Desenvolvimento de Sistemas da **ETEC Albert Einstein**.

Este repositório preserva os créditos da equipe e apresenta minha experiência e contribuição técnica durante o desenvolvimento do Quiz Integrador.