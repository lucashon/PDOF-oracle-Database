<div align="center">

# ♿ PDOF — Plataforma de Dados e Ocorrências de Acessibilidade Urbana

**Projeto de banco de dados em Oracle para registrar, mapear e acompanhar barreiras de acessibilidade nas cidades.**

![Oracle](https://img.shields.io/badge/Oracle%20Database-21c-F80000?style=for-the-badge&logo=oracle&logoColor=white)
![SQL](https://img.shields.io/badge/SQL%20%2F%20PL%2FSQL-336791?style=for-the-badge&logo=databricks&logoColor=white)
![Data Modeler](https://img.shields.io/badge/SQL%20Developer%20Data%20Modeler-24.3-C74634?style=for-the-badge&logo=oracle&logoColor=white)
![Status](https://img.shields.io/badge/Entrega-Fase%204-2ea44f?style=for-the-badge)
![IFAL](https://img.shields.io/badge/IFAL-Sistemas%20de%20Informação-006633?style=for-the-badge)

[Sobre](#-sobre-o-projeto) •
[Modelo de dados](#-modelo-de-dados) •
[Segurança](#-segurança-e-controle-de-acesso) •
[Armazenamento](#-volumetria-e-armazenamento) •
[Recuperação de desastres](#-plano-de-recuperação-de-desastres) •
[Como executar](#-como-executar) •
[Autores](#-autores)

</div>

---

## 📌 Sobre o projeto

Calçadas esburacadas, falta de rampas, postes no meio do caminho, semáforos sem aviso sonoro... Pessoas com deficiência ou mobilidade reduzida enfrentam esses obstáculos todos os dias. Os canais de ouvidoria tradicionais recebem essas reclamações como **textos soltos**, sem localização exata, sem fotos e sem padronização, o que impede o poder público de gerar indicadores e priorizar obras.

O **PDOF** é um sistema web colaborativo (*crowdsourcing*) que liga a população à administração municipal:

- 🧑‍🦽 **O cidadão** registra a barreira com título, descrição, categoria, coordenadas GPS e fotos.
- 🗺️ **Qualquer pessoa** consulta o mapa público e a linha do tempo de cada ocorrência.
- 🏛️ **O gestor municipal** analisa, muda o status, encaminha ao órgão responsável e registra as providências.
- 🛠️ **O administrador** mantém usuários, lotações, órgãos e domínios.

Este repositório contém o **projeto completo do banco de dados**: modelagem conceitual, lógica e física, volumetria, tablespaces, índices, segurança com contas Oracle individuais e um plano de recuperação de desastres com roteiros testados.

> **Base legal:** as categorias de barreira seguem a **Lei Brasileira de Inclusão (Lei nº 13.146/2015)** e a norma **ABNT NBR 9050**. Dados pessoais e sensíveis são tratados conforme a **LGPD**.

---

## ✨ Destaques técnicos

| | Recurso | Como foi feito |
|---|---|---|
| 🔢 | **Protocolo único** | `PDOF-AAAA-NNNNNNNNNNNN`, gerado por gatilho a partir de uma sequência de 12 dígitos que nunca cicla |
| 📜 | **Histórico imutável** | `tg_ocorrencia_aiu` grava cada mudança de status; `tg_historico_bud` bloqueia `UPDATE` e `DELETE` |
| 📍 | **Georreferenciamento** | Coordenadas WGS84 com `CHECK` de abrangência nacional e índice para consulta por proximidade |
| 🔐 | **Uma conta Oracle por pessoa** | A senha não fica em tabela; a função `USER` identifica quem está conectado |
| 🧱 | **Privilégio mínimo** | `UPDATE` por coluna, nenhuma role com `DELETE`, nada concedido diretamente às contas |
| 🛡️ | **LGPD** | A autodeclaração de deficiência só aparece em `vw_meu_cadastro`; o gestor não lê `tb_usuario` |
| 🚫 | **Nada se apaga** | Nenhuma FK com `ON DELETE CASCADE`; registros são encerrados por status, não excluídos |
| ✅ | **Autovalidação** | Ao final da instalação, um bloco PL/SQL confere toda a estrutura no dicionário de dados |
| 💾 | **Recuperação de desastres** | ARCHIVELOG, multiplexação, backup quente e frio e Flashback (Query, Table, Drop e Database) |

---

## 🗂️ Modelo de dados

O modelo foi construído no **Oracle SQL Developer Data Modeler** e está normalizado até a **3ª Forma Normal**. Todos os objetos pertencem ao schema `SCH_PDOF_001`.

<div align="center">

| 13 tabelas | 5 visões | 13 sequências | 49 índices | 10 gatilhos | 5 roles |
|:---:|:---:|:---:|:---:|:---:|:---:|

</div>

### Diagrama relacional

![Modelo relacional do PDOF](DIAGRAMA04.png)

<details>
<summary><b>🔎 Ver diagrama simplificado (Mermaid)</b></summary>

```mermaid
erDiagram
    tb_perfil ||--o{ tb_usuario : "define"
    tb_usuario ||--o{ tb_gestor_orgao : "lotado em"
    tb_orgao ||--o{ tb_gestor_orgao : "lota"
    tb_usuario ||--o{ tb_ocorrencia : "registra"
    tb_categoria_barreira ||--o{ tb_ocorrencia : "classifica"
    tb_localizacao ||--o{ tb_ocorrencia : "situa"
    tb_status_ocorrencia ||--o{ tb_ocorrencia : "status atual"
    tb_ocorrencia ||--o{ tb_historico_status : "tem"
    tb_status_ocorrencia ||--o{ tb_historico_status : "anterior / novo"
    tb_usuario ||--o{ tb_historico_status : "altera"
    tb_ocorrencia ||--o{ tb_encaminhamento : "é encaminhada"
    tb_orgao ||--o{ tb_encaminhamento : "recebe"
    tb_usuario ||--o{ tb_encaminhamento : "encaminha"
    tb_encaminhamento ||--o{ tb_providencia : "gera"
    tb_usuario ||--o{ tb_providencia : "registra"
    tb_ocorrencia ||--o{ tb_evidencia : "comprovada por"
    tb_providencia |o--o{ tb_evidencia : "foto da execução"
    tb_usuario ||--o{ tb_evidencia : "envia"
    tb_ocorrencia ||--o{ tb_apoio_ocorrencia : "recebe apoio"
    tb_usuario ||--o{ tb_apoio_ocorrencia : "apoia"
```

</details>

### Tabelas

| Tabela | Finalidade |
|---|---|
| `tb_perfil` | Papel na aplicação: `CIDADAO`, `GESTOR` ou `ADMIN` |
| `tb_categoria_barreira` | Categorias legais da LBI: urbanística, arquitetônica, transportes, comunicação, atitudinal e tecnológica |
| `tb_status_ocorrencia` | Ciclo de vida: `REGISTRADA` → `EM_ANALISE` → `ENCAMINHADA` → `EM_ATENDIMENTO` → `RESOLVIDA` / `REJEITADA` |
| `tb_orgao` | Secretarias e órgãos (municipais, estaduais ou federais) |
| `tb_usuario` | Cidadãos, gestores e administradores, com a conta Oracle e a autodeclaração de deficiência |
| `tb_gestor_orgao` | Lotação do gestor em um ou mais órgãos, com histórico (N:N) |
| `tb_localizacao` | Endereço e coordenadas WGS84 |
| `tb_ocorrencia` | A barreira registrada, com protocolo, severidade (1 a 5) e opção de anonimato |
| `tb_historico_status` | Trilha de auditoria imutável das mudanças de status |
| `tb_encaminhamento` | Envio da ocorrência a um órgão, com motivo, prazo e parecer |
| `tb_providencia` | Ação executada pelo órgão, com situação, resultado e custo |
| `tb_evidencia` | Metadados das fotos (caminho, MIME, tamanho e hash SHA-256) |
| `tb_apoio_ocorrencia` | "Eu também enfrento este problema": apoio de cidadãos (N:N) |

### Visões

| Visão | Quem usa | Conteúdo |
|---|---|---|
| `vw_ocorrencia_completa` | Público | Ocorrência com categoria, status e localização |
| `vw_ocorrencias_pendentes` | Público / gestor | Fila de atendimento (ocorrências não finalizadas) |
| `vw_historico_ocorrencia` | Público | Linha do tempo de status de uma ocorrência |
| `vw_minhas_ocorrencias` | Cidadão | Somente as ocorrências da conta conectada |
| `vw_meu_cadastro` | Cidadão | O próprio cadastro, editável, incluindo a autodeclaração de deficiência |

### Gatilhos

| Gatilho | Regra de negócio |
|---|---|
| `tg_ocorrencia_bi` | Gera código e protocolo, força o status `REGISTRADA` e grava a conta conectada como autora |
| `tg_ocorrencia_aiu` | Registra a abertura e cada mudança de status no histórico; exige gestor com lotação vigente |
| `tg_historico_bud` | Impede `UPDATE` e `DELETE` no histórico |
| `tg_usuario_biu` | CPF obrigatório para gestor; impede trocar o perfil de quem tem lotação vigente |
| `tg_gestor_orgao_biu` | Só aceita lotação de usuários com perfil `GESTOR` |
| `tg_encaminhamento_biu` | Grava o responsável e valida o encaminhamento |
| `tg_providencia_biu` | Grava o responsável e valida a providência |
| `tg_evidencia_biu` | O cidadão só envia fotos do problema, e só das próprias ocorrências |
| `tg_apoio_bi` | Grava a conta conectada como apoiadora |
| `tg_perfil_bu` | Protege os perfis da aplicação |

---

## 🔐 Segurança e controle de acesso

Cada pessoa entra no banco com **a própria conta Oracle**, que recebe **exatamente uma role**. O owner `SCH_PDOF_001` não tem login (`NO AUTHENTICATION`).

```mermaid
graph TD
    C[RL_PDOF_CONSULTA<br/>mapa público] --> CI[RL_PDOF_CIDADAO]
    C --> G[RL_PDOF_GESTOR]
    C --> S[RL_PDOF_SUPORTE]
    G --> A[RL_PDOF_ADMIN]
```

| Role | Herda de | Pode fazer |
|---|---|---|
| `RL_PDOF_CONSULTA` | — | Ler as três visões públicas e os domínios de categoria e status |
| `RL_PDOF_CIDADAO` | Consulta | Registrar ocorrência, localização, evidência e apoio; manter o próprio cadastro |
| `RL_PDOF_GESTOR` | Consulta | Alterar status, encaminhar, registrar providências e evidências da execução |
| `RL_PDOF_ADMIN` | Gestor | Manter usuários, lotações, órgãos, perfis, categorias e status |
| `RL_PDOF_SUPORTE` | Consulta | Diagnóstico somente leitura, sem `tb_usuario` e sem `SELECT_CATALOG_ROLE` |

**Decisões importantes:**

- O **gestor não lê `tb_usuario`**, que guarda CPF, e-mail e dados de deficiência.
- O **administrador não altera** a autodeclaração nem a conta de ninguém (`UPDATE` concedido só em algumas colunas).
- **Nenhuma role tem `INSERT` no histórico**: só o gatilho escreve nele, então o histórico não pode ser forjado.
- **Nenhuma role tem `DELETE`.**

<details>
<summary><b>👥 Contas de exemplo criadas pelo script</b></summary>

| Conta Oracle | Pessoa / finalidade | Role |
|---|---|---|
| `USR_PDOF_CONSULTA` | Visitantes (mapa público) | `RL_PDOF_CONSULTA` |
| `USR_PDOF_CID_JOANA` | Joana Ferreira, cidadã | `RL_PDOF_CIDADAO` |
| `USR_PDOF_CID_PAULO` | Paulo Henrique Lins, cidadão (**conta bloqueada**) | `RL_PDOF_CIDADAO` |
| `USR_PDOF_GES_MARINA` | Marina Albuquerque, gestora (SEMINFRA) | `RL_PDOF_GESTOR` |
| `USR_PDOF_GES_CARLOS` | Carlos Pimentel, gestor (SMTT) | `RL_PDOF_GESTOR` |
| `USR_PDOF_ADM_RAFAEL` | Rafael Tenório, administrador | `RL_PDOF_ADMIN` |
| `USR_PDOF_SUPORTE` | Equipe técnica de suporte | `RL_PDOF_SUPORTE` |

> ⚠️ São pessoas fictícias, e as senhas do script servem **apenas para laboratório**. Troque todas antes de usar em qualquer outro ambiente.

</details>

---

## 📊 Volumetria e armazenamento

A volumetria foi calculada coluna por coluna para as 13 tabelas e os 49 índices, com crescimento composto num horizonte de **5 anos**.

| Período | Tabelas | Índices | Crescimento mensal |
|---|---:|---:|---:|
| Início | 603,5 MB | 111,9 MB | — |
| 1º ano | 817,1 MB | 153,7 MB | 21,3 MB |
| 3º ano | 1.502,1 MB | 291,6 MB | 39,6 MB |
| 5º ano | 2.771,2 MB | 556,3 MB | 73,8 MB |

Dados e índices ficam em tablespaces separados:

| Tablespace | SIZE | NEXT | MAXSIZE | Conteúdo |
|---|---:|---:|---:|---|
| `TBS_PDOF_DADOS` | 1 GB | 64 MB | 4 GB | 13 tabelas |
| `TBS_PDOF_INDICES` | 256 MB | 16 MB | 1 GB | 20 índices B-tree, 1 bitmap e 28 de PK/UNIQUE |

---

## 🚨 Plano de recuperação de desastres

A fase 4 traz um **Plano de Recuperação de Desastres (PRD)** com análise de riscos, metas de RPO/RTO e um roteiro de comandos para cada incidente. A proteção segue a **regra 3-2-1**: três cópias, em duas mídias, uma delas fora do prédio.

| Roteiro | Incidente | RPO | RTO | Recurso usado |
|---|---|---|---|---|
| R1 | Queda da instância | Zero | 15 min | Recuperação automática da instância |
| R2 | Perda de membro do redo log | Zero | Sem parada | Multiplexação |
| R3 | Perda de cópia do controlfile | Zero | 30 min | Multiplexação |
| R4 | Perda de datafile | Zero | 2 h | Backup quente + archives |
| R5 | Alteração indevida (seletiva) | Zero | 1 h | Flashback Query |
| R5b | Alteração indevida (tabela inteira) | Desde o instante | 30 min | Flashback Table |
| R6 | Exclusão acidental de tabela | Zero | 1 h | Flashback Drop |
| R7 | Implantação com erro | Desde o ponto de restauração | 1 h | Flashback Database |
| R8 | Perda total do servidor | 30 min | 8 h | Backup externo + archives |

O banco é preparado com modo **ARCHIVELOG**, dois destinos de archive, **controlfile em 3 cópias**, **redo multiplexado**, undo de 24 h, lixeira ligada e Flashback Database com pontos de restauração garantidos. Os backups ficam em disco criptografado com BitLocker.

---

## 📁 Estrutura do repositório

```
PDOF-oracle-Database/
├── PDOF04.ddl                    # DDL gerado pelo Data Modeler (Oracle 21c)
├── PDOF.dmd                      # Projeto do Oracle SQL Developer Data Modeler
├── PDOF/                         # Pasta de dados do projeto .dmd (lógico, relacional, domínios)
├── DIAGRAMA04.png                # Diagrama relacional exportado
├── TRABALHO_PDOF_entrega_4.pdf   # Documentação completa (fase 4)
└── PDOF_entrega_4.docx           # Versão editável da documentação
```

> 📖 A documentação em PDF traz o texto completo de todos os scripts no **capítulo 20**: `modelo_pdof_fase3.ddl` (instalação completa, com profiles, carga inicial e validação), `configurar_recuperacao_pdof.sql`, `backup_quente_pdof.sql`, `backup_frio_pdof.sql`, `criar_ponto_restauracao_pdof.sql`, `teste_pdof.sql`, `teste_roles_pdof.sql`, `remover_pdof.sql`, entre outros.

---

## 🚀 Como executar

### Pré-requisitos

- **Oracle Database 18c ou superior** (Enterprise, Free ou XE). Em Standard Edition 2, troque o `CREATE BITMAP INDEX` por `CREATE INDEX`.
- Em ambiente multitenant, conecte-se ao **PDB** (por exemplo, `XEPDB1`), não ao `CDB$ROOT`.
- Uma conta com privilégios de **DBA**.
- Tablespace temporária `TEMP` e espaço em disco para os arquivos `.dbf` (1 GB + 256 MB iniciais).

### Passo a passo

```bash
# 1. Clone o repositório
git clone https://github.com/lucashon/PDOF-oracle-Database.git
cd PDOF-oracle-Database

# 2. Conecte-se ao PDB com uma conta administrativa
sql system@localhost:1521/XEPDB1     # SQLcl (ou sqlplus)
```

```sql
-- 3. Execute o script de instalação completo (seção 20.1 do PDF)
@modelo_pdof_fase3.ddl
-- O script pede os caminhos dos dois datafiles, por exemplo:
--   C:\app\oracle\oradata\XE\XEPDB1\TBS_PDOF_DADOS01.DBF
--   C:\app\oracle\oradata\XE\XEPDB1\TBS_PDOF_INDICES01.DBF
```

No **SQL Developer**, basta abrir o arquivo e rodar como script (**F5**). O script para no primeiro erro (`WHENEVER SQLERROR EXIT`) e foi feito para uma instalação nova.

> ℹ️ O `PDOF04.ddl` deste repositório é o DDL **exportado pelo Data Modeler** e serve como referência do modelo físico. Ele não inclui os profiles, a carga inicial nem a validação, por isso use o `modelo_pdof_fase3.ddl` para instalar.

### Ordem de execução do script completo

1. Verificação da versão do Oracle e de nomes já existentes
2. Tablespaces e owner `SCH_PDOF_001`
3. Tabelas, restrições, índices, sequências e comentários
4. Visões e gatilhos
5. Carga dos domínios (3 perfis, 6 categorias, 6 status)
6. Segurança: profiles, roles, privilégios e contas
7. Cadastro das pessoas de exemplo (órgãos, usuários e lotações)
8. Validação automática no dicionário de dados

Se tudo estiver certo, a saída termina com:

```
Estrutura e seguranca PDOF criadas e validadas no dicionario Oracle.
```

### Abrindo o modelo no Data Modeler

Abra o **Oracle SQL Developer Data Modeler** e use **File → Open → `PDOF.dmd`**. A pasta `PDOF/` precisa ficar ao lado do arquivo `.dmd`.

---

## 🧪 Testes

| Script | O que verifica |
|---|---|
| `teste_pdof.sql` | Constraints, sequências, gatilhos e visões com dados de teste; faz `ROLLBACK` no final |
| `teste_roles_pdof.sql` | Conecta com cada conta e confere o que cada papel pode e não pode fazer |

Cada verificação imprime `OK` ou `FALHOU`. O segundo teste grava dados (inclusive no histórico, que é imutável), então rode-o **somente em ambiente de teste**.

---

## 🛠️ Tecnologias

- **Oracle Database 21c** (compatível com 18c+ e XE)
- **SQL e PL/SQL**: DDL, gatilhos, visões, roles e profiles
- **Oracle SQL Developer Data Modeler 24.3**: modelagem conceitual, lógica e física
- **Oracle SQL Developer / SQLcl / SQL\*Plus**: execução dos scripts
- **Recursos de alta disponibilidade**: ARCHIVELOG, Flashback e backup gerenciado pelo usuário

---

## 🎓 Contexto acadêmico

Projeto da disciplina **Administração e Projeto de Banco de Dados** do curso de **Bacharelado em Sistemas de Informação** do **Instituto Federal de Alagoas (IFAL)**, Maceió, 2026. Esta é a **fase 4**: plano de recuperação de desastres e roteiro de recuperação.

**Docente:** Luiz Frederico Lopes de Oliveira

---

## 👥 Autores

| | Nome |
|---|---|
| 👩‍💻 | **Amanda Cauponi** |
| 👨‍💻 | **Luan Honório** |
| 👨‍💻 | **Lucas Honorio** · [@lucashon](https://github.com/lucashon) |

---

<div align="center">

Feito com ♿ e 💙 para cidades mais acessíveis.

⭐ Se este projeto foi útil para você, deixe uma estrela!

</div>
