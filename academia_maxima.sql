-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 26/04/2026 às 02:48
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
-- Banco de dados: `academia_maxima`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `alunos`
--

CREATE TABLE `alunos` (
  `id` int(11) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `email` varchar(120) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `objetivo` varchar(150) NOT NULL,
  `data_nascimento` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `alunos`
--

INSERT INTO `alunos` (`id`, `nome`, `email`, `telefone`, `objetivo`, `data_nascimento`, `created_at`, `updated_at`) VALUES
(1, 'Lucas Andrade', 'lucas@maxfit.com', '(44) 99999-1111', 'Hipertrofia', '2001-03-12', '2026-04-26 00:08:48', NULL),
(2, 'Mariana Costa', 'mariana@maxfit.com', '(44) 99999-2222', 'Emagrecimento', '1998-09-08', '2026-04-26 00:08:48', NULL),
(3, 'João Henrique', 'joao@maxfit.com', '(44) 99999-3333', 'Condicionamento físico', '1995-01-21', '2026-04-26 00:08:48', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `avaliacoes_fisicas`
--

CREATE TABLE `avaliacoes_fisicas` (
  `id` int(11) NOT NULL,
  `aluno_id` int(11) NOT NULL,
  `instrutor_id` int(11) NOT NULL,
  `data_avaliacao` date NOT NULL,
  `peso` decimal(5,2) NOT NULL,
  `altura` decimal(3,2) NOT NULL,
  `imc` decimal(5,2) GENERATED ALWAYS AS (`peso` / (`altura` * `altura`)) STORED,
  `observacoes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `avaliacoes_fisicas`
--

INSERT INTO `avaliacoes_fisicas` (`id`, `aluno_id`, `instrutor_id`, `data_avaliacao`, `peso`, `altura`, `observacoes`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2026-03-02', 82.50, 1.78, 'Aluno focado em ganho de massa muscular.', '2026-04-26 00:08:48', NULL),
(2, 2, 2, '2026-03-11', 70.20, 1.65, 'Prioridade em redução de gordura corporal.', '2026-04-26 00:08:48', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `instrutores`
--

CREATE TABLE `instrutores` (
  `id` int(11) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `especialidade` varchar(120) NOT NULL,
  `cref` varchar(30) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `instrutores`
--

INSERT INTO `instrutores` (`id`, `nome`, `especialidade`, `cref`, `telefone`, `created_at`, `updated_at`) VALUES
(1, 'Renata Silva', 'Musculação e hipertrofia', 'CREF-PR-12345', '(44) 98888-1111', '2026-04-26 00:08:48', NULL),
(2, 'Carlos Mendes', 'Emagrecimento e funcional', 'CREF-PR-67890', '(44) 98888-2222', '2026-04-26 00:08:48', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `matriculas`
--

CREATE TABLE `matriculas` (
  `id` int(11) NOT NULL,
  `aluno_id` int(11) NOT NULL,
  `plano_id` int(11) NOT NULL,
  `instrutor_id` int(11) DEFAULT NULL,
  `data_inicio` date NOT NULL,
  `status_pagamento` enum('Pago','Pendente','Atrasado') NOT NULL DEFAULT 'Pendente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `matriculas`
--

INSERT INTO `matriculas` (`id`, `aluno_id`, `plano_id`, `instrutor_id`, `data_inicio`, `status_pagamento`, `created_at`, `updated_at`) VALUES
(1, 1, 3, 1, '2026-03-01', 'Pendente', '2026-04-26 00:08:48', '2026-04-26 00:10:47'),
(2, 2, 2, 2, '2026-03-10', 'Pago', '2026-04-26 00:08:48', '2026-04-26 00:10:30'),
(3, 3, 1, 1, '2026-03-15', 'Pago', '2026-04-26 00:08:48', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `planos`
--

CREATE TABLE `planos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `duracao_meses` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `descricao` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `planos`
--

INSERT INTO `planos` (`id`, `nome`, `duracao_meses`, `valor`, `descricao`, `created_at`, `updated_at`) VALUES
(1, 'Plano Bronze', 1, 89.90, 'Acesso à musculação em horário comercial.', '2026-04-26 00:08:48', NULL),
(2, 'Plano Prata', 3, 219.90, 'Musculação + avaliação física inicial.', '2026-04-26 00:08:48', NULL),
(3, 'Plano Gold', 12, 799.90, 'Plano anual com acompanhamento e benefícios exclusivos.', '2026-04-26 00:08:48', NULL);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `alunos`
--
ALTER TABLE `alunos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `avaliacoes_fisicas`
--
ALTER TABLE `avaliacoes_fisicas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_avaliacao_aluno` (`aluno_id`),
  ADD KEY `fk_avaliacao_instrutor` (`instrutor_id`);

--
-- Índices de tabela `instrutores`
--
ALTER TABLE `instrutores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cref` (`cref`);

--
-- Índices de tabela `matriculas`
--
ALTER TABLE `matriculas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_matricula_aluno` (`aluno_id`),
  ADD KEY `fk_matricula_plano` (`plano_id`),
  ADD KEY `fk_matricula_instrutor` (`instrutor_id`);

--
-- Índices de tabela `planos`
--
ALTER TABLE `planos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `alunos`
--
ALTER TABLE `alunos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `avaliacoes_fisicas`
--
ALTER TABLE `avaliacoes_fisicas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `instrutores`
--
ALTER TABLE `instrutores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `matriculas`
--
ALTER TABLE `matriculas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `planos`
--
ALTER TABLE `planos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `avaliacoes_fisicas`
--
ALTER TABLE `avaliacoes_fisicas`
  ADD CONSTRAINT `fk_avaliacao_aluno` FOREIGN KEY (`aluno_id`) REFERENCES `alunos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_avaliacao_instrutor` FOREIGN KEY (`instrutor_id`) REFERENCES `instrutores` (`id`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `matriculas`
--
ALTER TABLE `matriculas`
  ADD CONSTRAINT `fk_matricula_aluno` FOREIGN KEY (`aluno_id`) REFERENCES `alunos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_matricula_instrutor` FOREIGN KEY (`instrutor_id`) REFERENCES `instrutores` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_matricula_plano` FOREIGN KEY (`plano_id`) REFERENCES `planos` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
