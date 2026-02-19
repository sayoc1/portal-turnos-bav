-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 19-02-2026 a las 11:12:20
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `portal_turno`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bitacoras`
--

CREATE TABLE `bitacoras` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_turno` int(11) NOT NULL,
  `fecha` datetime NOT NULL,
  `actividad` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `bitacoras`
--

INSERT INTO `bitacoras` (`id`, `id_usuario`, `id_turno`, `fecha`, `actividad`) VALUES
(26, 8, 7, '2026-02-17 10:30:00', 'Ronda de seguridad por instalaciones'),
(27, 8, 7, '2026-02-17 11:45:00', 'Reporte de luces fundidas en pasillo principal'),
(28, 8, 7, '2026-02-17 14:20:00', 'Verificación de puertas de acceso');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `hojas_recorrido`
--

CREATE TABLE `hojas_recorrido` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_turno` int(11) NOT NULL,
  `fecha` datetime NOT NULL,
  `punto` text NOT NULL,
  `observacion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `hojas_recorrido`
--

INSERT INTO `hojas_recorrido` (`id`, `id_usuario`, `id_turno`, `fecha`, `punto`, `observacion`) VALUES
(1, 8, 2, '2026-02-06 11:00:13', 'evaporadores', 'nada fuera de lo comun');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horarios`
--

CREATE TABLE `horarios` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `horarios`
--

INSERT INTO `horarios` (`id`, `id_usuario`, `fecha`, `hora_inicio`, `hora_fin`) VALUES
(31, 8, '2026-02-20', '18:10:00', '06:10:00'),
(32, 11, '2026-02-20', '18:10:00', '06:10:00'),
(33, 12, '2026-02-21', '08:10:00', '17:30:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `novedades`
--

CREATE TABLE `novedades` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_turno` int(11) NOT NULL,
  `descripcion` text NOT NULL,
  `fecha` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes`
--

CREATE TABLE `reportes` (
  `id` int(11) NOT NULL,
  `tipo` varchar(100) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL,
  `usuario` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `turnos`
--

CREATE TABLE `turnos` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `hora_entrada` datetime DEFAULT NULL,
  `hora_salida` datetime DEFAULT NULL,
  `estado` enum('en_curso','finalizado') DEFAULT 'en_curso'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `turnos`
--

INSERT INTO `turnos` (`id`, `id_usuario`, `hora_entrada`, `hora_salida`, `estado`) VALUES
(1, 8, '2026-02-06 10:43:09', '2026-02-06 10:43:12', 'finalizado'),
(2, 8, '2026-02-06 10:46:35', '2026-02-06 11:02:28', 'finalizado'),
(3, 8, '2026-02-10 07:30:44', '2026-02-10 02:36:08', 'en_curso'),
(6, 9, '2026-02-17 08:55:00', '2026-02-17 16:27:00', 'en_curso'),
(7, 8, '2026-02-17 09:18:00', '2026-02-17 10:48:00', 'en_curso'),
(9, 11, '2026-02-17 20:17:31', '2026-02-17 20:21:47', 'en_curso'),
(11, 8, '2026-02-17 09:00:00', '2026-02-17 18:00:00', 'en_curso'),
(13, 12, '2026-02-17 20:28:00', '2026-02-17 20:43:00', 'en_curso'),
(14, 13, '2026-02-17 21:25:00', '2026-02-17 21:30:00', 'en_curso'),
(16, 8, '2026-02-19 04:54:40', '2026-02-19 04:59:42', 'finalizado'),
(17, 11, '2026-02-19 05:29:17', '2026-02-19 05:35:49', 'en_curso');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `usuario` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(150) NOT NULL,
  `rol` enum('admin','empleado') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `apellido`, `usuario`, `password`, `email`, `rol`) VALUES
(7, 'Admin', 'Principal', 'admin', '$2y$10$l87CpLStbcixHq2Dcpvtv.P1lob2Ydr3ukcGtCRTgFW.Gq3s5zcGi', 'admin@correo.com', 'admin'),
(8, 'Cesar', 'Adrian', 'cesar1', '$2y$10$SJriydU0zIKS8wtSBHhsWOLKarA.5eaickFtVk7dhY8C1TpQF2sQG', 'vermilion.onnn@gmail.com', 'empleado'),
(9, 'khale', 'rodriguez', 'khale1', '$2y$10$ai5CHQEdGag4V04KGIMZ7.6m8Ggcc43lSHjOropyqhPAuyBisCRb6', 'khale1@gmail.com', 'empleado'),
(11, 'Maria ', 'Bencomo', 'mari1', '$2y$10$u1CKYZPfRVSr96l1I7IEdu/yqWgAa09Br6XzSWjJF8lc/O8SZXjC.', 'mari123@hotmail.com', 'empleado'),
(12, 'Armando', 'Mendoza', 'armando1', '$2y$10$hVFJu.aTgxqqom8cfzPjYePb80NuPNy1IEXfXYn3W7ercbGVZQcc6', 'armandoecomoda@gmail.com', 'empleado'),
(13, 'Marcela ', 'Valencia', 'Marce1', '$2y$10$SHZ8thxH0xl4fJbqLb5Y3OfiKfshbxDv/hFNOlCXfjLV65yXPbB5O', 'marcelaecomoda@gmail.com', 'empleado'),
(14, 'Luis', 'Jimenez', 'luis1', '$2y$10$NHO/51R9z8gb7imoV7DkgOYneyvYqK80JnDrsug5ULdrmi0MSv7Ou', 'luisjimenez12@gmail.com', 'empleado');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `bitacoras`
--
ALTER TABLE `bitacoras`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_bitacoras_usuario` (`id_usuario`),
  ADD KEY `fk_bitacoras_turno` (`id_turno`);

--
-- Indices de la tabla `hojas_recorrido`
--
ALTER TABLE `hojas_recorrido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_recorrido_usuario` (`id_usuario`),
  ADD KEY `fk_recorrido_turno` (`id_turno`);

--
-- Indices de la tabla `horarios`
--
ALTER TABLE `horarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_horarios_usuario` (`id_usuario`);

--
-- Indices de la tabla `novedades`
--
ALTER TABLE `novedades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_turno` (`id_turno`);

--
-- Indices de la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `turnos`
--
ALTER TABLE `turnos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_turnos_usuario` (`id_usuario`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario` (`usuario`),
  ADD UNIQUE KEY `usuario_2` (`usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `bitacoras`
--
ALTER TABLE `bitacoras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `hojas_recorrido`
--
ALTER TABLE `hojas_recorrido`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `horarios`
--
ALTER TABLE `horarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `novedades`
--
ALTER TABLE `novedades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reportes`
--
ALTER TABLE `reportes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `turnos`
--
ALTER TABLE `turnos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `bitacoras`
--
ALTER TABLE `bitacoras`
  ADD CONSTRAINT `fk_bitacoras_turno` FOREIGN KEY (`id_turno`) REFERENCES `turnos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_bitacoras_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `hojas_recorrido`
--
ALTER TABLE `hojas_recorrido`
  ADD CONSTRAINT `fk_recorrido_turno` FOREIGN KEY (`id_turno`) REFERENCES `turnos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_recorrido_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hojas_recorrido_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `hojas_recorrido_ibfk_2` FOREIGN KEY (`id_turno`) REFERENCES `turnos` (`id`);

--
-- Filtros para la tabla `horarios`
--
ALTER TABLE `horarios`
  ADD CONSTRAINT `fk_horarios_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `horarios_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `novedades`
--
ALTER TABLE `novedades`
  ADD CONSTRAINT `fk_novedades_turno` FOREIGN KEY (`id_turno`) REFERENCES `turnos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_novedades_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `turnos`
--
ALTER TABLE `turnos`
  ADD CONSTRAINT `fk_turnos_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `turnos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
