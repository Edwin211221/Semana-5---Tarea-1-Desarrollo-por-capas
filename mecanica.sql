-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 24-11-2025 a las 05:08:48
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
-- Base de datos: `mecanica`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` bigint(20) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  `correo_electronico` varchar(150) DEFAULT NULL,
  `fecha_creacion` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `nombres`, `apellidos`, `telefono`, `correo_electronico`, `fecha_creacion`) VALUES
(1, 'Renata Abigail', 'Salazar Davila', '0988770396', 'renasalazar@hotmail.com', '2025-11-23 00:44:24'),
(4, 'Danna Abigail', 'Borja Camacho', '0981648352', 'dannyabi@hotmail.com', '2025-11-23 01:10:55'),
(5, 'Katherine Del rocío', 'Vargas Mena', '0963980352', 'kathyvargas@hotmail.com', '2025-11-23 02:38:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_trabajo`
--

CREATE TABLE `orden_trabajo` (
  `id` int(11) NOT NULL,
  `Descripcion` text NOT NULL,
  `Servicio_Id` bigint(20) NOT NULL,
  `TipoServicio_Id` bigint(20) NOT NULL,
  `Cliente_Id` bigint(20) NOT NULL,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `orden_trabajo`
--

INSERT INTO `orden_trabajo` (`id`, `Descripcion`, `Servicio_Id`, `TipoServicio_Id`, `Cliente_Id`, `fecha`) VALUES
(4, 'Golde Bear/Galón', 4, 4, 1, '2025-11-23'),
(5, 'preparación para revisión técnica vehicular', 4, 2, 1, '2025-11-23'),
(6, 'Golden Bear/Galón', 5, 4, 1, '2025-11-23'),
(7, 'Preparación para revisión técnica vehicular', 5, 2, 1, '2025-11-23'),
(8, 'lavado de lujo', 7, 3, 4, '2025-11-22'),
(9, 'Lavado rápido', 8, 3, 1, '2025-11-23'),
(10, 'revisión técnica', 9, 1, 5, '2025-11-23'),
(11, 'Revisión de frenos', 10, 2, 5, '2025-11-23'),
(12, 'Golden Bear/Galón/Spatway', 10, 4, 5, '2025-11-23'),
(13, 'Lavado de lujo; Cambio de aceite', 10, 3, 5, '2025-11-23');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `nombre`, `descripcion`) VALUES
(1, 'Administrador', 'El Admin'),
(2, 'Secretaria', 'La Secre'),
(3, 'Mecanico', 'El Maestro'),
(4, 'Oficial', 'El Oficial');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id` bigint(20) NOT NULL,
  `id_vehiculo` bigint(20) NOT NULL,
  `id_usuario` bigint(20) NOT NULL,
  `fecha_servicio` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id`, `id_vehiculo`, `id_usuario`, `fecha_servicio`) VALUES
(1, 1, 7, '2025-11-23 05:00:00'),
(2, 1, 7, '2025-11-23 05:00:00'),
(3, 1, 7, '2025-11-23 05:00:00'),
(4, 1, 7, '2025-11-23 05:00:00'),
(5, 1, 7, '2025-11-23 05:00:00'),
(6, 2, 7, '2025-11-23 05:00:00'),
(7, 2, 7, '2025-11-22 05:00:00'),
(8, 1, 7, '2025-11-23 05:00:00'),
(9, 1, 7, '2025-11-23 05:00:00'),
(10, 3, 7, '2025-11-23 05:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tiposervicio`
--

CREATE TABLE `tiposervicio` (
  `id` bigint(20) NOT NULL,
  `detalle` text NOT NULL,
  `valor` decimal(10,0) NOT NULL,
  `estado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tiposervicio`
--

INSERT INTO `tiposervicio` (`id`, `detalle`, `valor`, `estado`) VALUES
(1, 'Mantenimiento Preventivo', 100, 1),
(2, 'Mantenimiento de Frenos', 10, 1),
(3, 'Lavada de Vehiculo de LUX', 50, 1),
(4, 'Cambio de aceite', 60, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` bigint(20) NOT NULL,
  `nombre_usuario` varchar(150) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `id_rol` bigint(20) NOT NULL,
  `fecha_creacion` timestamp NULL DEFAULT current_timestamp(),
  `activo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre_usuario`, `contrasena`, `id_rol`, `fecha_creacion`, `activo`) VALUES
(5, 'admin', '202cb962ac59075b964b07152d234b70', 1, '2025-11-17 10:00:00', 1),
(6, 'edwin', '202cb962ac59075b964b07152d234b70', 2, '2025-11-17 10:00:00', 0),
(7, 'Edwin Barrazueta', '81dc9bdb52d04dc20036dbd8313ed055', 1, '2025-11-22 05:00:00', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `id` bigint(20) NOT NULL,
  `id_cliente` bigint(20) NOT NULL,
  `marca` varchar(100) NOT NULL,
  `modelo` varchar(100) NOT NULL,
  `anio` int(11) NOT NULL,
  `tipo_motor` enum('dos_tiempos','cuatro_tiempos') NOT NULL DEFAULT 'dos_tiempos',
  `fecha_creacion` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculos`
--

INSERT INTO `vehiculos` (`id`, `id_cliente`, `marca`, `modelo`, `anio`, `tipo_motor`, `fecha_creacion`) VALUES
(1, 1, 'Kia', 'Picanto', 2020, 'cuatro_tiempos', '2025-11-23 02:54:48'),
(2, 4, 'Chevrolet', 'Spark', 2015, 'cuatro_tiempos', '2025-11-23 22:26:27'),
(3, 5, 'Renault', 'Stepway', 2025, 'cuatro_tiempos', '2025-11-24 03:56:30');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo_electronico` (`correo_electronico`);

--
-- Indices de la tabla `orden_trabajo`
--
ALTER TABLE `orden_trabajo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_serivicios` (`Servicio_Id`),
  ADD KEY `fk_tipo_servivio` (`TipoServicio_Id`),
  ADD KEY `fk_usuarios` (`Cliente_Id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_vehiculo` (`id_vehiculo`),
  ADD KEY `fk_usuario` (`id_usuario`);

--
-- Indices de la tabla `tiposervicio`
--
ALTER TABLE `tiposervicio`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre_usuario` (`nombre_usuario`),
  ADD KEY `fk_rol` (`id_rol`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_cliente` (`id_cliente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `orden_trabajo`
--
ALTER TABLE `orden_trabajo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `tiposervicio`
--
ALTER TABLE `tiposervicio`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `orden_trabajo`
--
ALTER TABLE `orden_trabajo`
  ADD CONSTRAINT `fk_clientes_ot` FOREIGN KEY (`Cliente_Id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `fk_serivicios` FOREIGN KEY (`Servicio_Id`) REFERENCES `servicios` (`id`),
  ADD CONSTRAINT `fk_tipo_servivio` FOREIGN KEY (`TipoServicio_Id`) REFERENCES `tiposervicio` (`id`);

--
-- Filtros para la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD CONSTRAINT `fk_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `fk_vehiculo` FOREIGN KEY (`id_vehiculo`) REFERENCES `vehiculos` (`id`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `fk_rol` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id`);

--
-- Filtros para la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD CONSTRAINT `fk_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
