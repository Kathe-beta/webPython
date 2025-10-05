-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 05-10-2025 a las 05:01:04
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
-- Base de datos: `lenguajesdos`
--

DELIMITER $$
--
-- Procedimientos
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `actualizar_ciudad` (IN `p_id` INT, IN `p_nombre` VARCHAR(100), IN `p_depto` VARCHAR(100), IN `p_pais` VARCHAR(100))   BEGIN
    UPDATE ciudades 
    SET nombreciudad = p_nombre, departamento = p_depto, pais = p_pais 
    WHERE IdCiudad = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `actualizar_estudiante` (IN `p_id` INT, IN `p_nombres` VARCHAR(100), IN `p_apellidos` VARCHAR(100), IN `p_fecha_nacimiento` DATE, IN `p_email` VARCHAR(120), IN `p_telefono` VARCHAR(20), IN `p_promedio` DECIMAL(3,2))   BEGIN
    UPDATE estudiantes 
    SET nombres = p_nombres, apellidos = p_apellidos, fecha_nacimiento = p_fecha_nacimiento, 
        email = p_email, telefono = p_telefono, promedio = p_promedio 
    WHERE IdEstudiante = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `actualizar_sede` (IN `p_id` INT, IN `p_nombre` VARCHAR(100), IN `p_direccion` VARCHAR(150), IN `p_IdCiudad` INT)   BEGIN
    UPDATE sedes 
    SET nombresede = p_nombre, direccion = p_direccion, IdCiudad = p_IdCiudad 
    WHERE IdSede = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `eliminar_ciudad` (IN `p_id` INT)   BEGIN
    DELETE FROM ciudades 
    WHERE IdCiudad = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `eliminar_estudiante` (IN `p_id` INT)   BEGIN
    DELETE FROM estudiantes 
    WHERE IdEstudiante = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `eliminar_sede` (IN `p_id` INT)   BEGIN
    DELETE FROM sedes 
    WHERE IdSede = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insertar_ciudad` (IN `p_nombre` VARCHAR(100), IN `p_depto` VARCHAR(100), IN `p_pais` VARCHAR(100))   BEGIN
    INSERT INTO ciudades (nombreciudad, departamento, pais) 
    VALUES (p_nombre, p_depto, p_pais);
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insertar_estudiante` (IN `p_nombres` VARCHAR(100), IN `p_apellidos` VARCHAR(100), IN `p_fecha_nacimiento` DATE, IN `p_email` VARCHAR(120), IN `p_telefono` VARCHAR(20), IN `p_promedio` DECIMAL(3,2))   BEGIN
    INSERT INTO estudiantes (nombres, apellidos, fecha_nacimiento, email, telefono, promedio) 
    VALUES (p_nombres, p_apellidos, p_fecha_nacimiento, p_email, p_telefono, p_promedio);
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `insertar_sede` (IN `p_nombre` VARCHAR(100), IN `p_direccion` VARCHAR(150), IN `p_IdCiudad` INT)   BEGIN
    INSERT INTO sedes (nombresede, direccion, IdCiudad) 
    VALUES (p_nombre, p_direccion, p_IdCiudad);
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ciudades`
--

CREATE TABLE `ciudades` (
  `IdCiudad` int(11) NOT NULL,
  `nombreciudad` varchar(100) NOT NULL,
  `departamento` varchar(100) NOT NULL,
  `pais` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ciudades`
--

INSERT INTO `ciudades` (`IdCiudad`, `nombreciudad`, `departamento`, `pais`) VALUES
(1, 'Bogotá', 'Cundinamarca', 'Colombia'),
(2, 'Florencia', 'Caquetá', 'Colombia'),
(3, 'Cali', 'Valle del Cauca', 'Colombia'),
(4, 'Bogota', 'Bogota', 'Colombia');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiantes`
--

CREATE TABLE `estudiantes` (
  `IdEstudiante` int(11) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `email` varchar(120) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `promedio` decimal(3,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estudiantes`
--

INSERT INTO `estudiantes` (`IdEstudiante`, `nombres`, `apellidos`, `fecha_nacimiento`, `email`, `telefono`, `promedio`) VALUES
(1, 'Katherine', 'Pabon', '1996-12-20', 'correo1@correo.com', '3000000001', 4.00),
(2, 'Jefferson', 'Pabon', '2001-01-01', 'correo2@correo.com', '3000000002', 3.00),
(3, 'Fanny', 'Pabon', '1990-10-14', 'correo3@correo.com', '3000000003', 3.80);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sedes`
--

CREATE TABLE `sedes` (
  `IdSede` int(11) NOT NULL,
  `nombresede` varchar(100) NOT NULL,
  `direccion` varchar(150) NOT NULL,
  `IdCiudad` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sedes`
--

INSERT INTO `sedes` (`IdSede`, `nombresede`, `direccion`, `IdCiudad`) VALUES
(1, 'Sede 1', 'Calle 1 #1-1', 1),
(2, 'Sede 2', 'Calle 2 #2-2', 2),
(3, 'Sede 3', 'Calle 3 #3-3', 3);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ciudades_sedes`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ciudades_sedes` (
`IdCiudad` int(11)
,`nombreciudad` varchar(100)
,`departamento` varchar(100)
,`pais` varchar(100)
,`total_sedes` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_estudiantes_promedio`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_estudiantes_promedio` (
`IdEstudiante` int(11)
,`nombre_completo` varchar(201)
,`fecha_nacimiento` date
,`email` varchar(120)
,`telefono` varchar(20)
,`promedio` decimal(3,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_sedes_detalle`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_sedes_detalle` (
`IdSede` int(11)
,`nombresede` varchar(100)
,`direccion` varchar(150)
,`nombreciudad` varchar(100)
,`departamento` varchar(100)
,`pais` varchar(100)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ciudades_sedes`
--
DROP TABLE IF EXISTS `vista_ciudades_sedes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ciudades_sedes`  AS SELECT `c`.`IdCiudad` AS `IdCiudad`, `c`.`nombreciudad` AS `nombreciudad`, `c`.`departamento` AS `departamento`, `c`.`pais` AS `pais`, count(`s`.`IdSede`) AS `total_sedes` FROM (`ciudades` `c` left join `sedes` `s` on(`c`.`IdCiudad` = `s`.`IdCiudad`)) GROUP BY `c`.`IdCiudad`, `c`.`nombreciudad`, `c`.`departamento`, `c`.`pais` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_estudiantes_promedio`
--
DROP TABLE IF EXISTS `vista_estudiantes_promedio`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_estudiantes_promedio`  AS SELECT `estudiantes`.`IdEstudiante` AS `IdEstudiante`, concat(`estudiantes`.`nombres`,' ',`estudiantes`.`apellidos`) AS `nombre_completo`, `estudiantes`.`fecha_nacimiento` AS `fecha_nacimiento`, `estudiantes`.`email` AS `email`, `estudiantes`.`telefono` AS `telefono`, `estudiantes`.`promedio` AS `promedio` FROM `estudiantes` ORDER BY `estudiantes`.`promedio` DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_sedes_detalle`
--
DROP TABLE IF EXISTS `vista_sedes_detalle`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_sedes_detalle`  AS SELECT `s`.`IdSede` AS `IdSede`, `s`.`nombresede` AS `nombresede`, `s`.`direccion` AS `direccion`, `c`.`nombreciudad` AS `nombreciudad`, `c`.`departamento` AS `departamento`, `c`.`pais` AS `pais` FROM (`sedes` `s` join `ciudades` `c` on(`s`.`IdCiudad` = `c`.`IdCiudad`)) ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `ciudades`
--
ALTER TABLE `ciudades`
  ADD PRIMARY KEY (`IdCiudad`);

--
-- Indices de la tabla `estudiantes`
--
ALTER TABLE `estudiantes`
  ADD PRIMARY KEY (`IdEstudiante`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `sedes`
--
ALTER TABLE `sedes`
  ADD PRIMARY KEY (`IdSede`),
  ADD KEY `IdCiudad` (`IdCiudad`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `ciudades`
--
ALTER TABLE `ciudades`
  MODIFY `IdCiudad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `estudiantes`
--
ALTER TABLE `estudiantes`
  MODIFY `IdEstudiante` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `sedes`
--
ALTER TABLE `sedes`
  MODIFY `IdSede` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `sedes`
--
ALTER TABLE `sedes`
  ADD CONSTRAINT `sedes_ibfk_1` FOREIGN KEY (`IdCiudad`) REFERENCES `ciudades` (`IdCiudad`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
