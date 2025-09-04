-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 04/09/2025 às 03:29
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `aula dia 03,09`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcinario`
--

CREATE TABLE `funcinario` (
  `codFuncinario` int(11) NOT NULL,
  `nomeFuncinario` varchar(50) DEFAULT NULL,
  `salario` double DEFAULT NULL,
  `dataAdmiss` datetime DEFAULT NULL,
  `dataCadastro` datetime DEFAULT NULL,
  `sexo` char(1) DEFAULT NULL,
  `CPF` varchar(50) DEFAULT NULL,
  `RG` varchar(50) DEFAULT NULL,
  `endereco` varchar(100) DEFAULT NULL,
  `codDepartamento` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `funcinario`
--

INSERT INTO `funcinario` (`codFuncinario`, `nomeFuncinario`, `salario`, `dataAdmiss`, `dataCadastro`, `sexo`, `CPF`, `RG`, `endereco`, `codDepartamento`) VALUES
(1, 'Ronaldinho', 1568, '1001-01-12 00:00:00', '2222-04-05 00:00:00', 'M', '12213344', '334455', 'Albino Souza, 74', 1),
(2, 'Ferreira', 1550, '1500-06-06 00:00:00', '1554-07-09 00:00:00', 'F', '66777', '777999', 'Sandro Meideiros, 42', 1);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `funcinario`
--
ALTER TABLE `funcinario`
  ADD PRIMARY KEY (`codFuncinario`),
  ADD KEY `Fk_codDepartamento` (`codDepartamento`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `funcinario`
--
ALTER TABLE `funcinario`
  MODIFY `codFuncinario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `funcinario`
--
ALTER TABLE `funcinario`
  ADD CONSTRAINT `Fk_codDepartamento` FOREIGN KEY (`codDepartamento`) REFERENCES `departamento` (`codDepartamento`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
