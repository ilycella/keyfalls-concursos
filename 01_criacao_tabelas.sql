DROP DATABASE IF EXISTS keyfalls_concursos;
CREATE DATABASE keyfalls_concursos;
USE keyfalls_concursos;

CREATE TABLE concursos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    abrangencia VARCHAR(50) NOT NULL,
    data_inicio_inscricao DATETIME NOT NULL,
    data_fim_inscricao DATETIME NOT NULL,
    data_prova DATE NOT NULL,
    data_publicacao_gabarito DATETIME,
    data_resultado_final DATETIME,
    status VARCHAR(50) NOT NULL DEFAULT 'ABERTO'
);

CREATE TABLE candidatos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    login VARCHAR(50) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    cep VARCHAR(10) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    regiao VARCHAR(100) NOT NULL,
    bairro VARCHAR(100) NOT NULL,
    logradouro VARCHAR(255) NOT NULL
);

CREATE TABLE locais_prova (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    regiao VARCHAR(100) NOT NULL,
    bairro VARCHAR(100) NOT NULL,
    endereco VARCHAR(255) NOT NULL
);

CREATE TABLE funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE cargos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    concurso_id INT NOT NULL,
    nome VARCHAR(150) NOT NULL,
    valor_taxa DECIMAL(10, 2) NOT NULL,
    quantidade_vagas INT NOT NULL,
    FOREIGN KEY (concurso_id) REFERENCES concursos(id) ON DELETE CASCADE
);

CREATE TABLE provas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cargo_id INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    peso DECIMAL(5, 2) NOT NULL,
    percentual_minimo DECIMAL(5, 2) NOT NULL DEFAULT 50.00,
    FOREIGN KEY (cargo_id) REFERENCES cargos(id) ON DELETE CASCADE
);

CREATE TABLE questoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prova_id INT NOT NULL,
    numero_questao INT NOT NULL,
    gabarito_oficial CHAR(1) NOT NULL,
    anulada BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (prova_id) REFERENCES provas(id) ON DELETE CASCADE
);

CREATE TABLE salas_prova (
    id INT AUTO_INCREMENT PRIMARY KEY,
    concurso_id INT NOT NULL,
    local_prova_id INT NOT NULL,
    cargo_id INT NOT NULL,
    fiscal_id INT NOT NULL,
    numero_sala VARCHAR(20) NOT NULL,
    capacidade INT NOT NULL,
    FOREIGN KEY (concurso_id) REFERENCES concursos(id),
    FOREIGN KEY (local_prova_id) REFERENCES locais_prova(id),
    FOREIGN KEY (cargo_id) REFERENCES cargos(id),
    FOREIGN KEY (fiscal_id) REFERENCES funcionarios(id)
);

CREATE TABLE inscricoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero_inscricao VARCHAR(30) NOT NULL UNIQUE,
    candidato_id INT NOT NULL,
    cargo_id INT NOT NULL,
    data_inscricao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'AGUARDANDO_PAGAMENTO',
    nota_final DECIMAL(10, 2) DEFAULT 0.00,
    percentual_total DECIMAL(5, 2) DEFAULT 0.00,
    classificado BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (candidato_id) REFERENCES candidatos(id),
    FOREIGN KEY (cargo_id) REFERENCES cargos(id)
);

CREATE TABLE alocacoes_sala (
    id INT AUTO_INCREMENT PRIMARY KEY,
    inscricao_id INT NOT NULL UNIQUE,
    sala_id INT NOT NULL,
    presente BOOLEAN DEFAULT FALSE,
    assinou_lista BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (inscricao_id) REFERENCES inscricoes(id) ON DELETE CASCADE,
    FOREIGN KEY (sala_id) REFERENCES salas_prova(id)
);

CREATE TABLE boletos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    inscricao_id INT NOT NULL UNIQUE,
    codigo_barras VARCHAR(100) NOT NULL UNIQUE,
    valor DECIMAL(10, 2) NOT NULL,
    data_vencimento DATE NOT NULL,
    data_pagamento DATETIME,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDENTE',
    FOREIGN KEY (inscricao_id) REFERENCES inscricoes(id) ON DELETE CASCADE
);

CREATE TABLE pedidos_isencao (
    id INT AUTO_INCREMENT PRIMARY KEY,
    inscricao_id INT NOT NULL UNIQUE,
    justificativa TEXT NOT NULL,
    data_solicitacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'EM_ANALISE',
    data_resultado DATETIME,
    email_aviso_enviado BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (inscricao_id) REFERENCES inscricoes(id) ON DELETE CASCADE
);

CREATE TABLE comunicacoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    candidato_id INT NOT NULL,
    concurso_id INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    mensagem TEXT NOT NULL,
    data_envio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    lida BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (candidato_id) REFERENCES candidatos(id) ON DELETE CASCADE,
    FOREIGN KEY (concurso_id) REFERENCES concursos(id) ON DELETE CASCADE
);

CREATE TABLE respostas_candidato (
    id INT AUTO_INCREMENT PRIMARY KEY,
    inscricao_id INT NOT NULL,
    questao_id INT NOT NULL,
    resposta_marcada CHAR(1),
    acertou BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (inscricao_id) REFERENCES inscricoes(id) ON DELETE CASCADE,
    FOREIGN KEY (questao_id) REFERENCES questoes(id) ON DELETE CASCADE
);

CREATE TABLE notas_prova (
    id INT AUTO_INCREMENT PRIMARY KEY,
    inscricao_id INT NOT NULL,
    prova_id INT NOT NULL,
    qtd_acertos INT DEFAULT 0,
    qtd_erros INT DEFAULT 0,
    percentual_acertos DECIMAL(5, 2) DEFAULT 0.00,
    nota_ponderada DECIMAL(10, 2) DEFAULT 0.00,
    atingiu_minimo BOOLEAN DEFAULT FALSE,
    UNIQUE KEY uk_inscricao_prova (inscricao_id, prova_id),
    FOREIGN KEY (inscricao_id) REFERENCES inscricoes(id) ON DELETE CASCADE,
    FOREIGN KEY (prova_id) REFERENCES provas(id) ON DELETE CASCADE
);

CREATE TABLE recursos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    inscricao_id INT NOT NULL,
    questao_id INT NOT NULL,
    justificativa TEXT NOT NULL,
    data_solicitacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDENTE',
    parecer_banca TEXT,
    data_julgamento DATETIME,
    FOREIGN KEY (inscricao_id) REFERENCES inscricoes(id) ON DELETE CASCADE,
    FOREIGN KEY (questao_id) REFERENCES questoes(id) ON DELETE CASCADE
);