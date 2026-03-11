CREATE DATABASE  IF NOT EXISTS `Trab_group` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `Trab_group`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 158.158.0.13    Database: Trab_group
-- ------------------------------------------------------
-- Server version	8.0.44-0ubuntu0.24.04.1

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
-- Table structure for table `Categoria_historico`
--

DROP TABLE IF EXISTS `Categoria_historico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Categoria_historico` (
  `id_historico` int NOT NULL AUTO_INCREMENT,
  `designacao_historico` varchar(100) NOT NULL,
  `salario_historico` decimal(10,2) NOT NULL,
  `data_ingresso_historico` date NOT NULL,
  `id_colaborador` int NOT NULL,
  PRIMARY KEY (`id_historico`),
  KEY `id_colaborador` (`id_colaborador`),
  CONSTRAINT `Categoria_historico_ibfk_1` FOREIGN KEY (`id_colaborador`) REFERENCES `Colaborador` (`id_entidade`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Categoria_historico`
--

LOCK TABLES `Categoria_historico` WRITE;
/*!40000 ALTER TABLE `Categoria_historico` DISABLE KEYS */;
/*!40000 ALTER TABLE `Categoria_historico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Categoria_profissional`
--

DROP TABLE IF EXISTS `Categoria_profissional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Categoria_profissional` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `salario` decimal(10,2) NOT NULL,
  `data_ingresso` date NOT NULL,
  `id_tipo_categoria` int NOT NULL,
  PRIMARY KEY (`id_categoria`),
  KEY `id_tipo_categoria` (`id_tipo_categoria`),
  CONSTRAINT `Categoria_profissional_ibfk_1` FOREIGN KEY (`id_tipo_categoria`) REFERENCES `Tipo_categoria` (`id_tipo_categoria`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Categoria_profissional`
--

LOCK TABLES `Categoria_profissional` WRITE;
/*!40000 ALTER TABLE `Categoria_profissional` DISABLE KEYS */;
INSERT INTO `Categoria_profissional` VALUES (1,2500.00,'2024-01-10',1),(2,2000.00,'2024-02-01',7),(3,1500.00,'2024-03-12',9),(4,1700.00,'2024-01-22',3),(5,1300.00,'2024-05-05',2),(6,2200.00,'2024-04-20',4),(7,1200.00,'2024-07-10',5);
/*!40000 ALTER TABLE `Categoria_profissional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cdg_postal`
--

DROP TABLE IF EXISTS `Cdg_postal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cdg_postal` (
  `id_cpostal` varchar(20) NOT NULL,
  `localidade` varchar(100) NOT NULL,
  PRIMARY KEY (`id_cpostal`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cdg_postal`
--

LOCK TABLES `Cdg_postal` WRITE;
/*!40000 ALTER TABLE `Cdg_postal` DISABLE KEYS */;
INSERT INTO `Cdg_postal` VALUES ('1000-001','Lisboa'),('1200-001','Lisboa (Bairro Alto)'),('1500-001','Lisboa (Carnide)'),('1600-001','Lisboa (Lumiar)'),('3000-001','Coimbra'),('3810-001','Aveiro'),('4000-001','Porto'),('4100-001','Porto (Boavista)'),('4200-001','Porto (Paranhos)'),('4710-001','Braga'),('4900-001','Viana do Castelo'),('5000-001','Vila Real'),('5400-001','Chaves'),('6000-001','Castelo Branco'),('8000-001','Faro'),('8200-001','Albufeira'),('8600-001','Lagos'),('8700-001','Olhão'),('8800-001','Tavira');
/*!40000 ALTER TABLE `Cdg_postal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cliente`
--

DROP TABLE IF EXISTS `Cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cliente` (
  `id_entidade` int NOT NULL,
  `nif` varchar(20) NOT NULL,
  `id_tipo_cliente` int NOT NULL,
  PRIMARY KEY (`id_entidade`),
  KEY `id_tipo_cliente` (`id_tipo_cliente`),
  CONSTRAINT `Cliente_ibfk_1` FOREIGN KEY (`id_entidade`) REFERENCES `Entidade` (`id_entidade`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Cliente_ibfk_2` FOREIGN KEY (`id_tipo_cliente`) REFERENCES `Tipo_cliente` (`id_tipo_cliente`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cliente`
--

LOCK TABLES `Cliente` WRITE;
/*!40000 ALTER TABLE `Cliente` DISABLE KEYS */;
INSERT INTO `Cliente` VALUES (200,'245789123',1),(201,'315998441',1),(202,'509887661',2),(203,'508772991',2),(204,'298334550',1);
/*!40000 ALTER TABLE `Cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Colaborador`
--

DROP TABLE IF EXISTS `Colaborador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Colaborador` (
  `id_entidade` int NOT NULL,
  `id_categoria` int NOT NULL,
  `id_localizacao` int NOT NULL,
  PRIMARY KEY (`id_entidade`),
  KEY `id_categoria` (`id_categoria`),
  KEY `id_localizacao` (`id_localizacao`),
  CONSTRAINT `Colaborador_ibfk_1` FOREIGN KEY (`id_entidade`) REFERENCES `Entidade` (`id_entidade`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Colaborador_ibfk_2` FOREIGN KEY (`id_categoria`) REFERENCES `Categoria_profissional` (`id_categoria`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Colaborador_ibfk_3` FOREIGN KEY (`id_localizacao`) REFERENCES `Localizacao` (`id_localizacao`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Colaborador`
--

LOCK TABLES `Colaborador` WRITE;
/*!40000 ALTER TABLE `Colaborador` DISABLE KEYS */;
INSERT INTO `Colaborador` VALUES (1,1,1),(2,2,3),(3,3,3),(4,4,4),(5,5,2),(6,6,1),(7,7,3);
/*!40000 ALTER TABLE `Colaborador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Contacto`
--

DROP TABLE IF EXISTS `Contacto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Contacto` (
  `id_contacto` int NOT NULL AUTO_INCREMENT,
  `contacto` varchar(150) NOT NULL,
  `id_tipo_contacto` int NOT NULL,
  `id_entidade` int NOT NULL,
  PRIMARY KEY (`id_contacto`),
  KEY `id_tipo_contacto` (`id_tipo_contacto`),
  KEY `id_entidade` (`id_entidade`),
  CONSTRAINT `Contacto_ibfk_1` FOREIGN KEY (`id_tipo_contacto`) REFERENCES `Tipo_contacto` (`id_tipo_contacto`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Contacto_ibfk_2` FOREIGN KEY (`id_entidade`) REFERENCES `Entidade` (`id_entidade`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Contacto`
--

LOCK TABLES `Contacto` WRITE;
/*!40000 ALTER TABLE `Contacto` DISABLE KEYS */;
INSERT INTO `Contacto` VALUES (1,'+351910001001',2,1),(2,'joana.moreira@empresa.pt',3,1),(3,'+351910002002',2,2),(4,'marco.gouveia@empresa.pt',3,2),(5,'+351910003003',2,3),(6,'sara.monteiro@empresa.pt',3,3),(7,'+351910004004',2,4),(8,'bruno.silveira@empresa.pt',3,4),(9,'+351910005005',2,5),(10,'helena.duarte@empresa.pt',3,5),(11,'+351910006006',2,6),(12,'diogo.farias@empresa.pt',3,6),(13,'+351910007007',2,7),(14,'carla.teixeira@empresa.pt',3,7),(15,'212300111',1,100),(16,'geral@fitpower.pt',3,100),(17,'225100200',1,101),(18,'contacto@stronggear.pt',3,101),(19,'229440330',1,102),(20,'info@zensports.pt',3,102),(21,'239880221',1,103),(22,'suporte@nutripro.pt',3,103),(23,'258990440',1,104),(24,'vendas@globalfit.pt',3,104),(25,'+351920111222',2,200),(26,'joao.ferreira@mail.pt',3,200),(27,'+351921223344',2,201),(28,'maria.cardoso@mail.pt',3,201),(29,'225889100',1,202),(30,'info@techprime.pt',3,202),(31,'259771300',1,203),(32,'contacto@greenwave.pt',3,203),(33,'+351934556677',2,204),(34,'ines.barata@mail.pt',3,204);
/*!40000 ALTER TABLE `Contacto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Entidade`
--

DROP TABLE IF EXISTS `Entidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Entidade` (
  `id_entidade` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `morada` varchar(150) NOT NULL,
  `pais` varchar(100) NOT NULL,
  `id_cpostal` varchar(20) NOT NULL,
  PRIMARY KEY (`id_entidade`),
  KEY `id_cpostal` (`id_cpostal`),
  CONSTRAINT `Entidade_ibfk_1` FOREIGN KEY (`id_cpostal`) REFERENCES `Cdg_postal` (`id_cpostal`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Entidade`
--

LOCK TABLES `Entidade` WRITE;
/*!40000 ALTER TABLE `Entidade` DISABLE KEYS */;
INSERT INTO `Entidade` VALUES (1,'Joana Moreira','Rua das Flores 12','Portugal','1000-001'),(2,'Marco Gouveia','Avenida do Parque 45','Portugal','1500-001'),(3,'Sara Monteiro','Rua do Carvalho 8','Portugal','4100-001'),(4,'Bruno Silveira','Travessa do Moinho 3','Portugal','8000-001'),(5,'Helena Duarte','Rua do Sol 27','Portugal','8700-001'),(6,'Diogo Farias','Estrada Nova 101','Portugal','3810-001'),(7,'Carla Teixeira','Avenida Central 90','Portugal','4710-001'),(100,'FitPower Distribuição Lda','Parque Industrial 21','Portugal','3000-001'),(101,'StrongGear Importações SA','Zona Logística 9','Portugal','3810-001'),(102,'ZenSports Comércio Internacional','Rua das Empresas 44','Portugal','4100-001'),(103,'NutriPro Suplementos','Avenida Comercial 88','Portugal','4710-001'),(104,'GlobalFit Equipamentos','Rua Industrial 5','Portugal','4900-001'),(200,'João Ferreira','Rua da Liberdade 19','Portugal','1200-001'),(201,'Maria Cardoso','Estrada Nova 33','Portugal','1600-001'),(202,'TechPrime Solutions Lda','Avenida Empresarial 99','Portugal','4000-001'),(203,'GreenWave Outdoors SA','Parque Industrial Norte 7','Portugal','5000-001'),(204,'Inês Barata','Rua do Horizonte 50','Portugal','4710-001');
/*!40000 ALTER TABLE `Entidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Fatura`
--

DROP TABLE IF EXISTS `Fatura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Fatura` (
  `id_fatura` int NOT NULL AUTO_INCREMENT,
  `data_emissao` date NOT NULL DEFAULT (curdate()),
  `id_venda` int NOT NULL,
  PRIMARY KEY (`id_fatura`),
  KEY `id_venda` (`id_venda`),
  CONSTRAINT `Fatura_ibfk_1` FOREIGN KEY (`id_venda`) REFERENCES `Venda` (`id_venda`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Fatura`
--

LOCK TABLES `Fatura` WRITE;
/*!40000 ALTER TABLE `Fatura` DISABLE KEYS */;
INSERT INTO `Fatura` VALUES (9000,'2025-12-01',5000),(9001,'2025-12-03',5001),(9002,'2025-12-05',5002),(9003,'2025-12-06',5003),(9004,'2025-12-08',5004),(9005,'2025-12-10',5005),(9006,'2025-12-12',5006);
/*!40000 ALTER TABLE `Fatura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Fornecedor`
--

DROP TABLE IF EXISTS `Fornecedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Fornecedor` (
  `id_entidade` int NOT NULL,
  PRIMARY KEY (`id_entidade`),
  CONSTRAINT `Fornecedor_ibfk_1` FOREIGN KEY (`id_entidade`) REFERENCES `Entidade` (`id_entidade`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Fornecedor`
--

LOCK TABLES `Fornecedor` WRITE;
/*!40000 ALTER TABLE `Fornecedor` DISABLE KEYS */;
INSERT INTO `Fornecedor` VALUES (100),(101),(102),(103),(104);
/*!40000 ALTER TABLE `Fornecedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Localizacao`
--

DROP TABLE IF EXISTS `Localizacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Localizacao` (
  `id_localizacao` int NOT NULL AUTO_INCREMENT,
  `cidade` varchar(100) NOT NULL,
  `id_tipo_localizacao` int NOT NULL,
  PRIMARY KEY (`id_localizacao`),
  KEY `id_tipo_localizacao` (`id_tipo_localizacao`),
  CONSTRAINT `Localizacao_ibfk_1` FOREIGN KEY (`id_tipo_localizacao`) REFERENCES `Tipo_localizacao` (`id_tipo_localizacao`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Localizacao`
--

LOCK TABLES `Localizacao` WRITE;
/*!40000 ALTER TABLE `Localizacao` DISABLE KEYS */;
INSERT INTO `Localizacao` VALUES (1,'Lisboa',3),(2,'Lisboa',1),(3,'Porto',2),(4,'Faro',2);
/*!40000 ALTER TABLE `Localizacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Localizacao_Produto`
--

DROP TABLE IF EXISTS `Localizacao_Produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Localizacao_Produto` (
  `id_localizacao` int NOT NULL,
  `id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  PRIMARY KEY (`id_localizacao`,`id_produto`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `Localizacao_Produto_ibfk_1` FOREIGN KEY (`id_localizacao`) REFERENCES `Localizacao` (`id_localizacao`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Localizacao_Produto_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `Produto` (`id_produto`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Localizacao_Produto`
--

LOCK TABLES `Localizacao_Produto` WRITE;
/*!40000 ALTER TABLE `Localizacao_Produto` DISABLE KEYS */;
INSERT INTO `Localizacao_Produto` VALUES (1,1003,14),(1,1006,38),(2,1000,14),(2,1001,45),(2,1004,49),(4,1002,28),(4,1005,6);
/*!40000 ALTER TABLE `Localizacao_Produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Produto`
--

DROP TABLE IF EXISTS `Produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Produto` (
  `id_produto` int NOT NULL AUTO_INCREMENT,
  `descricao_breve` varchar(150) NOT NULL,
  `descricao_completa` text,
  `marca` varchar(100) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `lucro_percentagem` decimal(5,2) DEFAULT NULL,
  `produto_ativo` tinyint(1) DEFAULT '1',
  `imagem` mediumblob,
  `id_tipo_produto` int NOT NULL,
  `id_fornecedor` int NOT NULL,
  `id_taxa` int NOT NULL,
  PRIMARY KEY (`id_produto`),
  KEY `id_tipo_produto` (`id_tipo_produto`),
  KEY `id_fornecedor` (`id_fornecedor`),
  KEY `id_taxa` (`id_taxa`),
  CONSTRAINT `Produto_ibfk_1` FOREIGN KEY (`id_tipo_produto`) REFERENCES `Tipo_produto` (`id_tipo_produto`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Produto_ibfk_2` FOREIGN KEY (`id_fornecedor`) REFERENCES `Fornecedor` (`id_entidade`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Produto_ibfk_3` FOREIGN KEY (`id_taxa`) REFERENCES `Taxa_iva` (`id_taxa`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Produto`
--

LOCK TABLES `Produto` WRITE;
/*!40000 ALTER TABLE `Produto` DISABLE KEYS */;
INSERT INTO `Produto` VALUES (1000,'Halter 10kg','Halter de ferro fundido 10kg','FitPower',29.90,0.30,1,NULL,1,100,1),(1001,'Tapete Yoga Premium','Tapete antiderrapante 186x61cm','ZenSports',24.50,0.40,1,NULL,5,102,1),(1002,'Rolo Massagem','Rolo para recuperação muscular 30cm','RelaxPro',15.00,0.35,1,NULL,6,101,1),(1003,'Camisola Treino M','Camisola microfibra tamanho M','MoveWear',19.90,0.50,1,NULL,3,104,1),(1004,'Luvas Treino Pro','Luvas antideslizantes com reforço','FitPower',12.00,0.45,1,NULL,2,100,1),(1005,'Barra Olímpica 20kg','Barra profissional 220cm – capacidade 320kg','GlobalFit',159.00,0.35,1,NULL,1,104,1),(1006,'Multivitamínico Pro','Suplemento diário 120 cápsulas','NutriPro',18.90,0.55,1,NULL,4,103,1);
/*!40000 ALTER TABLE `Produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Taxa_iva`
--

DROP TABLE IF EXISTS `Taxa_iva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Taxa_iva` (
  `id_taxa` int NOT NULL AUTO_INCREMENT,
  `descricao_iva` varchar(50) NOT NULL,
  `iva_valor` decimal(5,2) NOT NULL,
  PRIMARY KEY (`id_taxa`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Taxa_iva`
--

LOCK TABLES `Taxa_iva` WRITE;
/*!40000 ALTER TABLE `Taxa_iva` DISABLE KEYS */;
INSERT INTO `Taxa_iva` VALUES (1,'IVA 23%',0.23);
/*!40000 ALTER TABLE `Taxa_iva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tipo_categoria`
--

DROP TABLE IF EXISTS `Tipo_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tipo_categoria` (
  `id_tipo_categoria` int NOT NULL AUTO_INCREMENT,
  `tipo_categoria` varchar(50) NOT NULL,
  PRIMARY KEY (`id_tipo_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tipo_categoria`
--

LOCK TABLES `Tipo_categoria` WRITE;
/*!40000 ALTER TABLE `Tipo_categoria` DISABLE KEYS */;
INSERT INTO `Tipo_categoria` VALUES (1,'Administrador'),(2,'Administivo'),(3,'Financeiro'),(4,'Gestor de Sistema de informação'),(5,'Suporte ao Cliente'),(6,'Apoio Logístico'),(7,'Programador'),(8,'Web Designer'),(9,'Marketer');
/*!40000 ALTER TABLE `Tipo_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tipo_cliente`
--

DROP TABLE IF EXISTS `Tipo_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tipo_cliente` (
  `id_tipo_cliente` int NOT NULL AUTO_INCREMENT,
  `tipo_cliente` varchar(50) NOT NULL,
  PRIMARY KEY (`id_tipo_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tipo_cliente`
--

LOCK TABLES `Tipo_cliente` WRITE;
/*!40000 ALTER TABLE `Tipo_cliente` DISABLE KEYS */;
INSERT INTO `Tipo_cliente` VALUES (1,'Individual'),(2,'Empresa');
/*!40000 ALTER TABLE `Tipo_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tipo_contacto`
--

DROP TABLE IF EXISTS `Tipo_contacto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tipo_contacto` (
  `id_tipo_contacto` int NOT NULL AUTO_INCREMENT,
  `tipo_contacto` varchar(50) NOT NULL,
  PRIMARY KEY (`id_tipo_contacto`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tipo_contacto`
--

LOCK TABLES `Tipo_contacto` WRITE;
/*!40000 ALTER TABLE `Tipo_contacto` DISABLE KEYS */;
INSERT INTO `Tipo_contacto` VALUES (1,'Telefone'),(2,'Telemóvel'),(3,'Email'),(4,'Instagram'),(5,'WhatsApp');
/*!40000 ALTER TABLE `Tipo_contacto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tipo_entrega`
--

DROP TABLE IF EXISTS `Tipo_entrega`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tipo_entrega` (
  `id_tipo_entrega` int NOT NULL AUTO_INCREMENT,
  `tipo_entrega` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_tipo_entrega`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tipo_entrega`
--

LOCK TABLES `Tipo_entrega` WRITE;
/*!40000 ALTER TABLE `Tipo_entrega` DISABLE KEYS */;
INSERT INTO `Tipo_entrega` VALUES (1,'CTT'),(2,'DHL');
/*!40000 ALTER TABLE `Tipo_entrega` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tipo_localizacao`
--

DROP TABLE IF EXISTS `Tipo_localizacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tipo_localizacao` (
  `id_tipo_localizacao` int NOT NULL AUTO_INCREMENT,
  `tipo_localizacao` varchar(50) NOT NULL,
  PRIMARY KEY (`id_tipo_localizacao`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tipo_localizacao`
--

LOCK TABLES `Tipo_localizacao` WRITE;
/*!40000 ALTER TABLE `Tipo_localizacao` DISABLE KEYS */;
INSERT INTO `Tipo_localizacao` VALUES (1,'Armazém'),(2,'Escritório'),(3,'Sede');
/*!40000 ALTER TABLE `Tipo_localizacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tipo_pagamento`
--

DROP TABLE IF EXISTS `Tipo_pagamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tipo_pagamento` (
  `id_tipo_pagamento` int NOT NULL AUTO_INCREMENT,
  `tipo_pagamento` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_tipo_pagamento`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tipo_pagamento`
--

LOCK TABLES `Tipo_pagamento` WRITE;
/*!40000 ALTER TABLE `Tipo_pagamento` DISABLE KEYS */;
INSERT INTO `Tipo_pagamento` VALUES (1,'Visa'),(2,'Transferência Bancária'),(3,'MBWay');
/*!40000 ALTER TABLE `Tipo_pagamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tipo_produto`
--

DROP TABLE IF EXISTS `Tipo_produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tipo_produto` (
  `id_tipo_produto` int NOT NULL AUTO_INCREMENT,
  `tipo_produto` varchar(100) NOT NULL,
  PRIMARY KEY (`id_tipo_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tipo_produto`
--

LOCK TABLES `Tipo_produto` WRITE;
/*!40000 ALTER TABLE `Tipo_produto` DISABLE KEYS */;
INSERT INTO `Tipo_produto` VALUES (1,'Equipamento Fitness'),(2,'Acessórios'),(3,'Vestuário'),(4,'Suplementos'),(5,'Yoga & Pilates'),(6,'Recovery & Massagem'),(7,'Cardio');
/*!40000 ALTER TABLE `Tipo_produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Venda`
--

DROP TABLE IF EXISTS `Venda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Venda` (
  `id_venda` int NOT NULL AUTO_INCREMENT,
  `data_venda` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_tipo_entrega` int NOT NULL,
  `id_tipo_pagamento` int NOT NULL,
  `data_prevista_entrega` date NOT NULL,
  `data_entrega` date DEFAULT NULL,
  `id_cliente` int DEFAULT NULL,
  `id_colaborador` int DEFAULT NULL,
  PRIMARY KEY (`id_venda`),
  KEY `id_tipo_entrega` (`id_tipo_entrega`),
  KEY `id_tipo_pagamento` (`id_tipo_pagamento`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_colaborador` (`id_colaborador`),
  CONSTRAINT `Venda_ibfk_1` FOREIGN KEY (`id_tipo_entrega`) REFERENCES `Tipo_entrega` (`id_tipo_entrega`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Venda_ibfk_2` FOREIGN KEY (`id_tipo_pagamento`) REFERENCES `Tipo_pagamento` (`id_tipo_pagamento`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Venda_ibfk_3` FOREIGN KEY (`id_cliente`) REFERENCES `Cliente` (`id_entidade`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Venda_ibfk_4` FOREIGN KEY (`id_colaborador`) REFERENCES `Colaborador` (`id_entidade`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Venda`
--

LOCK TABLES `Venda` WRITE;
/*!40000 ALTER TABLE `Venda` DISABLE KEYS */;
INSERT INTO `Venda` VALUES (5000,'2025-12-01 10:30:00',1,3,'2025-12-05','2025-12-04',200,1),(5001,'2025-12-03 15:45:00',2,2,'2025-12-08',NULL,202,2),(5002,'2025-12-05 11:20:00',1,1,'2025-12-09','2025-12-08',201,3),(5003,'2025-12-06 16:10:00',2,1,'2025-12-10',NULL,203,4),(5004,'2025-12-08 09:15:00',1,3,'2025-12-12','2025-12-11',204,5),(5005,'2025-12-10 14:00:00',1,2,'2025-12-14',NULL,200,6),(5006,'2025-12-12 10:50:00',2,3,'2025-12-16',NULL,202,7);
/*!40000 ALTER TABLE `Venda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Venda_Produto`
--

DROP TABLE IF EXISTS `Venda_Produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Venda_Produto` (
  `id_venda` int NOT NULL,
  `id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  `preco_unitario_historico` decimal(10,2) NOT NULL,
  `iva_historico` decimal(5,2) NOT NULL,
  PRIMARY KEY (`id_venda`,`id_produto`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `Venda_Produto_ibfk_1` FOREIGN KEY (`id_venda`) REFERENCES `Venda` (`id_venda`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `Venda_Produto_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `Produto` (`id_produto`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Venda_Produto`
--

LOCK TABLES `Venda_Produto` WRITE;
/*!40000 ALTER TABLE `Venda_Produto` DISABLE KEYS */;
INSERT INTO `Venda_Produto` VALUES (5000,1000,1,29.90,0.23),(5000,1001,2,24.50,0.23),(5001,1004,10,12.00,0.23),(5001,1005,3,159.00,0.23),(5002,1003,1,19.90,0.23),(5002,1006,1,18.90,0.23),(5003,1000,5,29.90,0.23),(5004,1002,2,15.00,0.23),(5004,1004,1,12.00,0.23),(5005,1005,1,159.00,0.23),(5006,1001,3,24.50,0.23),(5006,1006,1,18.90,0.23);
/*!40000 ALTER TABLE `Venda_Produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Web_User`
--

DROP TABLE IF EXISTS `Web_User`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Web_User` (
  `id_entidade` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `user_ativo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_entidade`),
  CONSTRAINT `Web_User_ibfk_1` FOREIGN KEY (`id_entidade`) REFERENCES `Entidade` (`id_entidade`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Web_User`
--

LOCK TABLES `Web_User` WRITE;
/*!40000 ALTER TABLE `Web_User` DISABLE KEYS */;
INSERT INTO `Web_User` VALUES (1,'joana.moreira','5d360a819e287802393313008dd01769094da4c030b57be8850544be67d40dc96d1c9ed1f0e7a7927c46b759c6c5a589245bbe5e781b15dbc0236d2356840a6c',1),(2,'marco.gouveia','77620d0c3790dc03d023d050cbb28ba889114f4b49b7bad47f90feee9539862b9b99799f0ea26c41aff70993d567c79b34b87e0835916c5f8f61b659d1a81bd5',1);
/*!40000 ALTER TABLE `Web_User` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `clientes_nome_lista`
--

DROP TABLE IF EXISTS `clientes_nome_lista`;
/*!50001 DROP VIEW IF EXISTS `clientes_nome_lista`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `clientes_nome_lista` AS SELECT 
 1 AS `id_entidade`,
 1 AS `nome`,
 1 AS `morada`,
 1 AS `pais`,
 1 AS `id_cpostal`,
 1 AS `nif`,
 1 AS `tipo_cliente`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `colaboradores_nome_lista`
--

DROP TABLE IF EXISTS `colaboradores_nome_lista`;
/*!50001 DROP VIEW IF EXISTS `colaboradores_nome_lista`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `colaboradores_nome_lista` AS SELECT 
 1 AS `id_entidade`,
 1 AS `nome`,
 1 AS `morada`,
 1 AS `pais`,
 1 AS `id_cpostal`,
 1 AS `salario`,
 1 AS `data_ingresso`,
 1 AS `tipo_categoria`,
 1 AS `cidade`,
 1 AS `tipo_localizacao`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `fornecedores_nome_lista`
--

DROP TABLE IF EXISTS `fornecedores_nome_lista`;
/*!50001 DROP VIEW IF EXISTS `fornecedores_nome_lista`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `fornecedores_nome_lista` AS SELECT 
 1 AS `id_entidade`,
 1 AS `nome`,
 1 AS `morada`,
 1 AS `pais`,
 1 AS `id_cpostal`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `lucro_global`
--

DROP TABLE IF EXISTS `lucro_global`;
/*!50001 DROP VIEW IF EXISTS `lucro_global`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `lucro_global` AS SELECT 
 1 AS `lucro_total_global`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `lucro_por_cliente`
--

DROP TABLE IF EXISTS `lucro_por_cliente`;
/*!50001 DROP VIEW IF EXISTS `lucro_por_cliente`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `lucro_por_cliente` AS SELECT 
 1 AS `cliente`,
 1 AS `lucro_total_cliente`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `lucro_por_produto`
--

DROP TABLE IF EXISTS `lucro_por_produto`;
/*!50001 DROP VIEW IF EXISTS `lucro_por_produto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `lucro_por_produto` AS SELECT 
 1 AS `id_produto`,
 1 AS `descricao_breve`,
 1 AS `lucro_total_produto`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `lucro_por_tipo_produto`
--

DROP TABLE IF EXISTS `lucro_por_tipo_produto`;
/*!50001 DROP VIEW IF EXISTS `lucro_por_tipo_produto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `lucro_por_tipo_produto` AS SELECT 
 1 AS `tipo_produto`,
 1 AS `lucro_total_tipo`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `produto_nome_lista`
--

DROP TABLE IF EXISTS `produto_nome_lista`;
/*!50001 DROP VIEW IF EXISTS `produto_nome_lista`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `produto_nome_lista` AS SELECT 
 1 AS `id_produto`,
 1 AS `descricao_breve`,
 1 AS `descricao_completa`,
 1 AS `marca`,
 1 AS `preco_unitario`,
 1 AS `lucro_percentagem`,
 1 AS `imagem`,
 1 AS `Tipo_produto`,
 1 AS `Fornecedor`,
 1 AS `descricao_iva`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `total_uni_global`
--

DROP TABLE IF EXISTS `total_uni_global`;
/*!50001 DROP VIEW IF EXISTS `total_uni_global`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `total_uni_global` AS SELECT 
 1 AS `ano`,
 1 AS `mes`,
 1 AS `total_unidades`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `total_uni_por_cliente`
--

DROP TABLE IF EXISTS `total_uni_por_cliente`;
/*!50001 DROP VIEW IF EXISTS `total_uni_por_cliente`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `total_uni_por_cliente` AS SELECT 
 1 AS `ano`,
 1 AS `mes`,
 1 AS `cliente`,
 1 AS `total_unidades`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `total_uni_por_produto`
--

DROP TABLE IF EXISTS `total_uni_por_produto`;
/*!50001 DROP VIEW IF EXISTS `total_uni_por_produto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `total_uni_por_produto` AS SELECT 
 1 AS `ano`,
 1 AS `mes`,
 1 AS `id_produto`,
 1 AS `descricao_breve`,
 1 AS `total_unidades`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `total_uni_por_tipo_produto`
--

DROP TABLE IF EXISTS `total_uni_por_tipo_produto`;
/*!50001 DROP VIEW IF EXISTS `total_uni_por_tipo_produto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `total_uni_por_tipo_produto` AS SELECT 
 1 AS `ano`,
 1 AS `mes`,
 1 AS `tipo_produto`,
 1 AS `total_unidades`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `valor_pagar_por_cliente`
--

DROP TABLE IF EXISTS `valor_pagar_por_cliente`;
/*!50001 DROP VIEW IF EXISTS `valor_pagar_por_cliente`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `valor_pagar_por_cliente` AS SELECT 
 1 AS `id_venda`,
 1 AS `cliente`,
 1 AS `id_produto`,
 1 AS `descricao_breve`,
 1 AS `preco_custo_unitario`,
 1 AS `lucro_unitario`,
 1 AS `preco_unitario_sem_iva`,
 1 AS `quantidade`,
 1 AS `iva_percent`,
 1 AS `total_sem_iva`,
 1 AS `total_iva`,
 1 AS `total_a_pagar`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vendas_nao_entregues`
--

DROP TABLE IF EXISTS `vendas_nao_entregues`;
/*!50001 DROP VIEW IF EXISTS `vendas_nao_entregues`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vendas_nao_entregues` AS SELECT 
 1 AS `id_venda`,
 1 AS `data_venda`,
 1 AS `id_tipo_entrega`,
 1 AS `id_tipo_pagamento`,
 1 AS `data_prevista_entrega`,
 1 AS `data_entrega`,
 1 AS `id_cliente`,
 1 AS `id_colaborador`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `clientes_nome_lista`
--

/*!50001 DROP VIEW IF EXISTS `clientes_nome_lista`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `clientes_nome_lista` AS select `Entidade`.`id_entidade` AS `id_entidade`,`Entidade`.`nome` AS `nome`,`Entidade`.`morada` AS `morada`,`Entidade`.`pais` AS `pais`,`Entidade`.`id_cpostal` AS `id_cpostal`,`Cliente`.`nif` AS `nif`,`Tipo_cliente`.`tipo_cliente` AS `tipo_cliente` from ((`Entidade` join `Cliente` on((`Cliente`.`id_entidade` = `Entidade`.`id_entidade`))) join `Tipo_cliente` on((`Tipo_cliente`.`id_tipo_cliente` = `Cliente`.`id_tipo_cliente`))) order by `Entidade`.`nome` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `colaboradores_nome_lista`
--

/*!50001 DROP VIEW IF EXISTS `colaboradores_nome_lista`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `colaboradores_nome_lista` AS select `Entidade`.`id_entidade` AS `id_entidade`,`Entidade`.`nome` AS `nome`,`Entidade`.`morada` AS `morada`,`Entidade`.`pais` AS `pais`,`Entidade`.`id_cpostal` AS `id_cpostal`,`Categoria_profissional`.`salario` AS `salario`,`Categoria_profissional`.`data_ingresso` AS `data_ingresso`,`Tipo_categoria`.`tipo_categoria` AS `tipo_categoria`,`Localizacao`.`cidade` AS `cidade`,`Tipo_localizacao`.`tipo_localizacao` AS `tipo_localizacao` from (((((`Entidade` join `Colaborador` on((`Colaborador`.`id_entidade` = `Entidade`.`id_entidade`))) join `Localizacao` on((`Localizacao`.`id_localizacao` = `Colaborador`.`id_localizacao`))) join `Tipo_localizacao` on((`Tipo_localizacao`.`id_tipo_localizacao` = `Localizacao`.`id_tipo_localizacao`))) join `Categoria_profissional` on((`Categoria_profissional`.`id_categoria` = `Colaborador`.`id_categoria`))) join `Tipo_categoria` on((`Tipo_categoria`.`id_tipo_categoria` = `Categoria_profissional`.`id_tipo_categoria`))) order by `Entidade`.`nome` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `fornecedores_nome_lista`
--

/*!50001 DROP VIEW IF EXISTS `fornecedores_nome_lista`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `fornecedores_nome_lista` AS select `Entidade`.`id_entidade` AS `id_entidade`,`Entidade`.`nome` AS `nome`,`Entidade`.`morada` AS `morada`,`Entidade`.`pais` AS `pais`,`Entidade`.`id_cpostal` AS `id_cpostal` from (`Entidade` join `Fornecedor` on((`Fornecedor`.`id_entidade` = `Entidade`.`id_entidade`))) order by `Entidade`.`nome` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `lucro_global`
--

/*!50001 DROP VIEW IF EXISTS `lucro_global`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `lucro_global` AS select sum((`Venda_Produto`.`quantidade` * (`Produto`.`preco_unitario` * `Produto`.`lucro_percentagem`))) AS `lucro_total_global` from (`Venda_Produto` join `Produto` on((`Produto`.`id_produto` = `Venda_Produto`.`id_produto`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `lucro_por_cliente`
--

/*!50001 DROP VIEW IF EXISTS `lucro_por_cliente`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `lucro_por_cliente` AS select `Entidade`.`nome` AS `cliente`,sum((`Venda_Produto`.`quantidade` * (`Produto`.`preco_unitario` * `Produto`.`lucro_percentagem`))) AS `lucro_total_cliente` from ((((`Venda_Produto` join `Venda` on((`Venda`.`id_venda` = `Venda_Produto`.`id_venda`))) join `Cliente` on((`Cliente`.`id_entidade` = `Venda`.`id_cliente`))) join `Entidade` on((`Entidade`.`id_entidade` = `Cliente`.`id_entidade`))) join `Produto` on((`Produto`.`id_produto` = `Venda_Produto`.`id_produto`))) group by `cliente` order by `lucro_total_cliente` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `lucro_por_produto`
--

/*!50001 DROP VIEW IF EXISTS `lucro_por_produto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `lucro_por_produto` AS select `Produto`.`id_produto` AS `id_produto`,`Produto`.`descricao_breve` AS `descricao_breve`,sum((`Venda_Produto`.`quantidade` * (`Produto`.`preco_unitario` * `Produto`.`lucro_percentagem`))) AS `lucro_total_produto` from (`Venda_Produto` join `Produto` on((`Produto`.`id_produto` = `Venda_Produto`.`id_produto`))) group by `Produto`.`id_produto`,`Produto`.`descricao_breve` order by `lucro_total_produto` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `lucro_por_tipo_produto`
--

/*!50001 DROP VIEW IF EXISTS `lucro_por_tipo_produto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `lucro_por_tipo_produto` AS select `Tipo_produto`.`tipo_produto` AS `tipo_produto`,sum((`Venda_Produto`.`quantidade` * (`Produto`.`preco_unitario` * `Produto`.`lucro_percentagem`))) AS `lucro_total_tipo` from ((`Venda_Produto` join `Produto` on((`Produto`.`id_produto` = `Venda_Produto`.`id_produto`))) join `Tipo_produto` on((`Tipo_produto`.`id_tipo_produto` = `Produto`.`id_tipo_produto`))) group by `Tipo_produto`.`tipo_produto` order by `lucro_total_tipo` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `produto_nome_lista`
--

/*!50001 DROP VIEW IF EXISTS `produto_nome_lista`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `produto_nome_lista` AS select `Produto`.`id_produto` AS `id_produto`,`Produto`.`descricao_breve` AS `descricao_breve`,`Produto`.`descricao_completa` AS `descricao_completa`,`Produto`.`marca` AS `marca`,`Produto`.`preco_unitario` AS `preco_unitario`,concat((`Produto`.`lucro_percentagem` * 100),'%') AS `lucro_percentagem`,`Produto`.`imagem` AS `imagem`,`Tipo_produto`.`tipo_produto` AS `Tipo_produto`,`Entidade`.`nome` AS `Fornecedor`,`Taxa_iva`.`descricao_iva` AS `descricao_iva` from (((`Produto` join `Tipo_produto` on((`Tipo_produto`.`id_tipo_produto` = `Produto`.`id_tipo_produto`))) join `Entidade` on((`Entidade`.`id_entidade` = `Produto`.`id_fornecedor`))) join `Taxa_iva` on((`Taxa_iva`.`id_taxa` = `Produto`.`id_taxa`))) order by `Produto`.`descricao_breve` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `total_uni_global`
--

/*!50001 DROP VIEW IF EXISTS `total_uni_global`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `total_uni_global` AS select year(`v`.`data_venda`) AS `ano`,month(`v`.`data_venda`) AS `mes`,sum(`vp`.`quantidade`) AS `total_unidades` from (`Venda_Produto` `vp` join `Venda` `v` on((`vp`.`id_venda` = `v`.`id_venda`))) group by `ano`,`mes` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `total_uni_por_cliente`
--

/*!50001 DROP VIEW IF EXISTS `total_uni_por_cliente`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `total_uni_por_cliente` AS select year(`v`.`data_venda`) AS `ano`,month(`v`.`data_venda`) AS `mes`,`e`.`nome` AS `cliente`,sum(`vp`.`quantidade`) AS `total_unidades` from (((`Venda_Produto` `vp` join `Venda` `v` on((`vp`.`id_venda` = `v`.`id_venda`))) join `Cliente` `c` on((`c`.`id_entidade` = `v`.`id_cliente`))) join `Entidade` `e` on((`e`.`id_entidade` = `c`.`id_entidade`))) group by `ano`,`mes`,`cliente` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `total_uni_por_produto`
--

/*!50001 DROP VIEW IF EXISTS `total_uni_por_produto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `total_uni_por_produto` AS select year(`v`.`data_venda`) AS `ano`,month(`v`.`data_venda`) AS `mes`,`p`.`id_produto` AS `id_produto`,`p`.`descricao_breve` AS `descricao_breve`,sum(`vp`.`quantidade`) AS `total_unidades` from ((`Venda_Produto` `vp` join `Venda` `v` on((`vp`.`id_venda` = `v`.`id_venda`))) join `Produto` `p` on((`p`.`id_produto` = `vp`.`id_produto`))) group by `ano`,`mes`,`p`.`id_produto` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `total_uni_por_tipo_produto`
--

/*!50001 DROP VIEW IF EXISTS `total_uni_por_tipo_produto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `total_uni_por_tipo_produto` AS select year(`v`.`data_venda`) AS `ano`,month(`v`.`data_venda`) AS `mes`,`tp`.`tipo_produto` AS `tipo_produto`,sum(`vp`.`quantidade`) AS `total_unidades` from (((`Venda_Produto` `vp` join `Venda` `v` on((`vp`.`id_venda` = `v`.`id_venda`))) join `Produto` `p` on((`p`.`id_produto` = `vp`.`id_produto`))) join `Tipo_produto` `tp` on((`tp`.`id_tipo_produto` = `p`.`id_tipo_produto`))) group by `ano`,`mes`,`tp`.`tipo_produto` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `valor_pagar_por_cliente`
--

/*!50001 DROP VIEW IF EXISTS `valor_pagar_por_cliente`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `valor_pagar_por_cliente` AS select `v`.`id_venda` AS `id_venda`,`e`.`nome` AS `cliente`,`vp`.`id_produto` AS `id_produto`,`p`.`descricao_breve` AS `descricao_breve`,round((`p`.`preco_unitario` / (1 + `p`.`lucro_percentagem`)),2) AS `preco_custo_unitario`,round((`p`.`preco_unitario` - (`p`.`preco_unitario` / (1 + `p`.`lucro_percentagem`))),2) AS `lucro_unitario`,`p`.`preco_unitario` AS `preco_unitario_sem_iva`,`vp`.`quantidade` AS `quantidade`,concat((`vp`.`iva_historico` * 100),'%') AS `iva_percent`,round((`vp`.`quantidade` * `p`.`preco_unitario`),2) AS `total_sem_iva`,round(((`vp`.`quantidade` * `p`.`preco_unitario`) * `vp`.`iva_historico`),2) AS `total_iva`,round(((`vp`.`quantidade` * `p`.`preco_unitario`) * (1 + `vp`.`iva_historico`)),2) AS `total_a_pagar` from ((((`Venda` `v` join `Cliente` `c` on((`v`.`id_cliente` = `c`.`id_entidade`))) join `Entidade` `e` on((`c`.`id_entidade` = `e`.`id_entidade`))) join `Venda_Produto` `vp` on((`v`.`id_venda` = `vp`.`id_venda`))) join `Produto` `p` on((`vp`.`id_produto` = `p`.`id_produto`))) order by `v`.`id_venda`,`vp`.`id_produto` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vendas_nao_entregues`
--

/*!50001 DROP VIEW IF EXISTS `vendas_nao_entregues`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`fabio`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `vendas_nao_entregues` AS select `Venda`.`id_venda` AS `id_venda`,`Venda`.`data_venda` AS `data_venda`,`Venda`.`id_tipo_entrega` AS `id_tipo_entrega`,`Venda`.`id_tipo_pagamento` AS `id_tipo_pagamento`,`Venda`.`data_prevista_entrega` AS `data_prevista_entrega`,`Venda`.`data_entrega` AS `data_entrega`,`Venda`.`id_cliente` AS `id_cliente`,`Venda`.`id_colaborador` AS `id_colaborador` from `Venda` where (`Venda`.`data_entrega` is null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-08 13:13:21
