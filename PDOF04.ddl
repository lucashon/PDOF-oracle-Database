-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-11-16 22:47:58 BRT
--   site:      Oracle Database 21c
--   tipo:      Oracle Database 21c



CREATE TABLESPACE TBS_PDOF_DADOS 
    DATAFILE 
        '&&pdof_arquivo_dados' SIZE 1 G AUTOEXTEND ON NEXT 64 M MAXSIZE 4 G 
    LOGGING 
    ONLINE 
    EXTENT MANAGEMENT LOCAL AUTOALLOCATE 
    SEGMENT SPACE MANAGEMENT AUTO
    FLASHBACK ON 
;

CREATE TABLESPACE TBS_PDOF_INDICES 
    DATAFILE 
        '&&pdof_arquivo_indices' SIZE 256 M AUTOEXTEND ON NEXT 16 M MAXSIZE 1 G 
    LOGGING 
    ONLINE 
    EXTENT MANAGEMENT LOCAL AUTOALLOCATE 
    SEGMENT SPACE MANAGEMENT AUTO
    FLASHBACK ON 
;

CREATE ROLE RL_PDOF_ADMIN 
    NOT IDENTIFIED 
;

CREATE ROLE RL_PDOF_CIDADAO 
    NOT IDENTIFIED 
;

CREATE ROLE RL_PDOF_CONSULTA 
    NOT IDENTIFIED 
;

GRANT CREATE SESSION TO RL_PDOF_CONSULTA 
;

CREATE ROLE RL_PDOF_GESTOR 
    NOT IDENTIFIED 
;

CREATE ROLE RL_PDOF_SUPORTE 
    NOT IDENTIFIED 
;

CREATE USER SCH_PDOF_001 
    IDENTIFIED BY  
    DEFAULT TABLESPACE TBS_PDOF_DADOS 
        TEMPORARY TABLESPACE TEMP 
    QUOTA 4G ON TBS_PDOF_DADOS 
    QUOTA 1G ON TBS_PDOF_INDICES 
    ACCOUNT UNLOCK 
;

GRANT CREATE TABLE, CREATE SEQUENCE, CREATE TRIGGER, CREATE VIEW TO SCH_PDOF_001 
;

CREATE USER USR_PDOF_ADM_RAFAEL 
    IDENTIFIED BY "Pdof2026Rafael" 
    DEFAULT TABLESPACE TBS_PDOF_DADOS 
        TEMPORARY TABLESPACE TEMP 
    PROFILE PRF_PDOF_ADMIN 
    ACCOUNT UNLOCK 
;

CREATE USER USR_PDOF_CID_JOANA 
    IDENTIFIED BY "Pdof2026Joana" 
    DEFAULT TABLESPACE TBS_PDOF_DADOS 
        TEMPORARY TABLESPACE TEMP 
    PROFILE PRF_PDOF_CIDADAO 
    ACCOUNT UNLOCK 
;

CREATE USER USR_PDOF_CID_PAULO 
    IDENTIFIED BY "Pdof2026Paulo" 
    DEFAULT TABLESPACE TBS_PDOF_DADOS 
        TEMPORARY TABLESPACE TEMP 
    PROFILE PRF_PDOF_CIDADAO 
    ACCOUNT LOCK 
;

CREATE USER USR_PDOF_CONSULTA 
    IDENTIFIED BY "Pdof2026Consulta" 
    DEFAULT TABLESPACE TBS_PDOF_DADOS 
        TEMPORARY TABLESPACE TEMP 
    PROFILE PRF_PDOF_CONSULTA 
    ACCOUNT UNLOCK 
;

CREATE USER USR_PDOF_GES_CARLOS 
    IDENTIFIED BY "Pdof2026Carlos" 
    DEFAULT TABLESPACE TBS_PDOF_DADOS 
        TEMPORARY TABLESPACE TEMP 
    PROFILE PRF_PDOF_GESTOR 
    ACCOUNT UNLOCK 
;

CREATE USER USR_PDOF_GES_MARINA 
    IDENTIFIED BY "Pdof2026Marina" 
    DEFAULT TABLESPACE TBS_PDOF_DADOS 
        TEMPORARY TABLESPACE TEMP 
    PROFILE PRF_PDOF_GESTOR 
    ACCOUNT UNLOCK 
;

CREATE USER USR_PDOF_SUPORTE 
    IDENTIFIED BY "Pdof2026Suporte" 
    DEFAULT TABLESPACE TBS_PDOF_DADOS 
        TEMPORARY TABLESPACE TEMP 
    PROFILE PRF_PDOF_SUPORTE 
    ACCOUNT UNLOCK 
;

-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE SEQUENCE SCH_PDOF_001.seq_categoria_barreira 
    START WITH 1 
    INCREMENT BY 1 
    NOCACHE 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_categoria_barreira TO RL_PDOF_ADMIN 
;

CREATE SEQUENCE SCH_PDOF_001.seq_encaminhamento 
    START WITH 1 
    INCREMENT BY 1 
    CACHE 20 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_encaminhamento TO RL_PDOF_GESTOR 
;

CREATE SEQUENCE SCH_PDOF_001.seq_evidencia 
    START WITH 1 
    INCREMENT BY 1 
    CACHE 50 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_evidencia TO RL_PDOF_CIDADAO 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_evidencia TO RL_PDOF_GESTOR 
;

CREATE SEQUENCE SCH_PDOF_001.seq_gestor_orgao 
    START WITH 1 
    INCREMENT BY 1 
    NOCACHE 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_gestor_orgao TO RL_PDOF_ADMIN 
;

CREATE SEQUENCE SCH_PDOF_001.seq_historico_status 
    START WITH 1 
    INCREMENT BY 1 
    CACHE 50 
;

CREATE SEQUENCE SCH_PDOF_001.seq_localizacao 
    START WITH 1 
    INCREMENT BY 1 
    CACHE 50 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_localizacao TO RL_PDOF_CIDADAO 
;

CREATE SEQUENCE SCH_PDOF_001.seq_ocorrencia 
    START WITH 1 
    INCREMENT BY 1 
    CACHE 50 
;

CREATE SEQUENCE SCH_PDOF_001.seq_orgao 
    START WITH 1 
    INCREMENT BY 1 
    NOCACHE 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_orgao TO RL_PDOF_ADMIN 
;

CREATE SEQUENCE SCH_PDOF_001.seq_perfil 
    START WITH 1 
    INCREMENT BY 1 
    NOCACHE 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_perfil TO RL_PDOF_ADMIN 
;

CREATE SEQUENCE SCH_PDOF_001.seq_protocolo 
    START WITH 1 
    INCREMENT BY 1 
    MAXVALUE 999999999999 
    NOCACHE 
;

CREATE SEQUENCE SCH_PDOF_001.seq_providencia 
    START WITH 1 
    INCREMENT BY 1 
    CACHE 20 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_providencia TO RL_PDOF_GESTOR 
;

CREATE SEQUENCE SCH_PDOF_001.seq_status_ocorrencia 
    START WITH 1 
    INCREMENT BY 1 
    NOCACHE 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_status_ocorrencia TO RL_PDOF_ADMIN 
;

CREATE SEQUENCE SCH_PDOF_001.seq_usuario 
    START WITH 1 
    INCREMENT BY 1 
    CACHE 20 
;


GRANT SELECT 
    ON SCH_PDOF_001.seq_usuario TO RL_PDOF_ADMIN 
;

CREATE TABLE SCH_PDOF_001.tb_apoio_ocorrencia 
    ( 
     cod_usuario    NUMBER (12) 
         CONSTRAINT nn_apoio_cod_usuario NOT NULL , 
     cod_ocorrencia NUMBER (12) 
         CONSTRAINT nn_apoio_cod_ocorrencia NOT NULL , 
     dat_apoio      TIMESTAMP DEFAULT SYSTIMESTAMP 
         CONSTRAINT nn_apoio_dat NOT NULL 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

COMMENT ON TABLE SCH_PDOF_001.tb_apoio_ocorrencia IS 'Corroboracao colaborativa: "eu tambem enfrento esta barreira". Resolve o N:N entre USUARIO e OCORRENCIA - a chave primaria composta impede o apoio repetido.'
;
CREATE INDEX SCH_PDOF_001.idx_apoio_ocorrencia ON SCH_PDOF_001.tb_apoio_ocorrencia 
    ( 
     cod_ocorrencia ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
GRANT INSERT
    ON SCH_PDOF_001.tb_apoio_ocorrencia TO RL_PDOF_CIDADAO 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_apoio_ocorrencia TO RL_PDOF_GESTOR 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_apoio_ocorrencia TO RL_PDOF_SUPORTE 
;

ALTER TABLE SCH_PDOF_001.tb_apoio_ocorrencia 
    ADD CONSTRAINT pk_apoio_ocorrencia PRIMARY KEY ( cod_usuario, cod_ocorrencia ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_categoria_barreira 
    ( 
     cod_categoria            NUMBER (3) 
         CONSTRAINT nn_cat_cod NOT NULL , 
     sig_categoria            VARCHAR2 (20) 
         CONSTRAINT nn_cat_sig NOT NULL , 
     nom_categoria            VARCHAR2 (80) 
         CONSTRAINT nn_cat_nom NOT NULL , 
     des_categoria            VARCHAR2 (1000) 
         CONSTRAINT nn_cat_des NOT NULL , 
     des_categoria_base_legal VARCHAR2 (120) 
         CONSTRAINT nn_cat_des_base_legal NOT NULL 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_categoria_barreira 
    ADD CONSTRAINT ck_categoria_barr_sigla 
    CHECK (sig_categoria IN ('ARQUITETONICA', 'ATITUDINAL', 'COMUNICACAO', 'TECNOLOGICA', 'TRANSPORTES', 'URBANISTICA')) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_categoria_barreira IS 'Categorias legais de barreira - Lei 13.146/2015 (LBI), art. 3, IV, alineas a a f.'
;
GRANT SELECT
    ON SCH_PDOF_001.tb_categoria_barreira TO RL_PDOF_CONSULTA 
;
GRANT INSERT, UPDATE
    ON SCH_PDOF_001.tb_categoria_barreira TO RL_PDOF_ADMIN 
;

ALTER TABLE SCH_PDOF_001.tb_categoria_barreira 
    ADD CONSTRAINT pk_categoria_barreira PRIMARY KEY ( cod_categoria ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_categoria_barreira 
    ADD CONSTRAINT uk_categoria_barr_nome UNIQUE ( nom_categoria ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_categoria_barreira 
    ADD CONSTRAINT uk_categoria_barr_sigla UNIQUE ( sig_categoria ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_encaminhamento 
    ( 
     cod_encaminhamento          NUMBER (12) 
         CONSTRAINT nn_enc_cod NOT NULL , 
     cod_ocorrencia              NUMBER (12) 
         CONSTRAINT nn_enc_cod_ocorrencia NOT NULL , 
     cod_orgao                   NUMBER (12) 
         CONSTRAINT nn_enc_cod_orgao NOT NULL , 
     cod_usuario                 NUMBER (12) 
         CONSTRAINT nn_enc_cod_usuario NOT NULL , 
     dat_encaminhamento          TIMESTAMP DEFAULT SYSTIMESTAMP 
         CONSTRAINT nn_enc_dat NOT NULL , 
     dat_encaminhamento_prazo    DATE , 
     des_encaminhamento_situacao VARCHAR2 (15) DEFAULT 'PENDENTE' 
         CONSTRAINT nn_enc_des_situacao NOT NULL , 
     des_encaminhamento_motivo   VARCHAR2 (500) 
         CONSTRAINT nn_enc_des_motivo NOT NULL , 
     dat_encaminhamento_retorno  TIMESTAMP , 
     des_encaminhamento_parecer  VARCHAR2 (500) 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_encaminhamento 
    ADD CONSTRAINT ck_encaminhamento_situ 
    CHECK (des_encaminhamento_situacao IN ('ACEITO', 'CONCLUIDO', 'PENDENTE', 'RECUSADO')) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_encaminhamento IS 'Envio da ocorrencia ao orgao competente. Resolve o relacionamento N:N entre OCORRENCIA e ORGAO e admite reencaminhamento quando o orgao recusa por incompetencia.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_encaminhamento.dat_encaminhamento_prazo IS 'Opcional: o prazo pode ser desconhecido no momento do encaminhamento.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_encaminhamento.dat_encaminhamento_retorno IS 'Nulo enquanto PENDENTE; obrigatorio nos demais estados (ck_encaminhamento_parec).' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_encaminhamento.des_encaminhamento_parecer IS 'Nulo enquanto PENDENTE; obrigatorio nos demais estados (ck_encaminhamento_parec).' 
;
CREATE INDEX SCH_PDOF_001.idx_encaminhamento_oco ON SCH_PDOF_001.tb_encaminhamento 
    ( 
     cod_ocorrencia ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_encaminhamento_org ON SCH_PDOF_001.tb_encaminhamento 
    ( 
     cod_orgao ASC , 
     des_encaminhamento_situacao ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_encaminhamento_usu ON SCH_PDOF_001.tb_encaminhamento 
    ( 
     cod_usuario ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
GRANT SELECT, INSERT
    ON SCH_PDOF_001.tb_encaminhamento TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( dat_encaminhamento_prazo ) 
    ON SCH_PDOF_001.tb_encaminhamento TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( des_encaminhamento_situacao ) 
    ON SCH_PDOF_001.tb_encaminhamento TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( dat_encaminhamento_retorno ) 
    ON SCH_PDOF_001.tb_encaminhamento TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( des_encaminhamento_parecer ) 
    ON SCH_PDOF_001.tb_encaminhamento TO RL_PDOF_GESTOR 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_encaminhamento TO RL_PDOF_SUPORTE 
;

ALTER TABLE SCH_PDOF_001.tb_encaminhamento 
    ADD CONSTRAINT ck_encaminhamento_parec 
    CHECK ((des_encaminhamento_situacao = 'PENDENTE' AND dat_encaminhamento_retorno IS NULL) OR (des_encaminhamento_situacao <> 'PENDENTE' AND dat_encaminhamento_retorno IS NOT NULL AND des_encaminhamento_parecer IS NOT NULL))
;


ALTER TABLE SCH_PDOF_001.tb_encaminhamento 
    ADD CONSTRAINT ck_encaminhamento_retor 
    CHECK (dat_encaminhamento_retorno IS NULL OR dat_encaminhamento_retorno >= dat_encaminhamento)
;
ALTER TABLE SCH_PDOF_001.tb_encaminhamento 
    ADD CONSTRAINT pk_encaminhamento PRIMARY KEY ( cod_encaminhamento ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_evidencia 
    ( 
     cod_evidencia         NUMBER (12) 
         CONSTRAINT nn_evid_cod NOT NULL , 
     cod_ocorrencia        NUMBER (12) 
         CONSTRAINT nn_evid_cod_ocorrencia NOT NULL , 
     cod_providencia       NUMBER (12) , 
     cod_usuario           NUMBER (12) 
         CONSTRAINT nn_evid_cod_usuario NOT NULL , 
     des_evidencia_caminho VARCHAR2 (500) 
         CONSTRAINT nn_evid_des_caminho NOT NULL , 
     nom_evidencia_arquivo VARCHAR2 (150) 
         CONSTRAINT nn_evid_nom_arquivo NOT NULL , 
     des_evidencia_tipo    VARCHAR2 (15) 
         CONSTRAINT nn_evid_des_tipo NOT NULL , 
     des_evidencia_mime    VARCHAR2 (60) 
         CONSTRAINT nn_evid_des_mime NOT NULL , 
     num_evidencia_tamanho NUMBER (10) 
         CONSTRAINT nn_evid_num_tamanho NOT NULL , 
     des_evidencia_hash    CHAR (64) 
         CONSTRAINT nn_evid_des_hash NOT NULL , 
     des_evidencia         VARCHAR2 (255) , 
     dat_evidencia_envio   TIMESTAMP DEFAULT SYSTIMESTAMP 
         CONSTRAINT nn_evid_dat_envio NOT NULL 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_evidencia 
    ADD CONSTRAINT ck_evidencia_tamanho 
    CHECK (num_evidencia_tamanho > 0 AND num_evidencia_tamanho <= 26214400) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_evidencia IS 'Metadados do arquivo enviado. O binario reside em armazenamento de objetos externo - o banco guarda apenas o caminho, o tipo, o tamanho e o hash.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_evidencia.cod_providencia IS 'Nulo = evidencia do problema (foto do antes). Preenchido = evidencia da execucao (foto do depois). tg_evidencia_biu valida que a providencia pertence a mesma ocorrencia.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_evidencia.des_evidencia_hash IS 'Impede o envio duplicado da mesma foto na mesma ocorrencia e garante a integridade do arquivo externo.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_evidencia.des_evidencia IS 'Opcional: descricao complementar ou texto alternativo.' 
;
CREATE INDEX SCH_PDOF_001.idx_evidencia_provid ON SCH_PDOF_001.tb_evidencia 
    ( 
     cod_providencia ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_evidencia_usuario ON SCH_PDOF_001.tb_evidencia 
    ( 
     cod_usuario ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
GRANT INSERT
    ON SCH_PDOF_001.tb_evidencia TO RL_PDOF_CIDADAO 
;
GRANT SELECT, INSERT
    ON SCH_PDOF_001.tb_evidencia TO RL_PDOF_GESTOR 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_evidencia TO RL_PDOF_SUPORTE 
;

ALTER TABLE SCH_PDOF_001.tb_evidencia 
    ADD CONSTRAINT ck_evidencia_hash 
    CHECK (REGEXP_LIKE(des_evidencia_hash, '^[a-f0-9]{64}$'))
;


ALTER TABLE SCH_PDOF_001.tb_evidencia 
    ADD CONSTRAINT ck_evidencia_tipo 
    CHECK (des_evidencia_tipo IN ('IMAGEM','VIDEO','AUDIO','DOCUMENTO'))
;
ALTER TABLE SCH_PDOF_001.tb_evidencia 
    ADD CONSTRAINT pk_evidencia PRIMARY KEY ( cod_evidencia ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_evidencia 
    ADD CONSTRAINT uk_evidencia_caminho UNIQUE ( des_evidencia_caminho ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_evidencia 
    ADD CONSTRAINT uk_evidencia_hash UNIQUE ( cod_ocorrencia , des_evidencia_hash ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_gestor_orgao 
    ( 
     cod_gestor_orgao           NUMBER (12) 
         CONSTRAINT nn_gest_cod NOT NULL , 
     cod_usuario                NUMBER (12) 
         CONSTRAINT nn_gest_cod_usuario NOT NULL , 
     cod_orgao                  NUMBER (12) 
         CONSTRAINT nn_gest_cod_orgao NOT NULL , 
     des_gestor_orgao_cargo     VARCHAR2 (80) 
         CONSTRAINT nn_gest_des_cargo NOT NULL , 
     num_gestor_orgao_matricula VARCHAR2 (20) 
         CONSTRAINT nn_gest_num_matricula NOT NULL , 
     dat_gestor_orgao_inicio    DATE DEFAULT TRUNC(SYSDATE) 
         CONSTRAINT nn_gest_dat_inicio NOT NULL , 
     dat_gestor_orgao_fim       DATE 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_gestor_orgao 
    ADD CONSTRAINT ck_gestor_orgao_matric 
    CHECK (TRIM(num_gestor_orgao_matricula) IS NOT NULL) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_gestor_orgao IS 'Lotacao do gestor: vinculo de um usuario de perfil GESTOR com um ou mais orgaos, com cargo, matricula e periodo. Resolve o N:N entre USUARIO e ORGAO e preserva o historico de lotacoes.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_gestor_orgao.dat_gestor_orgao_inicio IS 'Inicio do vinculo. Vinculo vigente: inicio <= hoje e fim nulo ou >= hoje.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_gestor_orgao.dat_gestor_orgao_fim IS 'Nulo enquanto o vinculo estiver vigente; preenchido no encerramento da lotacao.' 
;
CREATE INDEX SCH_PDOF_001.idx_gestor_orgao_orgao ON SCH_PDOF_001.tb_gestor_orgao 
    ( 
     cod_orgao ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_gestor_orgao TO RL_PDOF_GESTOR 
;
GRANT SELECT, INSERT, UPDATE
    ON SCH_PDOF_001.tb_gestor_orgao TO RL_PDOF_ADMIN 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_gestor_orgao TO RL_PDOF_SUPORTE 
;

ALTER TABLE SCH_PDOF_001.tb_gestor_orgao 
    ADD CONSTRAINT ck_gestor_orgao_periodo 
    CHECK (dat_gestor_orgao_fim IS NULL OR dat_gestor_orgao_fim >= dat_gestor_orgao_inicio)
;
ALTER TABLE SCH_PDOF_001.tb_gestor_orgao 
    ADD CONSTRAINT pk_gestor_orgao PRIMARY KEY ( cod_gestor_orgao ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_gestor_orgao 
    ADD CONSTRAINT uk_gestor_orgao_vinculo UNIQUE ( cod_usuario , cod_orgao , dat_gestor_orgao_inicio ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_historico_status 
    ( 
     cod_historico            NUMBER (12) 
         CONSTRAINT nn_hist_cod NOT NULL , 
     cod_ocorrencia           NUMBER (12) 
         CONSTRAINT nn_hist_cod_ocorrencia NOT NULL , 
     cod_status_anterior      NUMBER (3) , 
     cod_status_novo          NUMBER (3) 
         CONSTRAINT nn_hist_cod_status_novo NOT NULL , 
     cod_usuario              NUMBER (12) 
         CONSTRAINT nn_hist_cod_usuario NOT NULL , 
     dat_historico_alteracao  TIMESTAMP DEFAULT SYSTIMESTAMP 
         CONSTRAINT nn_hist_dat_alteracao NOT NULL , 
     des_historico_observacao VARCHAR2 (500) 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

COMMENT ON TABLE SCH_PDOF_001.tb_historico_status IS 'Trilha de auditoria que permite apenas insercao. tg_historico_bud bloqueia UPDATE e DELETE. A FK sem cascata impede excluir uma ocorrencia que possua historico; as duas regras sao coerentes.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_historico_status.cod_status_anterior IS 'Nulo apenas na abertura (nao havia status anterior). O gatilho preenche nas alteracoes.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_historico_status.des_historico_observacao IS 'Opcional: justificativa textual complementar da alteracao.' 
;
CREATE INDEX SCH_PDOF_001.idx_historico_ocorr ON SCH_PDOF_001.tb_historico_status 
    ( 
     cod_ocorrencia ASC , 
     dat_historico_alteracao ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_historico_usuario ON SCH_PDOF_001.tb_historico_status 
    ( 
     cod_usuario ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_historico_stat_ant ON SCH_PDOF_001.tb_historico_status 
    ( 
     cod_status_anterior ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE BITMAP INDEX SCH_PDOF_001.bix_historico_stat_nov ON SCH_PDOF_001.tb_historico_status 
    ( 
     cod_status_novo ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_historico_status TO RL_PDOF_GESTOR 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_historico_status TO RL_PDOF_SUPORTE 
;

ALTER TABLE SCH_PDOF_001.tb_historico_status 
    ADD CONSTRAINT ck_historico_transicao 
    CHECK (cod_status_anterior IS NULL OR cod_status_anterior <> cod_status_novo)
;
ALTER TABLE SCH_PDOF_001.tb_historico_status 
    ADD CONSTRAINT pk_historico_status PRIMARY KEY ( cod_historico ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_localizacao 
    ( 
     cod_localizacao            NUMBER (12) 
         CONSTRAINT nn_loc_cod NOT NULL , 
     des_localizacao_logradouro VARCHAR2 (150) 
         CONSTRAINT nn_loc_des_logradouro NOT NULL , 
     num_localizacao_numero     VARCHAR2 (10) , 
     nom_localizacao_bairro     VARCHAR2 (100) 
         CONSTRAINT nn_loc_nom_bairro NOT NULL , 
     nom_localizacao_cidade     VARCHAR2 (100) 
         CONSTRAINT nn_loc_nom_cidade NOT NULL , 
     sig_localizacao_uf         CHAR (2) 
         CONSTRAINT nn_loc_sig_uf NOT NULL , 
     num_localizacao_cep        CHAR (8) , 
     des_localizacao_referencia VARCHAR2 (255) , 
     num_localizacao_latitude   NUMBER (10,7) 
         CONSTRAINT nn_loc_num_latitude NOT NULL , 
     num_localizacao_longitude  NUMBER (11,7) 
         CONSTRAINT nn_loc_num_longitude NOT NULL 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_localizacao 
    ADD CONSTRAINT ck_localizacao_uf 
    CHECK (sig_localizacao_uf IN ('AC', 'AL', 'AM', 'AP', 'BA', 'CE', 'DF', 'ES', 'GO', 'MA', 'MG', 'MS', 'MT', 'PA', 'PB', 'PE', 'PI', 'PR', 'RJ', 'RN', 'RO', 'RR', 'RS', 'SC', 'SE', 'SP', 'TO')) 
;

ALTER TABLE SCH_PDOF_001.tb_localizacao 
    ADD CONSTRAINT ck_localizacao_cep 
    CHECK (REGEXP_LIKE(num_localizacao_cep, '^[0-9]{8}$')) 
;

ALTER TABLE SCH_PDOF_001.tb_localizacao 
    ADD CONSTRAINT ck_localizacao_lat 
    CHECK (num_localizacao_latitude BETWEEN -34.0 AND 6.0) 
;

ALTER TABLE SCH_PDOF_001.tb_localizacao 
    ADD CONSTRAINT ck_localizacao_lon 
    CHECK (num_localizacao_longitude BETWEEN -74.0 AND -34.0) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_localizacao IS 'Endereco e ponto geografico da barreira de acessibilidade.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_localizacao.num_localizacao_numero IS 'Opcional: locais como pracas e cruzamentos podem nao ter numero.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_localizacao.num_localizacao_cep IS 'Opcional: o local pode nao ter CEP conhecido.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_localizacao.des_localizacao_referencia IS 'Opcional: complemento para identificar o ponto.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_localizacao.num_localizacao_latitude IS 'Coordenada em graus decimais, sistema WGS84, o mesmo do GPS e do OpenStreetMap. A faixa do CHECK corresponde a extensao do territorio brasileiro e barra coordenadas invertidas.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_localizacao.num_localizacao_longitude IS 'Coordenada em graus decimais, sistema WGS84.' 
;
CREATE INDEX SCH_PDOF_001.idx_localizacao_coord ON SCH_PDOF_001.tb_localizacao 
    ( 
     num_localizacao_latitude ASC , 
     num_localizacao_longitude ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_localizacao_bairro ON SCH_PDOF_001.tb_localizacao 
    ( 
     nom_localizacao_cidade ASC , 
     nom_localizacao_bairro ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_localizacao TO RL_PDOF_GESTOR 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_localizacao TO RL_PDOF_SUPORTE 
;
GRANT INSERT
    ON SCH_PDOF_001.tb_localizacao TO RL_PDOF_CIDADAO 
;

ALTER TABLE SCH_PDOF_001.tb_localizacao 
    ADD CONSTRAINT pk_localizacao PRIMARY KEY ( cod_localizacao ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_ocorrencia 
    ( 
     cod_ocorrencia            NUMBER (12) 
         CONSTRAINT nn_oco_cod NOT NULL , 
     num_ocorrencia_protocolo  VARCHAR2 (22) 
         CONSTRAINT nn_oco_num_protocolo NOT NULL , 
     cod_usuario               NUMBER (12) 
         CONSTRAINT nn_oco_cod_usuario NOT NULL , 
     cod_categoria             NUMBER (3) 
         CONSTRAINT nn_oco_cod_categoria NOT NULL , 
     cod_localizacao           NUMBER (12) 
         CONSTRAINT nn_oco_cod_localizacao NOT NULL , 
     cod_status_atual          NUMBER (3) 
         CONSTRAINT nn_oco_cod_status_atual NOT NULL , 
     nom_ocorrencia_titulo     VARCHAR2 (150) 
         CONSTRAINT nn_oco_nom_titulo NOT NULL , 
     des_ocorrencia            VARCHAR2 (4000) 
         CONSTRAINT nn_oco_des NOT NULL , 
     num_ocorrencia_severidade NUMBER (1) DEFAULT 3 
         CONSTRAINT nn_oco_num_severidade NOT NULL , 
     ind_ocorrencia_anonima    CHAR (1) DEFAULT 'N' 
         CONSTRAINT nn_oco_ind_anonima NOT NULL , 
     dat_ocorrencia_registro   TIMESTAMP DEFAULT SYSTIMESTAMP 
         CONSTRAINT nn_oco_dat_registro NOT NULL 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT ck_ocorrencia_protocolo 
    CHECK (REGEXP_LIKE(num_ocorrencia_protocolo, '^PDOF-[0-9]{4}-[0-9]{12}$')) 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT ck_ocorrencia_titulo 
    CHECK (TRIM(nom_ocorrencia_titulo) IS NOT NULL AND LENGTH(TRIM(nom_ocorrencia_titulo)) >= 10) 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT ck_ocorrencia_descricao 
    CHECK (TRIM(des_ocorrencia) IS NOT NULL AND LENGTH(TRIM(des_ocorrencia)) >= 20) 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT ck_ocorrencia_severid 
    CHECK (num_ocorrencia_severidade BETWEEN 1 AND 5) 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT ck_ocorrencia_anonima 
    CHECK (ind_ocorrencia_anonima IN ('N', 'S')) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_ocorrencia IS 'Barreira de acessibilidade registrada por um cidadao. Encerramento por status. A exclusao fisica e impedida quando existem dependentes (FKs sem cascata), preservando a trilha de atendimento.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_ocorrencia.num_ocorrencia_protocolo IS 'Formato PDOF-AAAA-NNNNNNNNNNNN: ano do registro e sequencial global de 12 digitos, sem reinicio anual. Gerado por tg_ocorrencia_bi quando nao informado, com seq_protocolo NOCYCLE.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_ocorrencia.cod_usuario IS 'Autor. Quando a ocorrencia e registrada pela conta de um usuario cadastrado, tg_ocorrencia_bi grava o codigo dessa conta (USER), impedindo registro em nome de outra pessoa.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_ocorrencia.cod_status_atual IS 'Status vigente. Toda ocorrencia nasce REGISTRADA (tg_ocorrencia_bi). tg_ocorrencia_aiu registra a abertura e cada alteracao no historico, com o usuario da conta conectada.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_ocorrencia.num_ocorrencia_severidade IS 'Escala 1 (baixa) a 5 (impede totalmente a circulacao). Usada na priorizacao pelo gestor.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_ocorrencia.ind_ocorrencia_anonima IS 'S = a identidade do autor nao e exibida publicamente, mas permanece registrada para auditoria.' 
;
CREATE INDEX SCH_PDOF_001.idx_ocorrencia_usuario ON SCH_PDOF_001.tb_ocorrencia 
    ( 
     cod_usuario ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_ocorrencia_categ ON SCH_PDOF_001.tb_ocorrencia 
    ( 
     cod_categoria ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_ocorrencia_localiz ON SCH_PDOF_001.tb_ocorrencia 
    ( 
     cod_localizacao ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_ocorrencia_status ON SCH_PDOF_001.tb_ocorrencia 
    ( 
     cod_status_atual ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_ocorrencia_data ON SCH_PDOF_001.tb_ocorrencia 
    ( 
     dat_ocorrencia_registro ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_ocorrencia TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( cod_status_atual ) 
    ON SCH_PDOF_001.tb_ocorrencia TO RL_PDOF_GESTOR 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_ocorrencia TO RL_PDOF_SUPORTE 
;
GRANT INSERT
    ON SCH_PDOF_001.tb_ocorrencia TO RL_PDOF_CIDADAO 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT pk_ocorrencia PRIMARY KEY ( cod_ocorrencia ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT uk_ocorrencia_protocolo UNIQUE ( num_ocorrencia_protocolo ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_orgao 
    ( 
     cod_orgao          NUMBER (12) 
         CONSTRAINT nn_org_cod NOT NULL , 
     nom_orgao          VARCHAR2 (150) 
         CONSTRAINT nn_org_nom NOT NULL , 
     sig_orgao          VARCHAR2 (20) 
         CONSTRAINT nn_org_sig NOT NULL , 
     des_orgao_esfera   VARCHAR2 (10) DEFAULT 'MUNICIPAL' 
         CONSTRAINT nn_org_des_esfera NOT NULL , 
     des_orgao_email    VARCHAR2 (150) 
         CONSTRAINT nn_org_des_email NOT NULL , 
     num_orgao_telefone VARCHAR2 (15) , 
     ind_orgao_ativo    CHAR (1) DEFAULT 'S' 
         CONSTRAINT nn_org_ind_ativo NOT NULL 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_orgao 
    ADD CONSTRAINT ck_orgao_esfera 
    CHECK (des_orgao_esfera IN ('ESTADUAL', 'FEDERAL', 'MUNICIPAL')) 
;

ALTER TABLE SCH_PDOF_001.tb_orgao 
    ADD CONSTRAINT ck_orgao_email 
    CHECK (REGEXP_LIKE(des_orgao_email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')) 
;

ALTER TABLE SCH_PDOF_001.tb_orgao 
    ADD CONSTRAINT ck_orgao_telefone 
    CHECK (REGEXP_LIKE(num_orgao_telefone, '^[0-9]{10,11}$')) 
;

ALTER TABLE SCH_PDOF_001.tb_orgao 
    ADD CONSTRAINT ck_orgao_ativo 
    CHECK (ind_orgao_ativo IN ('N', 'S')) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_orgao IS 'Orgao ou secretaria publica apta a receber o encaminhamento de ocorrencias.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_orgao.num_orgao_telefone IS 'Opcional: o contato oficial pode ocorrer exclusivamente por e-mail.' 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_orgao TO RL_PDOF_GESTOR 
;
GRANT SELECT, INSERT, UPDATE
    ON SCH_PDOF_001.tb_orgao TO RL_PDOF_ADMIN 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_orgao TO RL_PDOF_SUPORTE 
;

ALTER TABLE SCH_PDOF_001.tb_orgao 
    ADD CONSTRAINT pk_orgao PRIMARY KEY ( cod_orgao ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_orgao 
    ADD CONSTRAINT uk_orgao_nome UNIQUE ( nom_orgao ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_orgao 
    ADD CONSTRAINT uk_orgao_sigla UNIQUE ( sig_orgao ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_perfil 
    ( 
     cod_perfil NUMBER (3) 
         CONSTRAINT nn_perf_cod NOT NULL , 
     sig_perfil VARCHAR2 (20) 
         CONSTRAINT nn_perf_sig NOT NULL , 
     nom_perfil VARCHAR2 (50) 
         CONSTRAINT nn_perf_nom NOT NULL , 
     des_perfil VARCHAR2 (255) 
         CONSTRAINT nn_perf_des NOT NULL 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_perfil 
    ADD CONSTRAINT ck_perfil_sigla 
    CHECK (sig_perfil IN ('ADMIN', 'CIDADAO', 'GESTOR')) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_perfil IS 'Papel exercido pelo usuario na plataforma. Cada perfil corresponde a uma role do banco (CIDADAO -> RL_PDOF_CIDADAO, GESTOR -> RL_PDOF_GESTOR, ADMIN -> RL_PDOF_ADMIN).'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_perfil.sig_perfil IS 'Codigo tecnico usado pelas regras de autorizacao.' 
;
GRANT SELECT, INSERT, UPDATE
    ON SCH_PDOF_001.tb_perfil TO RL_PDOF_ADMIN 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_perfil TO RL_PDOF_SUPORTE 
;

ALTER TABLE SCH_PDOF_001.tb_perfil 
    ADD CONSTRAINT pk_perfil PRIMARY KEY ( cod_perfil ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_perfil 
    ADD CONSTRAINT uk_perfil_nome UNIQUE ( nom_perfil ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_perfil 
    ADD CONSTRAINT uk_perfil_sigla UNIQUE ( sig_perfil ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_providencia 
    ( 
     cod_providencia            NUMBER (12) 
         CONSTRAINT nn_prov_cod NOT NULL , 
     cod_encaminhamento         NUMBER (12) 
         CONSTRAINT nn_prov_cod_encaminhamento NOT NULL , 
     cod_usuario                NUMBER (12) 
         CONSTRAINT nn_prov_cod_usuario NOT NULL , 
     des_providencia            VARCHAR2 (4000) 
         CONSTRAINT nn_prov_des NOT NULL , 
     des_providencia_situacao   VARCHAR2 (15) DEFAULT 'PLANEJADA' 
         CONSTRAINT nn_prov_des_situacao NOT NULL , 
     dat_providencia_inicio     DATE DEFAULT SYSDATE 
         CONSTRAINT nn_prov_dat_inicio NOT NULL , 
     dat_providencia_conclusao  DATE , 
     des_providencia_resultado  VARCHAR2 (4000) , 
     val_providencia_custo      NUMBER (12,2) , 
     des_providencia_observacao VARCHAR2 (500) 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_providencia 
    ADD CONSTRAINT ck_providencia_custo 
    CHECK (val_providencia_custo IS NULL OR val_providencia_custo >= 0) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_providencia IS 'Acao concreta executada pelo poder publico. Vinculada ao ENCAMINHAMENTO, e nao a OCORRENCIA, porque o orgao executor ja e determinado pelo encaminhamento.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_providencia.dat_providencia_conclusao IS 'Nulo antes da conclusao; obrigatorio na situacao CONCLUIDA (ck_providencia_result).' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_providencia.des_providencia_resultado IS 'Nulo antes da conclusao; obrigatorio na situacao CONCLUIDA (ck_providencia_result).' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_providencia.val_providencia_custo IS 'Opcional: reparos podem nao ter custo individualizado; quando informado, nao pode ser negativo.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_providencia.des_providencia_observacao IS 'Opcional: anotacao complementar de gestao.' 
;
CREATE INDEX SCH_PDOF_001.idx_providencia_encam ON SCH_PDOF_001.tb_providencia 
    ( 
     cod_encaminhamento ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
CREATE INDEX SCH_PDOF_001.idx_providencia_usu ON SCH_PDOF_001.tb_providencia 
    ( 
     cod_usuario ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
GRANT SELECT, INSERT
    ON SCH_PDOF_001.tb_providencia TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( des_providencia_situacao ) 
    ON SCH_PDOF_001.tb_providencia TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( dat_providencia_conclusao ) 
    ON SCH_PDOF_001.tb_providencia TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( des_providencia_resultado ) 
    ON SCH_PDOF_001.tb_providencia TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( val_providencia_custo ) 
    ON SCH_PDOF_001.tb_providencia TO RL_PDOF_GESTOR 
;


GRANT UPDATE ( des_providencia_observacao ) 
    ON SCH_PDOF_001.tb_providencia TO RL_PDOF_GESTOR 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_providencia TO RL_PDOF_SUPORTE 
;

ALTER TABLE SCH_PDOF_001.tb_providencia 
    ADD CONSTRAINT ck_providencia_period 
    CHECK (dat_providencia_conclusao IS NULL OR dat_providencia_conclusao >= dat_providencia_inicio)
;


ALTER TABLE SCH_PDOF_001.tb_providencia 
    ADD CONSTRAINT ck_providencia_result 
    CHECK (des_providencia_situacao <> 'CONCLUIDA' OR (dat_providencia_conclusao IS NOT NULL AND des_providencia_resultado IS NOT NULL))
;


ALTER TABLE SCH_PDOF_001.tb_providencia 
    ADD CONSTRAINT ck_providencia_situ 
    CHECK (des_providencia_situacao IN ('PLANEJADA','EM_EXECUCAO','CONCLUIDA','CANCELADA'))
;
ALTER TABLE SCH_PDOF_001.tb_providencia 
    ADD CONSTRAINT pk_providencia PRIMARY KEY ( cod_providencia ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_status_ocorrencia 
    ( 
     cod_status       NUMBER (3) 
         CONSTRAINT nn_stat_cod NOT NULL , 
     sig_status       VARCHAR2 (20) 
         CONSTRAINT nn_stat_sig NOT NULL , 
     nom_status       VARCHAR2 (40) 
         CONSTRAINT nn_stat_nom NOT NULL , 
     des_status       VARCHAR2 (255) 
         CONSTRAINT nn_stat_des NOT NULL , 
     num_status_ordem NUMBER (2) 
         CONSTRAINT nn_stat_num_ordem NOT NULL , 
     ind_status_final CHAR (1) DEFAULT 'N' 
         CONSTRAINT nn_stat_ind_final NOT NULL 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_status_ocorrencia 
    ADD CONSTRAINT ck_status_ocorr_sigla 
    CHECK (sig_status IN ('EM_ANALISE', 'EM_ATENDIMENTO', 'ENCAMINHADA', 'REGISTRADA', 'REJEITADA', 'RESOLVIDA')) 
;

ALTER TABLE SCH_PDOF_001.tb_status_ocorrencia 
    ADD CONSTRAINT ck_status_ocorr_ordem 
    CHECK (num_status_ordem BETWEEN 1 AND 99) 
;

ALTER TABLE SCH_PDOF_001.tb_status_ocorrencia 
    ADD CONSTRAINT ck_status_ocorr_final 
    CHECK (ind_status_final IN ('N', 'S')) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_status_ocorrencia IS 'Estados do ciclo de vida de uma ocorrencia.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_status_ocorrencia.ind_status_final IS 'S = estado terminal (Resolvida ou Rejeitada).' 
;
GRANT INSERT, UPDATE
    ON SCH_PDOF_001.tb_status_ocorrencia TO RL_PDOF_ADMIN 
;
GRANT SELECT
    ON SCH_PDOF_001.tb_status_ocorrencia TO RL_PDOF_CONSULTA 
;

ALTER TABLE SCH_PDOF_001.tb_status_ocorrencia 
    ADD CONSTRAINT ck_status_ocorr_terminal 
    CHECK ((sig_status IN ('RESOLVIDA','REJEITADA') AND ind_status_final = 'S') OR (sig_status NOT IN ('RESOLVIDA','REJEITADA') AND ind_status_final = 'N'))
;
ALTER TABLE SCH_PDOF_001.tb_status_ocorrencia 
    ADD CONSTRAINT pk_status_ocorrencia PRIMARY KEY ( cod_status ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_status_ocorrencia 
    ADD CONSTRAINT uk_status_ocorr_ordem UNIQUE ( num_status_ordem ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_status_ocorrencia 
    ADD CONSTRAINT uk_status_ocorr_sigla UNIQUE ( sig_status ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

CREATE TABLE SCH_PDOF_001.tb_usuario 
    ( 
     cod_usuario                  NUMBER (12) 
         CONSTRAINT nn_usu_cod NOT NULL , 
     cod_perfil                   NUMBER (3) 
         CONSTRAINT nn_usu_cod_perfil NOT NULL , 
     nom_usuario                  VARCHAR2 (120) 
         CONSTRAINT nn_usu_nom NOT NULL , 
     des_usuario_email            VARCHAR2 (150) 
         CONSTRAINT nn_usu_des_email NOT NULL , 
     nom_usuario_login            VARCHAR2 (30) 
         CONSTRAINT nn_usu_nom_login NOT NULL , 
     num_usuario_cpf              CHAR (11) , 
     num_usuario_telefone         VARCHAR2 (15) , 
     dat_usuario_nascimento       DATE , 
     ind_usuario_pcd              CHAR (1) DEFAULT 'N' 
         CONSTRAINT nn_usu_ind_pcd NOT NULL , 
     des_usuario_tipo_deficiencia VARCHAR2 (15) , 
     des_usuario_situacao         VARCHAR2 (15) DEFAULT 'ATIVO' 
         CONSTRAINT nn_usu_des_situacao NOT NULL , 
     dat_usuario_cadastro         TIMESTAMP DEFAULT SYSTIMESTAMP 
         CONSTRAINT nn_usu_dat_cadastro NOT NULL 
    ) 
    TABLESPACE TBS_PDOF_DADOS 
    LOGGING 
;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_email 
    CHECK (REGEXP_LIKE(des_usuario_email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')) 
;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_cpf 
    CHECK (REGEXP_LIKE(num_usuario_cpf, '^[0-9]{11}$')) 
;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_telefone 
    CHECK (REGEXP_LIKE(num_usuario_telefone, '^[0-9]{10,11}$')) 
;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_nasc 
    CHECK (dat_usuario_nascimento > DATE '1900-01-01') 
;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_pcd 
    CHECK (ind_usuario_pcd IN ('N', 'S')) 
;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_tipo_defic 
    CHECK (des_usuario_tipo_deficiencia IN ('AUDITIVA', 'FISICA', 'INTELECTUAL', 'MENTAL', 'MULTIPLA', 'VISUAL')) 
;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_situacao 
    CHECK (des_usuario_situacao IN ('ATIVO', 'BLOQUEADO', 'INATIVO')) 
;

COMMENT ON TABLE SCH_PDOF_001.tb_usuario IS 'Pessoa cadastrada na plataforma: cidadao, gestor municipal ou administrador. Cada pessoa possui uma conta Oracle propria, cujo nome fica em nom_usuario_login. A lotacao do gestor fica em tb_gestor_orgao.'
;

COMMENT ON COLUMN SCH_PDOF_001.tb_usuario.des_usuario_email IS 'Contato principal. Armazenado sempre em minusculas (ck_usuario_email_lw) para garantir a unicidade real do e-mail.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_usuario.nom_usuario_login IS 'Nome da conta Oracle da pessoa, igual ao valor de USER na sessao dela. Liga a sessao do banco a linha de tb_usuario. A senha e a da conta Oracle (regida pelo profile) e nao e gravada em tabela.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_usuario.num_usuario_cpf IS 'Opcional para o cidadao (minimizacao de dados, LGPD); obrigatorio para o gestor (tg_usuario_biu).' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_usuario.num_usuario_telefone IS 'Opcional: o e-mail e o contato principal.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_usuario.dat_usuario_nascimento IS 'Opcional: dado demografico nao necessario ao registro.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_usuario.ind_usuario_pcd IS 'Autodeclaracao de deficiencia (S/N), informada pelo proprio usuario. Dado pessoal sensivel (LGPD, art. 5, II): nao aparece em nenhuma visao publica e o gestor nao tem acesso a tb_usuario.' 
;

COMMENT ON COLUMN SCH_PDOF_001.tb_usuario.des_usuario_tipo_deficiencia IS 'Nulo somente quando ind_usuario_pcd = N; obrigatorio quando S (ck_usuario_pcd_tipo). Valores conforme a LBI, art. 2.' 
;
CREATE INDEX SCH_PDOF_001.idx_usuario_perfil ON SCH_PDOF_001.tb_usuario 
    ( 
     cod_perfil ASC 
    ) 
    TABLESPACE TBS_PDOF_INDICES 
;
GRANT SELECT, INSERT
    ON SCH_PDOF_001.tb_usuario TO RL_PDOF_ADMIN 
;


GRANT UPDATE ( cod_perfil ) 
    ON SCH_PDOF_001.tb_usuario TO RL_PDOF_ADMIN 
;


GRANT UPDATE ( nom_usuario ) 
    ON SCH_PDOF_001.tb_usuario TO RL_PDOF_ADMIN 
;


GRANT UPDATE ( des_usuario_email ) 
    ON SCH_PDOF_001.tb_usuario TO RL_PDOF_ADMIN 
;


GRANT UPDATE ( num_usuario_cpf ) 
    ON SCH_PDOF_001.tb_usuario TO RL_PDOF_ADMIN 
;


GRANT UPDATE ( num_usuario_telefone ) 
    ON SCH_PDOF_001.tb_usuario TO RL_PDOF_ADMIN 
;


GRANT UPDATE ( des_usuario_situacao ) 
    ON SCH_PDOF_001.tb_usuario TO RL_PDOF_ADMIN 
;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_email_lw 
    CHECK (des_usuario_email = LOWER(des_usuario_email))
;


ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_login 
    CHECK (REGEXP_LIKE(nom_usuario_login, '^[A-Z][A-Z0-9_]{0,29}$'))
;


ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT ck_usuario_pcd_tipo 
    CHECK ((ind_usuario_pcd = 'S' AND des_usuario_tipo_deficiencia IS NOT NULL) OR (ind_usuario_pcd = 'N' AND des_usuario_tipo_deficiencia IS NULL))
;
ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT pk_usuario PRIMARY KEY ( cod_usuario ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT uk_usuario_cpf UNIQUE ( num_usuario_cpf ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT uk_usuario_email UNIQUE ( des_usuario_email ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT uk_usuario_login UNIQUE ( nom_usuario_login ) 
    USING INDEX TABLESPACE TBS_PDOF_INDICES 
    ;

ALTER TABLE SCH_PDOF_001.tb_apoio_ocorrencia 
    ADD CONSTRAINT fk_apoio_ocorrencia FOREIGN KEY 
    ( 
     cod_ocorrencia
    ) 
    REFERENCES SCH_PDOF_001.tb_ocorrencia 
    ( 
     cod_ocorrencia
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_apoio_ocorrencia 
    ADD CONSTRAINT fk_apoio_usuario FOREIGN KEY 
    ( 
     cod_usuario
    ) 
    REFERENCES SCH_PDOF_001.tb_usuario 
    ( 
     cod_usuario
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_encaminhamento 
    ADD CONSTRAINT fk_encaminhamento_ocorr FOREIGN KEY 
    ( 
     cod_ocorrencia
    ) 
    REFERENCES SCH_PDOF_001.tb_ocorrencia 
    ( 
     cod_ocorrencia
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_encaminhamento 
    ADD CONSTRAINT fk_encaminhamento_orgao FOREIGN KEY 
    ( 
     cod_orgao
    ) 
    REFERENCES SCH_PDOF_001.tb_orgao 
    ( 
     cod_orgao
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_encaminhamento 
    ADD CONSTRAINT fk_encaminhamento_usu FOREIGN KEY 
    ( 
     cod_usuario
    ) 
    REFERENCES SCH_PDOF_001.tb_usuario 
    ( 
     cod_usuario
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_evidencia 
    ADD CONSTRAINT fk_evidencia_ocorr FOREIGN KEY 
    ( 
     cod_ocorrencia
    ) 
    REFERENCES SCH_PDOF_001.tb_ocorrencia 
    ( 
     cod_ocorrencia
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_evidencia 
    ADD CONSTRAINT fk_evidencia_provid FOREIGN KEY 
    ( 
     cod_providencia
    ) 
    REFERENCES SCH_PDOF_001.tb_providencia 
    ( 
     cod_providencia
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_evidencia 
    ADD CONSTRAINT fk_evidencia_usuario FOREIGN KEY 
    ( 
     cod_usuario
    ) 
    REFERENCES SCH_PDOF_001.tb_usuario 
    ( 
     cod_usuario
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_gestor_orgao 
    ADD CONSTRAINT fk_gestor_orgao_orgao FOREIGN KEY 
    ( 
     cod_orgao
    ) 
    REFERENCES SCH_PDOF_001.tb_orgao 
    ( 
     cod_orgao
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_gestor_orgao 
    ADD CONSTRAINT fk_gestor_orgao_usuario FOREIGN KEY 
    ( 
     cod_usuario
    ) 
    REFERENCES SCH_PDOF_001.tb_usuario 
    ( 
     cod_usuario
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_historico_status 
    ADD CONSTRAINT fk_historico_ocorrencia FOREIGN KEY 
    ( 
     cod_ocorrencia
    ) 
    REFERENCES SCH_PDOF_001.tb_ocorrencia 
    ( 
     cod_ocorrencia
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_historico_status 
    ADD CONSTRAINT fk_historico_status_ant FOREIGN KEY 
    ( 
     cod_status_anterior
    ) 
    REFERENCES SCH_PDOF_001.tb_status_ocorrencia 
    ( 
     cod_status
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_historico_status 
    ADD CONSTRAINT fk_historico_status_novo FOREIGN KEY 
    ( 
     cod_status_novo
    ) 
    REFERENCES SCH_PDOF_001.tb_status_ocorrencia 
    ( 
     cod_status
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_historico_status 
    ADD CONSTRAINT fk_historico_usuario FOREIGN KEY 
    ( 
     cod_usuario
    ) 
    REFERENCES SCH_PDOF_001.tb_usuario 
    ( 
     cod_usuario
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT fk_ocorrencia_categoria FOREIGN KEY 
    ( 
     cod_categoria
    ) 
    REFERENCES SCH_PDOF_001.tb_categoria_barreira 
    ( 
     cod_categoria
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT fk_ocorrencia_localiz FOREIGN KEY 
    ( 
     cod_localizacao
    ) 
    REFERENCES SCH_PDOF_001.tb_localizacao 
    ( 
     cod_localizacao
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT fk_ocorrencia_status FOREIGN KEY 
    ( 
     cod_status_atual
    ) 
    REFERENCES SCH_PDOF_001.tb_status_ocorrencia 
    ( 
     cod_status
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_ocorrencia 
    ADD CONSTRAINT fk_ocorrencia_usuario FOREIGN KEY 
    ( 
     cod_usuario
    ) 
    REFERENCES SCH_PDOF_001.tb_usuario 
    ( 
     cod_usuario
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_providencia 
    ADD CONSTRAINT fk_providencia_encam FOREIGN KEY 
    ( 
     cod_encaminhamento
    ) 
    REFERENCES SCH_PDOF_001.tb_encaminhamento 
    ( 
     cod_encaminhamento
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_providencia 
    ADD CONSTRAINT fk_providencia_usu FOREIGN KEY 
    ( 
     cod_usuario
    ) 
    REFERENCES SCH_PDOF_001.tb_usuario 
    ( 
     cod_usuario
    ) 
    NOT DEFERRABLE 
;

ALTER TABLE SCH_PDOF_001.tb_usuario 
    ADD CONSTRAINT fk_usuario_perfil FOREIGN KEY 
    ( 
     cod_perfil
    ) 
    REFERENCES SCH_PDOF_001.tb_perfil 
    ( 
     cod_perfil
    ) 
    NOT DEFERRABLE 
;

CREATE OR REPLACE VIEW SCH_PDOF_001.vw_historico_ocorrencia ( cod_historico, cod_ocorrencia, num_ocorrencia_protocolo, dat_historico_alteracao, cod_status_anterior, cod_status_novo, nom_status, ind_status_final ) AS
SELECT h.cod_historico,
       h.cod_ocorrencia,
       o.num_ocorrencia_protocolo,
       h.dat_historico_alteracao,
       h.cod_status_anterior,
       h.cod_status_novo,
       sn.nom_status,
       sn.ind_status_final
  FROM SCH_PDOF_001.tb_historico_status  h
  JOIN SCH_PDOF_001.tb_ocorrencia        o  ON o.cod_ocorrencia = h.cod_ocorrencia
  JOIN SCH_PDOF_001.tb_status_ocorrencia sn ON sn.cod_status    = h.cod_status_novo 
    WITH READ ONLY
;


COMMENT ON TABLE SCH_PDOF_001.vw_historico_ocorrencia IS 'Linha do tempo publica da ocorrencia: transicoes de status e datas, sem identificar o gestor responsavel.'
;


GRANT SELECT 
ON SCH_PDOF_001.vw_historico_ocorrencia TO RL_PDOF_CONSULTA 
;

CREATE OR REPLACE VIEW SCH_PDOF_001.vw_meu_cadastro ( nom_usuario, des_usuario_email, num_usuario_telefone, dat_usuario_nascimento, ind_usuario_pcd, des_usuario_tipo_deficiencia, des_usuario_situacao, dat_usuario_cadastro ) AS
SELECT u.nom_usuario,
       u.des_usuario_email,
       u.num_usuario_telefone,
       u.dat_usuario_nascimento,
       u.ind_usuario_pcd,
       u.des_usuario_tipo_deficiencia,
       u.des_usuario_situacao,
       u.dat_usuario_cadastro
  FROM SCH_PDOF_001.tb_usuario u
 WHERE u.nom_usuario_login = USER 
    WITH CHECK OPTION CONSTRAINT ck_vw_meu_cadastro
;


COMMENT ON TABLE SCH_PDOF_001.vw_meu_cadastro IS 'Dados da pessoa conectada (nom_usuario_login = USER). O cidadao atualiza nome, telefone, nascimento e a autodeclaracao de deficiencia por esta visao, sem acesso a tb_usuario.'
;


GRANT SELECT 
ON SCH_PDOF_001.vw_meu_cadastro TO RL_PDOF_CIDADAO 
;

CREATE OR REPLACE VIEW SCH_PDOF_001.vw_minhas_ocorrencias ( cod_ocorrencia, num_ocorrencia_protocolo, nom_ocorrencia_titulo, num_ocorrencia_severidade, ind_ocorrencia_anonima, dat_ocorrencia_registro, nom_categoria, nom_status, ind_status_final, nom_localizacao_bairro, nom_localizacao_cidade ) AS
SELECT o.cod_ocorrencia,
       o.num_ocorrencia_protocolo,
       o.nom_ocorrencia_titulo,
       o.num_ocorrencia_severidade,
       o.ind_ocorrencia_anonima,
       o.dat_ocorrencia_registro,
       c.nom_categoria,
       st.nom_status,
       st.ind_status_final,
       l.nom_localizacao_bairro,
       l.nom_localizacao_cidade
  FROM SCH_PDOF_001.tb_ocorrencia         o
  JOIN SCH_PDOF_001.tb_usuario            u  ON u.cod_usuario     = o.cod_usuario
  JOIN SCH_PDOF_001.tb_categoria_barreira c  ON c.cod_categoria   = o.cod_categoria
  JOIN SCH_PDOF_001.tb_status_ocorrencia  st ON st.cod_status     = o.cod_status_atual
  JOIN SCH_PDOF_001.tb_localizacao        l  ON l.cod_localizacao = o.cod_localizacao
 WHERE u.nom_usuario_login = USER 
    WITH READ ONLY
;


COMMENT ON TABLE SCH_PDOF_001.vw_minhas_ocorrencias IS 'Painel Minhas ocorrencias. Retorna somente as ocorrencias cujo autor e a conta conectada (nom_usuario_login = USER).'
;


GRANT SELECT 
ON SCH_PDOF_001.vw_minhas_ocorrencias TO RL_PDOF_CIDADAO 
;

CREATE OR REPLACE VIEW SCH_PDOF_001.vw_ocorrencia_completa ( cod_ocorrencia, num_ocorrencia_protocolo, nom_ocorrencia_titulo, des_ocorrencia, num_ocorrencia_severidade, ind_ocorrencia_anonima, dat_ocorrencia_registro, cod_categoria, nom_categoria, sig_categoria, cod_status, nom_status, sig_status, num_status_ordem, ind_status_final, des_localizacao_logradouro, num_localizacao_numero, nom_localizacao_bairro, nom_localizacao_cidade, sig_localizacao_uf, des_localizacao_referencia, num_localizacao_latitude, num_localizacao_longitude ) AS
SELECT o.cod_ocorrencia,
       o.num_ocorrencia_protocolo,
       o.nom_ocorrencia_titulo,
       o.des_ocorrencia,
       o.num_ocorrencia_severidade,
       o.ind_ocorrencia_anonima,
       o.dat_ocorrencia_registro,
       c.cod_categoria,
       c.nom_categoria,
       c.sig_categoria,
       st.cod_status,
       st.nom_status,
       st.sig_status,
       st.num_status_ordem,
       st.ind_status_final,
       l.des_localizacao_logradouro,
       l.num_localizacao_numero,
       l.nom_localizacao_bairro,
       l.nom_localizacao_cidade,
       l.sig_localizacao_uf,
       l.des_localizacao_referencia,
       l.num_localizacao_latitude,
       l.num_localizacao_longitude
  FROM SCH_PDOF_001.tb_ocorrencia         o
  JOIN SCH_PDOF_001.tb_categoria_barreira c  ON c.cod_categoria   = o.cod_categoria
  JOIN SCH_PDOF_001.tb_status_ocorrencia  st ON st.cod_status     = o.cod_status_atual
  JOIN SCH_PDOF_001.tb_localizacao        l  ON l.cod_localizacao = o.cod_localizacao 
    WITH READ ONLY
;


COMMENT ON TABLE SCH_PDOF_001.vw_ocorrencia_completa IS 'Consulta mais frequente do sistema, usada no mapa e nas listagens publicas. Concentra as tres juncoes em um unico ponto e nao se liga a tabela USUARIO, sem expor a identidade do autor.'
;


GRANT SELECT 
ON SCH_PDOF_001.vw_ocorrencia_completa TO RL_PDOF_CONSULTA 
;

CREATE OR REPLACE VIEW SCH_PDOF_001.vw_ocorrencias_pendentes ( cod_ocorrencia, num_ocorrencia_protocolo, nom_ocorrencia_titulo, des_ocorrencia, num_ocorrencia_severidade, dat_ocorrencia_registro, cod_categoria, nom_categoria, cod_status, nom_status, num_status_ordem, des_localizacao_logradouro, num_localizacao_numero, nom_localizacao_bairro, nom_localizacao_cidade, sig_localizacao_uf, num_localizacao_latitude, num_localizacao_longitude ) AS
SELECT o.cod_ocorrencia,
       o.num_ocorrencia_protocolo,
       o.nom_ocorrencia_titulo,
       o.des_ocorrencia,
       o.num_ocorrencia_severidade,
       o.dat_ocorrencia_registro,
       c.cod_categoria,
       c.nom_categoria,
       st.cod_status,
       st.nom_status,
       st.num_status_ordem,
       l.des_localizacao_logradouro,
       l.num_localizacao_numero,
       l.nom_localizacao_bairro,
       l.nom_localizacao_cidade,
       l.sig_localizacao_uf,
       l.num_localizacao_latitude,
       l.num_localizacao_longitude
  FROM SCH_PDOF_001.tb_ocorrencia         o
  JOIN SCH_PDOF_001.tb_categoria_barreira c  ON c.cod_categoria   = o.cod_categoria
  JOIN SCH_PDOF_001.tb_status_ocorrencia  st ON st.cod_status     = o.cod_status_atual
  JOIN SCH_PDOF_001.tb_localizacao        l  ON l.cod_localizacao = o.cod_localizacao
 WHERE st.ind_status_final = 'N'
 ORDER BY o.num_ocorrencia_severidade DESC,
          o.dat_ocorrencia_registro ASC,
          o.cod_ocorrencia ASC 
    WITH READ ONLY
;


COMMENT ON TABLE SCH_PDOF_001.vw_ocorrencias_pendentes IS 'Fila de atendimento do gestor. O criterio do que esta em aberto e definido uma vez so, no banco: prioriza severidade decrescente e data crescente.'
;


GRANT SELECT 
ON SCH_PDOF_001.vw_ocorrencias_pendentes TO RL_PDOF_CONSULTA 
;

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_apoio_bi 
    BEFORE INSERT ON SCH_PDOF_001.tb_apoio_ocorrencia 
    FOR EACH ROW 
DECLARE
    v_usuario SCH_PDOF_001.tb_usuario.cod_usuario%TYPE;
BEGIN
    SELECT cod_usuario INTO v_usuario
      FROM SCH_PDOF_001.tb_usuario
     WHERE nom_usuario_login = USER;
    :NEW.cod_usuario := v_usuario;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        NULL;  -- conta administrativa: mantem o usuario informado
END; 
/

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_encaminhamento_biu 
    BEFORE INSERT OR UPDATE OF cod_ocorrencia ON SCH_PDOF_001.tb_encaminhamento 
    FOR EACH ROW 
DECLARE
    v_usuario SCH_PDOF_001.tb_usuario.cod_usuario%TYPE;
BEGIN
    IF INSERTING THEN
        BEGIN
            SELECT cod_usuario INTO v_usuario
              FROM SCH_PDOF_001.tb_usuario
             WHERE nom_usuario_login = USER;
            :NEW.cod_usuario := v_usuario;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                NULL;  -- conta administrativa: mantem o responsavel informado
        END;
    ELSIF :OLD.cod_ocorrencia <> :NEW.cod_ocorrencia THEN
        RAISE_APPLICATION_ERROR(-20028,
            'Nao e permitido transferir um encaminhamento para outra ocorrencia.');
    END IF;
END; 
/

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_evidencia_biu 
    BEFORE INSERT OR UPDATE OF cod_ocorrencia, cod_providencia ON SCH_PDOF_001.tb_evidencia 
    FOR EACH ROW 
DECLARE
    v_usuario    SCH_PDOF_001.tb_usuario.cod_usuario%TYPE;
    v_perfil     SCH_PDOF_001.tb_perfil.sig_perfil%TYPE;
    v_ocorrencia SCH_PDOF_001.tb_ocorrencia.cod_ocorrencia%TYPE;
    v_qtd        NUMBER;
BEGIN
    IF INSERTING THEN
        BEGIN
            SELECT u.cod_usuario, p.sig_perfil INTO v_usuario, v_perfil
              FROM SCH_PDOF_001.tb_usuario u
              JOIN SCH_PDOF_001.tb_perfil  p ON p.cod_perfil = u.cod_perfil
             WHERE u.nom_usuario_login = USER;
            :NEW.cod_usuario := v_usuario;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                v_perfil := NULL;  -- conta administrativa: mantem o autor informado
        END;
        IF v_perfil = 'CIDADAO' THEN
            IF :NEW.cod_providencia IS NOT NULL THEN
                RAISE_APPLICATION_ERROR(-20037,
                    'O cidadao envia apenas evidencias do problema, sem providencia.');
            END IF;
            SELECT COUNT(*) INTO v_qtd
              FROM SCH_PDOF_001.tb_ocorrencia
             WHERE cod_ocorrencia = :NEW.cod_ocorrencia
               AND cod_usuario = v_usuario;
            IF v_qtd = 0 THEN
                RAISE_APPLICATION_ERROR(-20036,
                    'O cidadao so pode enviar evidencias das proprias ocorrencias.');
            END IF;
        END IF;
    END IF;
    IF :NEW.cod_providencia IS NOT NULL THEN
        BEGIN
            SELECT e.cod_ocorrencia INTO v_ocorrencia
              FROM SCH_PDOF_001.tb_providencia    p
              JOIN SCH_PDOF_001.tb_encaminhamento e ON e.cod_encaminhamento = p.cod_encaminhamento
             WHERE p.cod_providencia = :NEW.cod_providencia;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(-20035, 'Providencia da evidencia nao cadastrada.');
        END;
        IF v_ocorrencia <> :NEW.cod_ocorrencia THEN
            RAISE_APPLICATION_ERROR(-20026,
                'A providencia da evidencia deve pertencer a mesma ocorrencia.');
        END IF;
    END IF;
END; 
/

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_gestor_orgao_biu 
    BEFORE INSERT OR UPDATE OF cod_usuario ON SCH_PDOF_001.tb_gestor_orgao 
    FOR EACH ROW 
DECLARE
    v_perfil SCH_PDOF_001.tb_perfil.sig_perfil%TYPE;
BEGIN
    SELECT p.sig_perfil INTO v_perfil
      FROM SCH_PDOF_001.tb_usuario u
      JOIN SCH_PDOF_001.tb_perfil  p ON p.cod_perfil = u.cod_perfil
     WHERE u.cod_usuario = :NEW.cod_usuario;
    IF v_perfil <> 'GESTOR' THEN
        RAISE_APPLICATION_ERROR(-20032,
            'Somente usuarios de perfil GESTOR podem ser vinculados a um orgao.');
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20033, 'Usuario do vinculo nao cadastrado.');
END; 
/

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_historico_bud 
    BEFORE DELETE OR UPDATE ON SCH_PDOF_001.tb_historico_status 
BEGIN
    RAISE_APPLICATION_ERROR(-20001,
        'O historico e imutavel: UPDATE e DELETE nao sao permitidos.');
END; 
/

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_ocorrencia_aiu 
    AFTER INSERT OR UPDATE OF cod_status_atual ON SCH_PDOF_001.tb_ocorrencia 
    FOR EACH ROW 
DECLARE
    v_usuario  SCH_PDOF_001.tb_usuario.cod_usuario%TYPE;
    v_perfil   SCH_PDOF_001.tb_perfil.sig_perfil%TYPE;
    v_situacao SCH_PDOF_001.tb_usuario.des_usuario_situacao%TYPE;
    v_vinculos NUMBER;
BEGIN
    IF INSERTING THEN
        v_usuario := :NEW.cod_usuario;
    ELSIF :OLD.cod_status_atual = :NEW.cod_status_atual THEN
        RETURN;
    ELSE
        BEGIN
            SELECT u.cod_usuario, p.sig_perfil, u.des_usuario_situacao
              INTO v_usuario, v_perfil, v_situacao
              FROM SCH_PDOF_001.tb_usuario u
              JOIN SCH_PDOF_001.tb_perfil  p ON p.cod_perfil = u.cod_perfil
             WHERE u.nom_usuario_login = USER;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(-20024,
                    'A conta conectada nao pertence a um usuario cadastrado em tb_usuario.');
        END;
        IF v_perfil NOT IN ('GESTOR', 'ADMIN') OR v_situacao <> 'ATIVO' THEN
            RAISE_APPLICATION_ERROR(-20025, 'Alteracao de status exige gestor/admin ativo.');
        END IF;
        IF v_perfil = 'GESTOR' THEN
            SELECT COUNT(*) INTO v_vinculos
              FROM SCH_PDOF_001.tb_gestor_orgao
             WHERE cod_usuario = v_usuario
               AND dat_gestor_orgao_inicio <= SYSDATE
               AND (dat_gestor_orgao_fim IS NULL OR dat_gestor_orgao_fim >= TRUNC(SYSDATE));
            IF v_vinculos = 0 THEN
                RAISE_APPLICATION_ERROR(-20034,
                    'Gestor sem lotacao vigente em orgao nao pode alterar status.');
            END IF;
        END IF;
    END IF;

    INSERT INTO SCH_PDOF_001.tb_historico_status
        (cod_historico, cod_ocorrencia, cod_status_anterior, cod_status_novo,
         cod_usuario, dat_historico_alteracao, des_historico_observacao)
    VALUES
        (SCH_PDOF_001.seq_historico_status.NEXTVAL, :NEW.cod_ocorrencia,
         :OLD.cod_status_atual, :NEW.cod_status_atual, v_usuario,
         SYSTIMESTAMP, 'Registro automatico da inclusao ou alteracao de status.');
END; 
/

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_ocorrencia_bi 
    BEFORE INSERT ON SCH_PDOF_001.tb_ocorrencia 
    FOR EACH ROW 
DECLARE
    v_usuario    SCH_PDOF_001.tb_usuario.cod_usuario%TYPE;
    v_status     SCH_PDOF_001.tb_status_ocorrencia.cod_status%TYPE;
    v_sequencial NUMBER(12);
BEGIN
    BEGIN
        SELECT cod_usuario INTO v_usuario
          FROM SCH_PDOF_001.tb_usuario
         WHERE nom_usuario_login = USER;
        :NEW.cod_usuario := v_usuario;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            NULL;  -- conta administrativa: mantem o autor informado no INSERT
    END;
    SELECT cod_status INTO v_status
      FROM SCH_PDOF_001.tb_status_ocorrencia
     WHERE sig_status = 'REGISTRADA';
    :NEW.cod_status_atual := v_status;
    IF :NEW.cod_ocorrencia IS NULL THEN
        :NEW.cod_ocorrencia := SCH_PDOF_001.seq_ocorrencia.NEXTVAL;
    END IF;
    IF :NEW.dat_ocorrencia_registro IS NULL THEN
        :NEW.dat_ocorrencia_registro := SYSTIMESTAMP;
    END IF;
    IF :NEW.num_ocorrencia_protocolo IS NULL THEN
        v_sequencial := SCH_PDOF_001.seq_protocolo.NEXTVAL;
        :NEW.num_ocorrencia_protocolo := 'PDOF-'
            || TO_CHAR(:NEW.dat_ocorrencia_registro, 'YYYY')
            || '-' || TO_CHAR(v_sequencial, 'FM000000000000');
    END IF;
END; 
/

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_perfil_bu 
    BEFORE UPDATE OF sig_perfil ON SCH_PDOF_001.tb_perfil 
    FOR EACH ROW 
BEGIN
    IF :OLD.sig_perfil <> :NEW.sig_perfil THEN
        RAISE_APPLICATION_ERROR(-20022, 'A sigla tecnica de um perfil e imutavel.');
    END IF;
END; 
/

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_providencia_biu 
    BEFORE INSERT OR UPDATE OF cod_encaminhamento ON SCH_PDOF_001.tb_providencia 
    FOR EACH ROW 
DECLARE
    v_usuario SCH_PDOF_001.tb_usuario.cod_usuario%TYPE;
BEGIN
    IF INSERTING THEN
        BEGIN
            SELECT cod_usuario INTO v_usuario
              FROM SCH_PDOF_001.tb_usuario
             WHERE nom_usuario_login = USER;
            :NEW.cod_usuario := v_usuario;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                NULL;  -- conta administrativa: mantem o responsavel informado
        END;
    ELSIF :OLD.cod_encaminhamento <> :NEW.cod_encaminhamento THEN
        RAISE_APPLICATION_ERROR(-20027,
            'Nao e permitido transferir uma providencia para outro encaminhamento.');
    END IF;
END; 
/

CREATE OR REPLACE TRIGGER SCH_PDOF_001.tg_usuario_biu 
    BEFORE INSERT OR UPDATE OF cod_perfil, num_usuario_cpf ON SCH_PDOF_001.tb_usuario 
    FOR EACH ROW 
DECLARE
    v_perfil   SCH_PDOF_001.tb_perfil.sig_perfil%TYPE;
    v_vinculos NUMBER;
BEGIN
    SELECT sig_perfil INTO v_perfil
      FROM SCH_PDOF_001.tb_perfil
     WHERE cod_perfil = :NEW.cod_perfil;
    IF v_perfil = 'GESTOR' AND :NEW.num_usuario_cpf IS NULL THEN
        RAISE_APPLICATION_ERROR(-20020, 'Gestor deve possuir CPF.');
    END IF;
    IF UPDATING AND v_perfil <> 'GESTOR' THEN
        SELECT COUNT(*) INTO v_vinculos
          FROM SCH_PDOF_001.tb_gestor_orgao
         WHERE cod_usuario = :NEW.cod_usuario
           AND (dat_gestor_orgao_fim IS NULL OR dat_gestor_orgao_fim >= TRUNC(SYSDATE));
        IF v_vinculos > 0 THEN
            RAISE_APPLICATION_ERROR(-20021,
                'Encerre as lotacoes vigentes do gestor antes de alterar o perfil.');
        END IF;
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20019, 'Perfil informado nao cadastrado.');
END; 
/



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            13
-- CREATE INDEX                            21
-- ALTER TABLE                             91
-- CREATE VIEW                              5
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                          10
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              5
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                         13
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        2
-- CREATE USER                              8
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
