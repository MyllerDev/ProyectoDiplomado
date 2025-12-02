-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 02-12-2025 a las 00:17:02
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
-- Base de datos: `almacen_automotriz`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auditoria`
--

CREATE TABLE `auditoria` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED DEFAULT NULL,
  `accion` varchar(255) NOT NULL,
  `modulo` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `datos_anteriores` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_anteriores`)),
  `datos_nuevos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_nuevos`)),
  `ip` varchar(255) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `auditoria`
--

INSERT INTO `auditoria` (`id`, `usuario_id`, `accion`, `modulo`, `descripcion`, `datos_anteriores`, `datos_nuevos`, `ip`, `creado_en`) VALUES
(1, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 17:33:44'),
(2, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 18:03:59'),
(3, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 18:04:20'),
(4, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"estado\\\":\\\"procesando\\\",\\\"nota\\\":\\\"El pedido est\\\\u00e1 siendo preparado\\\"}\"', '127.0.0.1', '2025-11-22 18:05:08'),
(5, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 19:33:46'),
(6, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 19:34:33'),
(7, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 19:39:36'),
(8, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 19:41:44'),
(9, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 19:51:37'),
(10, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 19:58:49'),
(11, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"estado\\\":\\\"en_revision\\\",\\\"nota\\\":\\\"Pedido revisado por control de calidad\\\"}\"', '127.0.0.1', '2025-11-22 20:10:45'),
(12, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"estado\\\":\\\"en_revision\\\",\\\"nota\\\":\\\"Pedido revisado por control de calidad\\\"}\"', '127.0.0.1', '2025-11-22 20:20:22'),
(13, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"estado\\\":\\\"en_revision\\\",\\\"nota\\\":\\\"Pedido revisado por control de calidad\\\"}\"', '127.0.0.1', '2025-11-22 20:21:59'),
(14, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 20:22:15'),
(15, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"estado\\\":\\\"en_revision\\\",\\\"nota\\\":\\\"Pedido revisado por control de calidad\\\"}\"', '127.0.0.1', '2025-11-22 21:14:32'),
(16, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"estado\\\":\\\"confirmado\\\",\\\"nota\\\":\\\"Pedido revisado por control de calidad\\\"}\"', '127.0.0.1', '2025-11-22 21:16:08'),
(17, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 21:17:26'),
(18, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"estado\\\":\\\"enviado\\\",\\\"nota\\\":\\\"Pedido enviado al cliente\\\"}\"', '127.0.0.1', '2025-11-22 21:17:38'),
(19, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 21:17:49'),
(20, 1, 'crear', 'Carrito', 'Super Administrador ejecutó crear en Carrito', NULL, '\"{\\\"producto_id\\\":2,\\\"cantidad\\\":3}\"', '127.0.0.1', '2025-11-22 21:17:58'),
(21, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-11-22 21:18:38'),
(22, 1, 'crear', 'Carrito', 'Super Administrador ejecutó crear en Carrito', NULL, '\"{\\\"producto_id\\\":4,\\\"cantidad\\\":2}\"', '127.0.0.1', '2025-11-22 21:19:37'),
(23, 1, 'consultar', 'Carrito', 'Super Administrador ejecutó consultar en Carrito', NULL, NULL, '127.0.0.1', '2025-11-22 21:19:45'),
(24, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 21:19:53'),
(25, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"direccion_id\\\":1,\\\"metodo_pago_id\\\":1}\"', '127.0.0.1', '2025-11-22 21:20:22'),
(26, 1, 'consultar', 'Pagos', 'Super Administrador ejecutó consultar en Pagos', NULL, NULL, '127.0.0.1', '2025-11-22 21:20:45'),
(27, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"estado\\\":\\\"confirmado\\\",\\\"nota\\\":\\\"Pedido revisado y confirmado\\\"}\"', '127.0.0.1', '2025-11-22 21:21:19'),
(28, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 21:21:26'),
(29, 1, 'crear', 'Pedidos', 'Super Administrador ejecutó crear en Pedidos', NULL, '\"{\\\"estado\\\":\\\"enviado\\\",\\\"nota\\\":\\\"Pedido enviado al cliente\\\"}\"', '127.0.0.1', '2025-11-22 21:21:57'),
(30, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 21:22:04'),
(31, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-22 21:22:14'),
(32, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-11-22 22:45:52'),
(33, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-11-30 20:05:29'),
(34, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-11-30 20:05:30'),
(35, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-30 20:05:31'),
(36, 1, 'consultar', 'Clientes', 'Super Administrador ejecutó consultar en Clientes', NULL, NULL, '127.0.0.1', '2025-11-30 20:05:32'),
(37, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-11-30 20:07:17'),
(38, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-11-30 20:07:32'),
(39, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-11-30 20:07:44'),
(40, 1, 'crear', 'Auth', 'Super Administrador ejecutó crear en Auth', NULL, NULL, '127.0.0.1', '2025-11-30 20:52:09'),
(41, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-11-30 20:52:26'),
(42, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-11-30 20:52:26'),
(43, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-30 20:52:27'),
(44, 1, 'consultar', 'Clientes', 'Super Administrador ejecutó consultar en Clientes', NULL, NULL, '127.0.0.1', '2025-11-30 20:52:28'),
(45, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-11-30 20:55:30'),
(46, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-11-30 20:55:31'),
(47, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-30 20:55:32'),
(48, 1, 'consultar', 'Clientes', 'Super Administrador ejecutó consultar en Clientes', NULL, NULL, '127.0.0.1', '2025-11-30 20:55:33'),
(49, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-11-30 20:55:34'),
(50, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-11-30 20:55:34'),
(51, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-11-30 20:55:35'),
(52, 1, 'consultar', 'Clientes', 'Super Administrador ejecutó consultar en Clientes', NULL, NULL, '127.0.0.1', '2025-11-30 20:55:36'),
(53, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:26:11'),
(54, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:26:25'),
(55, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:27:24'),
(56, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:27:41'),
(57, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:30:30'),
(58, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:31:03'),
(59, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:32:36'),
(60, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:32:54'),
(61, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:32:59'),
(62, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:33:21'),
(63, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:34:48'),
(64, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 21:36:14'),
(65, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-11-30 21:37:21'),
(66, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 21:40:30'),
(67, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 21:40:44'),
(68, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-11-30 21:41:16'),
(69, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 21:45:01'),
(70, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 21:48:44'),
(71, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 21:57:55'),
(72, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:00:53'),
(73, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:00:58'),
(74, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:04:27'),
(75, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:08:44'),
(76, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:08:48'),
(77, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:09:44'),
(78, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:09:47'),
(79, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:10:11'),
(80, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:10:14'),
(81, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:10:29'),
(82, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 22:10:45'),
(83, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":12,\\\"cantidad\\\":1,\\\"precio_unitario\\\":35000},{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:22:33'),
(84, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":11,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:24:44'),
(85, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:30:16'),
(86, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 23:30:36'),
(87, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 23:32:19'),
(88, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 23:33:43'),
(89, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 23:34:17'),
(90, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:34:31'),
(91, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:35:44'),
(92, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 23:35:50'),
(93, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 23:37:15'),
(94, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:37:36'),
(95, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 23:38:22'),
(96, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:38:36'),
(97, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:39:11'),
(98, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:40:58'),
(99, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":4,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-30\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:41:05'),
(100, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:41:27'),
(101, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:42:15'),
(102, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:42:28'),
(103, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":null,\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:42:40'),
(104, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, NULL, '127.0.0.1', '2025-11-30 23:42:51'),
(105, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, '\"{\\\"id_cliente\\\":2,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":5,\\\"cantidad\\\":2,\\\"precio_unitario\\\":18000}]}\"', '127.0.0.1', '2025-11-30 23:43:33'),
(106, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-12-01 21:38:55'),
(107, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-12-01 21:38:56'),
(108, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-12-01 21:38:59'),
(109, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-12-01 21:39:09'),
(110, 1, 'crear', 'Ventas', 'Super Administrador ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":3,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 21:41:13'),
(111, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-12-01 21:41:33'),
(112, 1, 'actualizar', 'Ventas', 'Super Administrador ejecutó actualizar en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":1,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 21:44:22'),
(113, 1, 'consultar', 'Productos', 'Super Administrador ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-12-01 21:44:57'),
(114, 1, 'actualizar', 'Ventas', 'Super Administrador ejecutó actualizar en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":1,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":1,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 21:45:56'),
(115, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 21:48:54'),
(116, 1, 'eliminar', 'Ventas', 'Super Administrador ejecutó eliminar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 21:49:52'),
(117, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 21:49:58'),
(118, 1, 'crear', 'Auth', 'Super Administrador ejecutó crear en Auth', NULL, NULL, '127.0.0.1', '2025-12-01 21:57:28'),
(119, 2, 'consultar', 'Reportes', 'pedro pascal ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-12-01 21:59:47'),
(120, 2, 'consultar', 'Productos', 'pedro pascal ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-12-01 22:00:18'),
(121, 2, 'consultar', 'Productos', 'pedro pascal ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-12-01 22:00:27'),
(122, 2, 'consultar', 'Productos', 'pedro pascal ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-12-01 22:00:39'),
(123, 2, 'consultar', 'Productos', 'pedro pascal ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-12-01 22:00:54'),
(124, 2, 'crear', 'Ventas', 'pedro pascal ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":2,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":1,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 22:10:42'),
(125, 2, 'crear', 'Ventas', 'pedro pascal ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":2,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":1,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 22:12:21'),
(126, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 22:12:52'),
(127, 2, 'actualizar', 'Ventas', 'pedro pascal ejecutó actualizar en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":2,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":2,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 22:13:51'),
(128, 2, 'actualizar', 'Ventas', 'pedro pascal ejecutó actualizar en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":2,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":2,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 23:02:06'),
(129, 2, 'eliminar', 'Ventas', 'pedro pascal ejecutó eliminar en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":2,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":2,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 23:02:26'),
(130, 2, 'actualizar', 'Ventas', 'pedro pascal ejecutó actualizar en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":2,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":2,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 23:02:52'),
(131, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 23:04:08'),
(132, 2, 'consultar', 'Productos', 'pedro pascal ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-12-01 23:04:27'),
(133, 2, 'consultar', 'Productos', 'pedro pascal ejecutó consultar en Productos', NULL, NULL, '127.0.0.1', '2025-12-01 23:04:37'),
(134, 2, 'consultar', 'Ventas', 'pedro pascal ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 23:05:20'),
(135, 2, 'consultar', 'Ventas', 'pedro pascal ejecutó consultar en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":2,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"efectivo\\\",\\\"detalles\\\":[{\\\"id_producto\\\":3,\\\"cantidad\\\":2,\\\"precio_unitario\\\":220000}]}\"', '127.0.0.1', '2025-12-01 23:06:36'),
(136, 2, 'crear', 'Ventas', 'pedro pascal ejecutó crear en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":2,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":4,\\\"cantidad\\\":1,\\\"precio_unitario\\\":350000}]}\"', '127.0.0.1', '2025-12-01 23:08:34'),
(137, 2, 'consultar', 'Ventas', 'pedro pascal ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 23:08:51'),
(138, 2, 'eliminar', 'Ventas', 'pedro pascal ejecutó eliminar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 23:09:10'),
(139, 2, 'consultar', 'Ventas', 'pedro pascal ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 23:09:17'),
(140, 2, 'actualizar', 'Ventas', 'pedro pascal ejecutó actualizar en Ventas', NULL, '\"{\\\"id_cliente\\\":12343554,\\\"id_usuario\\\":2,\\\"fecha\\\":\\\"2025-11-23\\\",\\\"metodo_pago\\\":\\\"nequi\\\",\\\"detalles\\\":[{\\\"id_producto\\\":4,\\\"cantidad\\\":1,\\\"precio_unitario\\\":350000}]}\"', '127.0.0.1', '2025-12-01 23:09:38'),
(141, 2, 'crear', 'Auth', 'pedro pascal ejecutó crear en Auth', NULL, NULL, '127.0.0.1', '2025-12-01 23:11:39'),
(142, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-12-01 23:11:53'),
(143, 1, 'consultar', 'Reportes', 'Super Administrador ejecutó consultar en Reportes', NULL, NULL, '127.0.0.1', '2025-12-01 23:11:54'),
(144, 1, 'consultar', 'Pedidos', 'Super Administrador ejecutó consultar en Pedidos', NULL, NULL, '127.0.0.1', '2025-12-01 23:11:54'),
(145, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 23:12:04'),
(146, 1, 'consultar', 'Ventas', 'Super Administrador ejecutó consultar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 23:12:20'),
(147, 1, 'eliminar', 'Ventas', 'Super Administrador ejecutó eliminar en Ventas', NULL, NULL, '127.0.0.1', '2025-12-01 23:13:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carritos`
--

CREATE TABLE `carritos` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `carritos`
--

INSERT INTO `carritos` (`id`, `cliente_id`, `creado_en`, `actualizado_en`) VALUES
(1, 1, '2025-11-20 16:11:37', '2025-11-20 16:11:37');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito_items`
--

CREATE TABLE `carrito_items` (
  `id` int(11) NOT NULL,
  `carrito_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `precio_unitario` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `direccion` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `nombre`, `telefono`, `email`, `direccion`, `created_at`, `updated_at`) VALUES
(1, 'Super Administrador', '3000000000', '', 'N/A', '2025-11-20 16:11:18', NULL),
(2, 'Cliente QA', '3201112233', 'qa@gmail.com', 'N/A', '2025-11-22 01:36:11', '2025-11-22 01:36:11'),
(12343554, 'Juan David', '394045050', 'juan@gmail.com', 'cr 10a #67-90', '2025-12-01 21:31:45', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compras`
--

CREATE TABLE `compras` (
  `id` int(11) NOT NULL,
  `proveedor_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `total` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra_detalles`
--

CREATE TABLE `compra_detalles` (
  `id` int(11) NOT NULL,
  `compra_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cupones`
--

CREATE TABLE `cupones` (
  `id` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `tipo` enum('porcentaje','valor_fijo') NOT NULL,
  `valor` decimal(12,2) NOT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `cantidad_usos` int(11) DEFAULT 1,
  `usos_realizados` int(11) DEFAULT 0,
  `minimo_compra` decimal(12,2) DEFAULT 0.00,
  `activo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direcciones`
--

CREATE TABLE `direcciones` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `nombre` varchar(150) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `ciudad` varchar(120) DEFAULT NULL,
  `direccion` text NOT NULL,
  `referencia` text DEFAULT NULL,
  `es_principal` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `direcciones`
--

INSERT INTO `direcciones` (`id`, `cliente_id`, `nombre`, `telefono`, `ciudad`, `direccion`, `referencia`, `es_principal`, `created_at`) VALUES
(1, 1, 'Casa Principal', '3001112233', 'Lorica', 'Calle 10 # 15 - 22', 'Frente al parque', 1, '2025-11-20 17:19:44');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `garantias`
--

CREATE TABLE `garantias` (
  `id` int(11) NOT NULL,
  `venta_detalle_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `motivo` text DEFAULT NULL,
  `estado` enum('pendiente','aprobada','rechazada') DEFAULT 'pendiente',
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_movimientos`
--

CREATE TABLE `inventario_movimientos` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `tipo` enum('entrada','salida','ajuste') NOT NULL,
  `cantidad` int(11) NOT NULL,
  `motivo` text DEFAULT NULL,
  `usuario_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `inventario_movimientos`
--

INSERT INTO `inventario_movimientos` (`id`, `producto_id`, `tipo`, `cantidad`, `motivo`, `usuario_id`, `created_at`) VALUES
(1, 4, 'salida', 2, 'Pedido #1', 1, '2025-11-20 17:37:02'),
(2, 4, 'salida', 1, 'Pedido #2', 1, '2025-11-21 01:49:43'),
(3, 4, 'salida', 2, 'Pedido #3', 1, '2025-11-22 21:20:22'),
(4, 12, 'salida', 1, 'Venta #2', 1, '2025-11-30 22:10:45'),
(5, 11, 'salida', 2, 'Venta #2', 1, '2025-11-30 22:10:45'),
(6, 12, 'salida', 1, 'Venta #3', 1, '2025-11-30 23:22:33'),
(7, 11, 'salida', 2, 'Venta #3', 1, '2025-11-30 23:22:33'),
(8, 5, 'salida', 2, 'Venta #5', 1, '2025-11-30 23:40:58'),
(13, 3, 'salida', 2, 'Venta #7', 2, '2025-12-01 22:13:51');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `metodos_pago`
--

CREATE TABLE `metodos_pago` (
  `id` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `metodos_pago`
--

INSERT INTO `metodos_pago` (`id`, `nombre`, `tipo`, `activo`) VALUES
(1, 'Efectivo', 'fisico', 1),
(2, 'Nequi', 'digital', 1),
(3, 'Tarjeta', 'datafono', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_19_145016_create_personal_access_tokens_table', 1),
(5, '2025_11_22_143157_create_pedido_trackings_table', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones`
--

CREATE TABLE `notificaciones` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `tipo` varchar(120) DEFAULT NULL,
  `mensaje` text DEFAULT NULL,
  `leido` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `direccion_id` int(11) NOT NULL,
  `cupon_id` int(11) DEFAULT NULL,
  `metodo_pago_id` int(11) NOT NULL,
  `estado` enum('pendiente','confirmado','pagado','enviado','entregado','cancelado') DEFAULT 'pendiente',
  `notas` text DEFAULT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `descuento` decimal(12,2) DEFAULT 0.00,
  `total` decimal(12,2) NOT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id`, `cliente_id`, `direccion_id`, `cupon_id`, `metodo_pago_id`, `estado`, `notas`, `subtotal`, `descuento`, `total`, `creado_en`, `actualizado_en`) VALUES
(1, 1, 1, NULL, 1, 'enviado', 'Entrega rápida', 700000.00, 0.00, 700000.00, '2025-11-20 17:37:02', '2025-11-23 02:17:38'),
(2, 1, 1, NULL, 1, 'pendiente', 'Prueba auditoría', 350000.00, 0.00, 350000.00, '2025-11-21 01:49:43', '2025-11-21 01:49:43'),
(3, 1, 1, NULL, 1, 'enviado', NULL, 700000.00, 0.00, 700000.00, '2025-11-23 02:20:22', '2025-11-23 02:21:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido_items`
--

CREATE TABLE `pedido_items` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `pedido_items`
--

INSERT INTO `pedido_items` (`id`, `pedido_id`, `producto_id`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
(1, 1, 4, 2, 350000.00, 700000.00),
(2, 2, 4, 1, 350000.00, 350000.00),
(3, 3, 4, 2, 350000.00, 700000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido_trackings`
--

CREATE TABLE `pedido_trackings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pedido_id` bigint(20) UNSIGNED NOT NULL,
  `estado` varchar(50) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pedido_trackings`
--

INSERT INTO `pedido_trackings` (`id`, `usuario_id`, `pedido_id`, `estado`, `descripcion`, `creado_en`) VALUES
(1, NULL, 1, 'en_camino', 'El pedido salió del almacén', '2025-11-22 21:50:03'),
(2, NULL, 1, 'empacado', 'El pedido fue empacado y está listo para envío', '2025-11-22 17:51:35'),
(3, 1, 1, 'en_revision', 'Pedido revisado por control de calidad', '2025-11-22 20:37:14'),
(4, 1, 1, 'en_revision', 'Pedido revisado por control de calidad', '2025-11-22 20:39:26'),
(5, 1, 1, 'en_revision', 'Pedido revisado por control de calidad', '2025-11-22 21:08:16'),
(6, 1, 1, 'en_revision', 'Pedido revisado por control de calidad', '2025-11-23 02:14:32'),
(7, 1, 1, 'confirmado', 'Pedido revisado por control de calidad', '2025-11-23 02:16:08'),
(8, 1, 1, 'enviado', 'Pedido enviado al cliente', '2025-11-23 02:17:38'),
(9, 1, 3, 'confirmado', 'Pedido revisado y confirmado', '2025-11-23 02:21:19'),
(10, 1, 3, 'enviado', 'Pedido enviado al cliente', '2025-11-23 02:21:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos`
--

CREATE TABLE `permisos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `permisos`
--

INSERT INTO `permisos` (`id`, `nombre`, `descripcion`, `created_at`, `updated_at`) VALUES
(1, 'gestionar_productos', 'Permiso para gestionar_productos', '2025-11-20 02:37:28', '2025-11-20 02:37:28'),
(2, 'gestionar_inventario', 'Permiso para gestionar_inventario', '2025-11-20 02:37:28', '2025-11-20 02:37:28'),
(3, 'gestionar_compras', 'Permiso para gestionar_compras', '2025-11-20 02:37:28', '2025-11-20 02:37:28'),
(4, 'gestionar_ventas', 'Permiso para gestionar_ventas', '2025-11-20 02:37:28', '2025-11-20 02:37:28'),
(5, 'gestionar_servicios', 'Permiso para gestionar_servicios', '2025-11-20 02:37:28', '2025-11-20 02:37:28'),
(6, 'gestionar_clientes', 'Permiso para gestionar_clientes', '2025-11-20 02:37:28', '2025-11-20 02:37:28'),
(7, 'gestionar_proveedores', 'Permiso para gestionar_proveedores', '2025-11-20 02:37:29', '2025-11-20 02:37:29'),
(8, 'generar_reportes', 'Permiso para generar_reportes', '2025-11-20 02:37:29', '2025-11-20 02:37:29'),
(9, 'ver_reportes_financieros', 'Puede ver todo tipo de reportes financieros', '2025-11-20 21:26:28', '2025-11-20 21:26:28'),
(10, 'ver_estadisticas', 'Puede ver estadísticas del negocio', '2025-11-20 21:26:28', '2025-11-20 21:26:28'),
(11, 'realizar_venta', NULL, '2025-12-01 22:16:31', '2025-12-01 22:16:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth_token', '38b082eac16b87b0c44413111b9b2b47e9c92e65cc84837e9805fc5498192cb3', '[\"*\"]', '2025-11-20 03:41:11', NULL, '2025-11-20 02:42:01', '2025-11-20 03:41:11'),
(2, 'App\\Models\\User', 1, 'auth_token', '1cdd65be17ca474a33576cab48a99bf5da69d044c985bdcf433cca9669532ab6', '[\"*\"]', '2025-11-20 04:26:50', NULL, '2025-11-20 03:44:35', '2025-11-20 04:26:50'),
(3, 'App\\Models\\User', 1, 'auth_token', 'c02fb5076cc2e969f6cab3406c34a5933b5054f2c8c75db519b6e1bad4e2c7c7', '[\"*\"]', '2025-11-20 06:53:35', NULL, '2025-11-20 05:57:53', '2025-11-20 06:53:35'),
(4, 'App\\Models\\User', 1, 'auth_token', '85770136808266f5fd1c5391040e6a61cc3a9ff77e335e9b8e1cfedebeb209f1', '[\"*\"]', '2025-11-20 22:37:20', NULL, '2025-11-20 20:59:59', '2025-11-20 22:37:20'),
(5, 'App\\Models\\User', 1, 'auth_token', 'a15bc7c33662bc86aa10560fe7fecc2f3a949fa3232eedbbdcdcf5769181bc3c', '[\"*\"]', '2025-11-20 23:23:08', NULL, '2025-11-20 23:17:05', '2025-11-20 23:23:08'),
(6, 'App\\Models\\User', 1, 'auth_token', '185fedeaaff93d62f8f9fb28e5c0897f65b02bf3e745db34d77686b5e02b2134', '[\"*\"]', '2025-11-21 04:39:54', NULL, '2025-11-21 03:30:53', '2025-11-21 04:39:54'),
(7, 'App\\Models\\User', 1, 'auth_token', '4da4d5e0401c2b1ed25ff2676cd3eb7a26e3b07af592908d0f9a5d44156791e2', '[\"*\"]', '2025-11-21 22:40:00', NULL, '2025-11-21 06:44:37', '2025-11-21 22:40:00'),
(8, 'App\\Models\\User', 1, 'auth_token', '7e20db80929338e3e065d17a0451995d85a6f1d4dc49d334b4d11a231bb8f2bd', '[\"*\"]', '2025-11-21 23:06:06', NULL, '2025-11-21 22:39:51', '2025-11-21 23:06:06'),
(9, 'App\\Models\\User', 1, 'auth_token', '016364bb156f0846a13a730bb4c26b290d7e6fc3a5677d6f4bb5023283e19bea', '[\"*\"]', NULL, NULL, '2025-11-21 23:03:23', '2025-11-21 23:03:23'),
(10, 'App\\Models\\User', 1, 'auth_token', '79c114ca1b035de9285994ee2c515310fad20c3b8f7e7316b3979c7b72b0a0df', '[\"*\"]', '2025-11-22 01:37:30', NULL, '2025-11-22 01:30:03', '2025-11-22 01:37:30'),
(11, 'App\\Models\\User', 1, 'auth_token', '62cfb4a22fffafd575c698d401a96450b369fbe2ddbc5bced8f7fcf2446ad970', '[\"*\"]', '2025-11-23 00:41:36', NULL, '2025-11-22 01:55:29', '2025-11-23 00:41:36'),
(12, 'App\\Models\\User', 1, 'auth_token', '89626f62b673c8ada098a1c439b6608182bd16c316ce3701b3e3cc25bc0734ba', '[\"*\"]', '2025-11-23 01:22:15', NULL, '2025-11-23 00:51:08', '2025-11-23 01:22:15'),
(13, 'App\\Models\\User', 1, 'auth_token', '324725258e1a382ae7bef0cd27deab89a73255db5fb40de23d1c978454279b91', '[\"*\"]', '2025-11-23 03:45:49', NULL, '2025-11-23 02:11:47', '2025-11-23 03:45:49'),
(15, 'App\\Models\\User', 1, 'auth_token', '7b6d9f23a441e91123b934701b913ffee7da095b31358a5e83eb1506bd9ca1c7', '[\"*\"]', '2025-12-02 04:04:08', NULL, '2025-12-01 01:52:24', '2025-12-02 04:04:08'),
(18, 'App\\Models\\User', 1, 'auth_token', '123e0d3a909db4aa8e2ddd2bfc50badba521ab46ea631e796272251a9772fa01', '[\"*\"]', '2025-12-02 04:13:33', NULL, '2025-12-02 04:11:52', '2025-12-02 04:13:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `categoria` varchar(150) DEFAULT NULL,
  `marca` varchar(150) DEFAULT NULL,
  `modelo` varchar(150) DEFAULT NULL,
  `codigo` varchar(80) DEFAULT NULL,
  `precio` decimal(12,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `stock_minimo` int(11) DEFAULT 5,
  `seo_slug` varchar(200) DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `categoria`, `marca`, `modelo`, `codigo`, `precio`, `stock`, `stock_minimo`, `seo_slug`, `estado`, `created_at`, `updated_at`) VALUES
(3, 'Alternador Mazda', NULL, 'electrico', NULL, NULL, 'ALT-MZ-01', 220000.00, 4, 0, 'alternador-mazda-alt-mz-01', 'activo', '2025-11-20 06:53:36', '2025-12-02 03:13:51'),
(4, 'Batería Bosch', NULL, 'baterias', NULL, NULL, 'BAT-001', 350000.00, 5, 0, 'bateria-bosch-bat-001', 'activo', '2025-11-20 21:01:01', '2025-12-02 04:13:33'),
(5, 'Alternador Toyota', NULL, 'electricos', NULL, NULL, 'ALT-TY-10', 280000.00, 6, 0, 'alternador-toyota-alt-ty-10', 'activo', '2025-11-21 03:53:26', '2025-12-01 04:40:58'),
(6, 'Alternador Premium', NULL, 'electrico', NULL, NULL, 'ALT-PRE-01', 260000.00, 3, 0, 'alternador-premium-alt-pre-01', 'activo', '2025-11-21 06:49:12', '2025-11-21 06:49:12'),
(7, 'TEST AUDITORIA', NULL, 'test', NULL, NULL, 'AUD-001', 10000.00, 1, 0, 'test-auditoria-aud-001', 'activo', '2025-11-21 07:21:26', '2025-11-21 07:21:26'),
(8, 'TEST-AUDITORIA', NULL, 'test', NULL, NULL, 'AUD-TEST', 1000.00, 1, 0, 'test-auditoria-aud-test', 'activo', '2025-11-21 18:47:32', '2025-11-21 18:47:32'),
(9, 'AUDITORIA-FINAL', NULL, 'auditoria', NULL, NULL, 'AUD-FIN-2', 50000.00, 1, 0, 'auditoria-final-aud-fin-2', 'activo', '2025-11-21 21:14:34', '2025-11-21 21:14:34'),
(10, 'Producto Test', NULL, 'test', NULL, NULL, 'PTEST-01', 12345.00, 10, 0, 'producto-test-ptest-01', 'activo', '2025-11-21 23:03:42', '2025-11-21 23:03:42'),
(11, 'Producto QA', NULL, 'qa', NULL, NULL, 'QA-01', 9999.00, 1, 0, 'producto-qa-qa-01', 'activo', '2025-11-22 01:35:25', '2025-12-01 04:22:33'),
(12, 'QA Producto', NULL, 'qa', NULL, NULL, 'QA-PROD', 12345.00, 3, 0, 'qa-producto-qa-prod', 'activo', '2025-11-22 02:00:30', '2025-12-01 04:22:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto_imagenes`
--

CREATE TABLE `producto_imagenes` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `ruta` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `principal` tinyint(1) DEFAULT 0,
  `orden` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'activo',
  `nit` varchar(50) DEFAULT NULL,
  `contacto` varchar(100) DEFAULT NULL,
  `creado_en` timestamp NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `documento` varchar(40) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `proveedores`
--

INSERT INTO `proveedores` (`id`, `nombre`, `telefono`, `email`, `direccion`, `estado`, `nit`, `contacto`, `creado_en`, `actualizado_en`, `documento`, `created_at`, `updated_at`) VALUES
(1, 'Bosch', '3140000000', 'contacto@bosch.com', 'Zona Industrial 12', 'activo', NULL, NULL, '2025-11-20 22:44:09', '2025-11-20 22:44:09', NULL, '2025-11-20 22:44:09', NULL),
(2, 'Bosch', '3140000000', 'contacto@bosch.com', 'Zona Industrial 12', 'activo', NULL, NULL, '2025-11-20 22:53:46', '2025-11-20 22:53:46', NULL, '2025-11-20 22:53:46', NULL),
(3, 'Proveedor Test', '3201112233', NULL, NULL, 'activo', NULL, NULL, '2025-11-21 18:04:32', '2025-11-21 18:04:32', NULL, '2025-11-21 18:04:32', NULL),
(4, 'Proveedor QA', '3125558899', NULL, NULL, 'activo', NULL, NULL, '2025-11-21 20:36:28', '2025-11-21 20:36:28', NULL, '2025-11-21 20:36:28', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `nombre`, `descripcion`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', 'Control total del sistema', '2025-11-20 02:36:48', '2025-11-20 02:36:48'),
(2, 'admin', 'Administra módulos críticos', '2025-11-20 02:36:48', '2025-11-20 02:36:48'),
(3, 'vendedor', 'Gestiona ventas e interacción con clientes', '2025-11-20 02:36:48', '2025-11-20 02:36:48'),
(4, 'tecnico', 'Gestiona servicios técnicos', '2025-11-20 02:36:48', '2025-11-20 02:36:48'),
(5, 'gerente', 'Gerente general del almacén', '2025-11-20 21:26:10', '2025-11-20 21:26:10');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol_permiso`
--

CREATE TABLE `rol_permiso` (
  `rol_id` int(11) NOT NULL,
  `permiso_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `rol_permiso`
--

INSERT INTO `rol_permiso` (`rol_id`, `permiso_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 11),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(2, 6),
(2, 7),
(2, 8),
(3, 11),
(5, 9),
(5, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `tecnico_id` int(11) DEFAULT NULL,
  `vehiculo` varchar(150) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('pendiente','en_proceso','finalizado','entregado') DEFAULT 'pendiente',
  `fecha_ingreso` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_salida` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id`, `cliente_id`, `tecnico_id`, `vehiculo`, `descripcion`, `estado`, `fecha_ingreso`, `fecha_salida`) VALUES
(1, 1, 1, 'Mazda 3', 'Revisión general', 'pendiente', '2025-11-21 20:37:11', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicio_imagenes`
--

CREATE TABLE `servicio_imagenes` (
  `id` int(11) NOT NULL,
  `servicio_id` int(11) NOT NULL,
  `ruta` varchar(255) DEFAULT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('3xB6YUmhpHMbPqIMgxfNuwOFkXBaRBxDvmTBS9gY', NULL, '127.0.0.1', 'PostmanRuntime/7.50.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHdMMHBtZU9SNFpWbXc2bDNZZkgwM1ZxcEJTMTN0b0w3QlNDeFVHVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764540614);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `tipo_documento` varchar(10) DEFAULT NULL,
  `documento` varchar(30) DEFAULT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo',
  `mfa_enabled` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `email`, `password`, `telefono`, `direccion`, `tipo_documento`, `documento`, `foto_perfil`, `estado`, `mfa_enabled`, `created_at`, `updated_at`) VALUES
(1, 'Super Administrador', 'superadmin@example.com', '$2y$12$kYkxlGvjbJihQ17F51GhCuMTJna.fikWdjFkL9GDhwTrPRbsoFuCW', NULL, NULL, NULL, NULL, NULL, 'activo', 0, '2025-11-20 02:37:30', '2025-11-20 02:37:30'),
(2, 'pedro pascal', 'pedro@gmail.com', 'pedro123456', '3040404040', 'sdsffdsd', 'cedula', 'eretetrr', NULL, 'activo', 0, '2025-12-01 21:55:41', '2025-12-01 21:57:58');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_rol`
--

CREATE TABLE `usuario_rol` (
  `usuario_id` int(11) NOT NULL,
  `rol_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `usuario_rol`
--

INSERT INTO `usuario_rol` (`usuario_id`, `rol_id`) VALUES
(1, 1),
(2, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `total` decimal(12,2) NOT NULL,
  `metodo_pago` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id`, `cliente_id`, `usuario_id`, `fecha`, `total`, `metodo_pago`) VALUES
(1, 2, 1, '2025-11-30 05:00:00', 100000.00, 'efectivo'),
(2, 2, 1, '2025-11-30 05:00:00', 71000.00, 'efectivo'),
(3, 2, 1, '2025-11-30 05:00:00', 71000.00, 'nequi'),
(5, 2, 1, '2025-11-30 05:00:00', 36000.00, 'nequi'),
(7, 12343554, 2, '2025-11-23 05:00:00', 440000.00, 'efectivo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta_detalles`
--

CREATE TABLE `venta_detalles` (
  `id` int(11) NOT NULL,
  `venta_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `venta_detalles`
--

INSERT INTO `venta_detalles` (`id`, `venta_id`, `producto_id`, `cantidad`, `precio`, `subtotal`) VALUES
(1, 2, 12, 1, 35000.00, 35000.00),
(2, 2, 11, 2, 18000.00, 36000.00),
(3, 3, 12, 1, 35000.00, 35000.00),
(4, 3, 11, 2, 18000.00, 36000.00),
(5, 5, 5, 2, 18000.00, 36000.00),
(10, 7, 3, 2, 220000.00, 440000.00);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `carritos`
--
ALTER TABLE `carritos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Indices de la tabla `carrito_items`
--
ALTER TABLE `carrito_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carrito_id` (`carrito_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `compras`
--
ALTER TABLE `compras`
  ADD PRIMARY KEY (`id`),
  ADD KEY `proveedor_id` (`proveedor_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `compra_detalles`
--
ALTER TABLE `compra_detalles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `compra_id` (`compra_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `cupones`
--
ALTER TABLE `cupones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `direcciones`
--
ALTER TABLE `direcciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `garantias`
--
ALTER TABLE `garantias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `venta_detalle_id` (`venta_detalle_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Indices de la tabla `inventario_movimientos`
--
ALTER TABLE `inventario_movimientos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `producto_id` (`producto_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indices de la tabla `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `metodos_pago`
--
ALTER TABLE `metodos_pago`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `cliente_id` (`cliente_id`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `direccion_id` (`direccion_id`),
  ADD KEY `cupon_id` (`cupon_id`),
  ADD KEY `metodo_pago_id` (`metodo_pago_id`);

--
-- Indices de la tabla `pedido_items`
--
ALTER TABLE `pedido_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedido_id` (`pedido_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `pedido_trackings`
--
ALTER TABLE `pedido_trackings`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `producto_imagenes`
--
ALTER TABLE `producto_imagenes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `rol_permiso`
--
ALTER TABLE `rol_permiso`
  ADD PRIMARY KEY (`rol_id`,`permiso_id`),
  ADD KEY `permiso_id` (`permiso_id`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `tecnico_id` (`tecnico_id`);

--
-- Indices de la tabla `servicio_imagenes`
--
ALTER TABLE `servicio_imagenes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `servicio_id` (`servicio_id`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD PRIMARY KEY (`usuario_id`,`rol_id`),
  ADD KEY `rol_id` (`rol_id`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `venta_detalles`
--
ALTER TABLE `venta_detalles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `venta_id` (`venta_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=148;

--
-- AUTO_INCREMENT de la tabla `carritos`
--
ALTER TABLE `carritos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `carrito_items`
--
ALTER TABLE `carrito_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12343555;

--
-- AUTO_INCREMENT de la tabla `compras`
--
ALTER TABLE `compras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `compra_detalles`
--
ALTER TABLE `compra_detalles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cupones`
--
ALTER TABLE `cupones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `direcciones`
--
ALTER TABLE `direcciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `garantias`
--
ALTER TABLE `garantias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `inventario_movimientos`
--
ALTER TABLE `inventario_movimientos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `metodos_pago`
--
ALTER TABLE `metodos_pago`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `pedido_items`
--
ALTER TABLE `pedido_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `pedido_trackings`
--
ALTER TABLE `pedido_trackings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `permisos`
--
ALTER TABLE `permisos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `producto_imagenes`
--
ALTER TABLE `producto_imagenes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `servicio_imagenes`
--
ALTER TABLE `servicio_imagenes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `venta_detalles`
--
ALTER TABLE `venta_detalles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `carritos`
--
ALTER TABLE `carritos`
  ADD CONSTRAINT `carritos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);

--
-- Filtros para la tabla `carrito_items`
--
ALTER TABLE `carrito_items`
  ADD CONSTRAINT `carrito_items_ibfk_1` FOREIGN KEY (`carrito_id`) REFERENCES `carritos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carrito_items_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `compras`
--
ALTER TABLE `compras`
  ADD CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`),
  ADD CONSTRAINT `compras_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `compra_detalles`
--
ALTER TABLE `compra_detalles`
  ADD CONSTRAINT `compra_detalles_ibfk_1` FOREIGN KEY (`compra_id`) REFERENCES `compras` (`id`),
  ADD CONSTRAINT `compra_detalles_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `direcciones`
--
ALTER TABLE `direcciones`
  ADD CONSTRAINT `direcciones_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);

--
-- Filtros para la tabla `garantias`
--
ALTER TABLE `garantias`
  ADD CONSTRAINT `garantias_ibfk_1` FOREIGN KEY (`venta_detalle_id`) REFERENCES `venta_detalles` (`id`),
  ADD CONSTRAINT `garantias_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);

--
-- Filtros para la tabla `inventario_movimientos`
--
ALTER TABLE `inventario_movimientos`
  ADD CONSTRAINT `inventario_movimientos_ibfk_1` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`),
  ADD CONSTRAINT `inventario_movimientos_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD CONSTRAINT `notificaciones_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `notificaciones_ibfk_2` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`direccion_id`) REFERENCES `direcciones` (`id`),
  ADD CONSTRAINT `pedidos_ibfk_3` FOREIGN KEY (`cupon_id`) REFERENCES `cupones` (`id`),
  ADD CONSTRAINT `pedidos_ibfk_4` FOREIGN KEY (`metodo_pago_id`) REFERENCES `metodos_pago` (`id`);

--
-- Filtros para la tabla `pedido_items`
--
ALTER TABLE `pedido_items`
  ADD CONSTRAINT `pedido_items_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pedido_items_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `producto_imagenes`
--
ALTER TABLE `producto_imagenes`
  ADD CONSTRAINT `producto_imagenes_ibfk_1` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `rol_permiso`
--
ALTER TABLE `rol_permiso`
  ADD CONSTRAINT `rol_permiso_ibfk_1` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`),
  ADD CONSTRAINT `rol_permiso_ibfk_2` FOREIGN KEY (`permiso_id`) REFERENCES `permisos` (`id`);

--
-- Filtros para la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD CONSTRAINT `servicios_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `servicios_ibfk_2` FOREIGN KEY (`tecnico_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `servicio_imagenes`
--
ALTER TABLE `servicio_imagenes`
  ADD CONSTRAINT `servicio_imagenes_ibfk_1` FOREIGN KEY (`servicio_id`) REFERENCES `servicios` (`id`);

--
-- Filtros para la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD CONSTRAINT `usuario_rol_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `usuario_rol_ibfk_2` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`);

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `ventas_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `venta_detalles`
--
ALTER TABLE `venta_detalles`
  ADD CONSTRAINT `venta_detalles_ibfk_1` FOREIGN KEY (`venta_id`) REFERENCES `ventas` (`id`),
  ADD CONSTRAINT `venta_detalles_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
