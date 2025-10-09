-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 09/10/2025 às 03:36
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
-- Banco de dados: `empresa`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `tbfunc`
--

CREATE TABLE `tbfunc` (
  `idFuncionario` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `idDepto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tbfunc`
--

INSERT INTO `tbfunc` (`idFuncionario`, `nome`, `email`, `idDepto`) VALUES
(11, 'Pedro Cláudio', 'primarykey@gmail.com', 2),
(12, 'Pedro Cláudia', 'primarykeyy@gmail.com', 1),
(13, 'Pedro Cláudie', 'primarykeyyy@gmail.com', 2);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `tbfunc`
--
ALTER TABLE `tbfunc`
  ADD PRIMARY KEY (`idFuncionario`),
  ADD KEY `Fk_idDepto` (`idDepto`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `tbfunc`
--
ALTER TABLE `tbfunc`
  ADD CONSTRAINT `Fk_idDepto` FOREIGN KEY (`idDepto`) REFERENCES `tbdepto` (`idDepto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
