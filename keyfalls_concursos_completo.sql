-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: keyfalls_concursos
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `alocacoes_sala`
--

DROP TABLE IF EXISTS `alocacoes_sala`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alocacoes_sala` (
  `id` int NOT NULL AUTO_INCREMENT,
  `inscricao_id` int NOT NULL,
  `sala_id` int NOT NULL,
  `presente` tinyint(1) DEFAULT '0',
  `assinou_lista` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `inscricao_id` (`inscricao_id`),
  KEY `sala_id` (`sala_id`),
  CONSTRAINT `alocacoes_sala_ibfk_1` FOREIGN KEY (`inscricao_id`) REFERENCES `inscricoes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `alocacoes_sala_ibfk_2` FOREIGN KEY (`sala_id`) REFERENCES `salas_prova` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alocacoes_sala`
--

LOCK TABLES `alocacoes_sala` WRITE;
/*!40000 ALTER TABLE `alocacoes_sala` DISABLE KEYS */;
INSERT INTO `alocacoes_sala` VALUES (1,1,1,1,1),(2,2,1,1,1);
/*!40000 ALTER TABLE `alocacoes_sala` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `boletos`
--

DROP TABLE IF EXISTS `boletos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boletos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `inscricao_id` int NOT NULL,
  `codigo_barras` varchar(100) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_vencimento` date NOT NULL,
  `data_pagamento` datetime DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'PENDENTE',
  PRIMARY KEY (`id`),
  UNIQUE KEY `inscricao_id` (`inscricao_id`),
  UNIQUE KEY `codigo_barras` (`codigo_barras`),
  CONSTRAINT `boletos_ibfk_1` FOREIGN KEY (`inscricao_id`) REFERENCES `inscricoes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boletos`
--

LOCK TABLES `boletos` WRITE;
/*!40000 ALTER TABLE `boletos` DISABLE KEYS */;
INSERT INTO `boletos` VALUES (1,1,'00190.00009.11111',120.00,'2026-04-01','2026-12-07 18:53:59','PAGO');
/*!40000 ALTER TABLE `boletos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `candidatos`
--

DROP TABLE IF EXISTS `candidatos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidatos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `login` varchar(50) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `cep` varchar(10) NOT NULL,
  `cidade` varchar(100) NOT NULL,
  `regiao` varchar(100) NOT NULL,
  `bairro` varchar(100) NOT NULL,
  `logradouro` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cpf` (`cpf`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `login` (`login`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidatos`
--

LOCK TABLES `candidatos` WRITE;
/*!40000 ALTER TABLE `candidatos` DISABLE KEYS */;
INSERT INTO `candidatos` VALUES (1,'Ana Silva','111.111.111-11','ana@email.com','(21) 99999-1111','anasilva','hash123','21800-000','Rio de Janeiro','Zona Oeste','Bangu','Rua Fonseca, 100'),(2,'Bruno Costa','222.222.222-22','bruno@email.com','(21) 99999-2222','brunocosta','hash456','21810-000','Rio de Janeiro','Zona Oeste','Bangu','Av. Santa Cruz, 500');
/*!40000 ALTER TABLE `candidatos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cargos`
--

DROP TABLE IF EXISTS `cargos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cargos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `concurso_id` int NOT NULL,
  `nome` varchar(150) NOT NULL,
  `valor_taxa` decimal(10,2) NOT NULL,
  `quantidade_vagas` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `concurso_id` (`concurso_id`),
  CONSTRAINT `cargos_ibfk_1` FOREIGN KEY (`concurso_id`) REFERENCES `concursos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cargos`
--

LOCK TABLES `cargos` WRITE;
/*!40000 ALTER TABLE `cargos` DISABLE KEYS */;
INSERT INTO `cargos` VALUES (1,1,'Analista de Sistemas',120.00,5);
/*!40000 ALTER TABLE `cargos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comunicacoes`
--

DROP TABLE IF EXISTS `comunicacoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comunicacoes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `candidato_id` int NOT NULL,
  `concurso_id` int NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `mensagem` text NOT NULL,
  `data_envio` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `lida` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `candidato_id` (`candidato_id`),
  KEY `concurso_id` (`concurso_id`),
  CONSTRAINT `comunicacoes_ibfk_1` FOREIGN KEY (`candidato_id`) REFERENCES `candidatos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `comunicacoes_ibfk_2` FOREIGN KEY (`concurso_id`) REFERENCES `concursos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comunicacoes`
--

LOCK TABLES `comunicacoes` WRITE;
/*!40000 ALTER TABLE `comunicacoes` DISABLE KEYS */;
INSERT INTO `comunicacoes` VALUES (1,2,1,'Resultado Isenção','Seu pedido de isenção foi DEFERIDO.','2026-12-07 18:53:59',0);
/*!40000 ALTER TABLE `comunicacoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `concursos`
--

DROP TABLE IF EXISTS `concursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `concursos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(255) NOT NULL,
  `abrangencia` varchar(50) NOT NULL,
  `data_inicio_inscricao` datetime NOT NULL,
  `data_fim_inscricao` datetime NOT NULL,
  `data_prova` date NOT NULL,
  `data_publicacao_gabarito` datetime DEFAULT NULL,
  `data_resultado_final` datetime DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'ABERTO',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `concursos`
--

LOCK TABLES `concursos` WRITE;
/*!40000 ALTER TABLE `concursos` DISABLE KEYS */;
INSERT INTO `concursos` VALUES (1,'Concurso Prefeitura Municipal 2026','Municipal','2026-03-01 08:00:00','2026-03-30 23:59:59','2026-05-15',NULL,NULL,'EM_ANDAMENTO'),(2,'Concurso Prefeitura Municipal 2026','Municipal','2026-03-01 08:00:00','2026-03-30 23:59:59','2026-05-15',NULL,NULL,'EM_ANDAMENTO');
/*!40000 ALTER TABLE `concursos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionarios`
--

DROP TABLE IF EXISTS `funcionarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cpf` (`cpf`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionarios`
--

LOCK TABLES `funcionarios` WRITE;
/*!40000 ALTER TABLE `funcionarios` DISABLE KEYS */;
INSERT INTO `funcionarios` VALUES (1,'Carlos Souza','999.999.999-99','carlos@keyfalls.com','(21) 98888-0000');
/*!40000 ALTER TABLE `funcionarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscricoes`
--

DROP TABLE IF EXISTS `inscricoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscricoes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numero_inscricao` varchar(30) NOT NULL,
  `candidato_id` int NOT NULL,
  `cargo_id` int NOT NULL,
  `data_inscricao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(50) NOT NULL DEFAULT 'AGUARDANDO_PAGAMENTO',
  `nota_final` decimal(10,2) DEFAULT '0.00',
  `percentual_total` decimal(5,2) DEFAULT '0.00',
  `classificado` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_inscricao` (`numero_inscricao`),
  KEY `candidato_id` (`candidato_id`),
  KEY `cargo_id` (`cargo_id`),
  CONSTRAINT `inscricoes_ibfk_1` FOREIGN KEY (`candidato_id`) REFERENCES `candidatos` (`id`),
  CONSTRAINT `inscricoes_ibfk_2` FOREIGN KEY (`cargo_id`) REFERENCES `cargos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscricoes`
--

LOCK TABLES `inscricoes` WRITE;
/*!40000 ALTER TABLE `inscricoes` DISABLE KEYS */;
INSERT INTO `inscricoes` VALUES (1,'20260001',1,1,'2026-12-07 18:53:59','CONFIRMADA',6.00,100.00,1),(2,'20260002',2,1,'2026-12-07 18:53:59','CONFIRMADA',4.00,75.00,1);
/*!40000 ALTER TABLE `inscricoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locais_prova`
--

DROP TABLE IF EXISTS `locais_prova`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locais_prova` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `cidade` varchar(100) NOT NULL,
  `regiao` varchar(100) NOT NULL,
  `bairro` varchar(100) NOT NULL,
  `endereco` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locais_prova`
--

LOCK TABLES `locais_prova` WRITE;
/*!40000 ALTER TABLE `locais_prova` DISABLE KEYS */;
INSERT INTO `locais_prova` VALUES (1,'Colégio Estadual de Bangu','Rio de Janeiro','Zona Oeste','Bangu','Rua Silva Cardoso, 300');
/*!40000 ALTER TABLE `locais_prova` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notas_prova`
--

DROP TABLE IF EXISTS `notas_prova`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notas_prova` (
  `id` int NOT NULL AUTO_INCREMENT,
  `inscricao_id` int NOT NULL,
  `prova_id` int NOT NULL,
  `qtd_acertos` int DEFAULT '0',
  `qtd_erros` int DEFAULT '0',
  `percentual_acertos` decimal(5,2) DEFAULT '0.00',
  `nota_ponderada` decimal(10,2) DEFAULT '0.00',
  `atingiu_minimo` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_inscricao_prova` (`inscricao_id`,`prova_id`),
  KEY `prova_id` (`prova_id`),
  CONSTRAINT `notas_prova_ibfk_1` FOREIGN KEY (`inscricao_id`) REFERENCES `inscricoes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `notas_prova_ibfk_2` FOREIGN KEY (`prova_id`) REFERENCES `provas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notas_prova`
--

LOCK TABLES `notas_prova` WRITE;
/*!40000 ALTER TABLE `notas_prova` DISABLE KEYS */;
INSERT INTO `notas_prova` VALUES (1,1,1,2,0,100.00,2.00,1),(2,2,1,2,0,100.00,2.00,1),(3,1,2,2,0,100.00,4.00,1),(4,2,2,1,1,50.00,2.00,1);
/*!40000 ALTER TABLE `notas_prova` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos_isencao`
--

DROP TABLE IF EXISTS `pedidos_isencao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos_isencao` (
  `id` int NOT NULL AUTO_INCREMENT,
  `inscricao_id` int NOT NULL,
  `justificativa` text NOT NULL,
  `data_solicitacao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(50) NOT NULL DEFAULT 'EM_ANALISE',
  `data_resultado` datetime DEFAULT NULL,
  `email_aviso_enviado` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `inscricao_id` (`inscricao_id`),
  CONSTRAINT `pedidos_isencao_ibfk_1` FOREIGN KEY (`inscricao_id`) REFERENCES `inscricoes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos_isencao`
--

LOCK TABLES `pedidos_isencao` WRITE;
/*!40000 ALTER TABLE `pedidos_isencao` DISABLE KEYS */;
INSERT INTO `pedidos_isencao` VALUES (1,2,'Inscrito no CadÚnico','2026-12-07 18:53:59','DEFERIDO','2026-12-07 18:53:59',1);
/*!40000 ALTER TABLE `pedidos_isencao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `provas`
--

DROP TABLE IF EXISTS `provas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `provas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cargo_id` int NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `peso` decimal(5,2) NOT NULL,
  `percentual_minimo` decimal(5,2) NOT NULL DEFAULT '50.00',
  PRIMARY KEY (`id`),
  KEY `cargo_id` (`cargo_id`),
  CONSTRAINT `provas_ibfk_1` FOREIGN KEY (`cargo_id`) REFERENCES `cargos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provas`
--

LOCK TABLES `provas` WRITE;
/*!40000 ALTER TABLE `provas` DISABLE KEYS */;
INSERT INTO `provas` VALUES (1,1,'Conhecimentos Gerais',1.00,50.00),(2,1,'Conhecimentos Específicos',2.00,50.00);
/*!40000 ALTER TABLE `provas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `questoes`
--

DROP TABLE IF EXISTS `questoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `questoes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `prova_id` int NOT NULL,
  `numero_questao` int NOT NULL,
  `gabarito_oficial` char(1) NOT NULL,
  `anulada` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `prova_id` (`prova_id`),
  CONSTRAINT `questoes_ibfk_1` FOREIGN KEY (`prova_id`) REFERENCES `provas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questoes`
--

LOCK TABLES `questoes` WRITE;
/*!40000 ALTER TABLE `questoes` DISABLE KEYS */;
INSERT INTO `questoes` VALUES (1,1,1,'A',0),(2,1,2,'B',0),(3,2,1,'C',0),(4,2,2,'D',0);
/*!40000 ALTER TABLE `questoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recursos`
--

DROP TABLE IF EXISTS `recursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recursos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `inscricao_id` int NOT NULL,
  `questao_id` int NOT NULL,
  `justificativa` text NOT NULL,
  `data_solicitacao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(50) NOT NULL DEFAULT 'PENDENTE',
  `parecer_banca` text,
  `data_julgamento` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `inscricao_id` (`inscricao_id`),
  KEY `questao_id` (`questao_id`),
  CONSTRAINT `recursos_ibfk_1` FOREIGN KEY (`inscricao_id`) REFERENCES `inscricoes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `recursos_ibfk_2` FOREIGN KEY (`questao_id`) REFERENCES `questoes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recursos`
--

LOCK TABLES `recursos` WRITE;
/*!40000 ALTER TABLE `recursos` DISABLE KEYS */;
/*!40000 ALTER TABLE `recursos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `respostas_candidato`
--

DROP TABLE IF EXISTS `respostas_candidato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `respostas_candidato` (
  `id` int NOT NULL AUTO_INCREMENT,
  `inscricao_id` int NOT NULL,
  `questao_id` int NOT NULL,
  `resposta_marcada` char(1) DEFAULT NULL,
  `acertou` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `inscricao_id` (`inscricao_id`),
  KEY `questao_id` (`questao_id`),
  CONSTRAINT `respostas_candidato_ibfk_1` FOREIGN KEY (`inscricao_id`) REFERENCES `inscricoes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `respostas_candidato_ibfk_2` FOREIGN KEY (`questao_id`) REFERENCES `questoes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `respostas_candidato`
--

LOCK TABLES `respostas_candidato` WRITE;
/*!40000 ALTER TABLE `respostas_candidato` DISABLE KEYS */;
INSERT INTO `respostas_candidato` VALUES (1,1,1,'A',1),(2,1,2,'B',1),(3,1,3,'C',1),(4,1,4,'D',1),(5,2,1,'A',1),(6,2,2,'B',1),(7,2,3,'C',1),(8,2,4,'A',0);
/*!40000 ALTER TABLE `respostas_candidato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salas_prova`
--

DROP TABLE IF EXISTS `salas_prova`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salas_prova` (
  `id` int NOT NULL AUTO_INCREMENT,
  `concurso_id` int NOT NULL,
  `local_prova_id` int NOT NULL,
  `cargo_id` int NOT NULL,
  `fiscal_id` int NOT NULL,
  `numero_sala` varchar(20) NOT NULL,
  `capacidade` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `concurso_id` (`concurso_id`),
  KEY `local_prova_id` (`local_prova_id`),
  KEY `cargo_id` (`cargo_id`),
  KEY `fiscal_id` (`fiscal_id`),
  CONSTRAINT `salas_prova_ibfk_1` FOREIGN KEY (`concurso_id`) REFERENCES `concursos` (`id`),
  CONSTRAINT `salas_prova_ibfk_2` FOREIGN KEY (`local_prova_id`) REFERENCES `locais_prova` (`id`),
  CONSTRAINT `salas_prova_ibfk_3` FOREIGN KEY (`cargo_id`) REFERENCES `cargos` (`id`),
  CONSTRAINT `salas_prova_ibfk_4` FOREIGN KEY (`fiscal_id`) REFERENCES `funcionarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salas_prova`
--

LOCK TABLES `salas_prova` WRITE;
/*!40000 ALTER TABLE `salas_prova` DISABLE KEYS */;
INSERT INTO `salas_prova` VALUES (1,1,1,1,1,'Sala 101',30);
/*!40000 ALTER TABLE `salas_prova` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 19:08:53
