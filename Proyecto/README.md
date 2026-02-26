# Proyecto Alke Wallet

## Descripción general

Este proyecto corresponde al diseño e implementación de una base de datos relacional para Alke Wallet, una billetera digital que permite gestionar usuarios, monedas y transacciones financieras.

El objetivo principal es garantizar la integridad, coherencia y consistencia de los datos, aplicando conceptos fundamentales de bases de datos relacionales como claves primarias, claves foráneas, normalización y transacciones ACID.

---

## Modelo de datos

La base de datos está compuesta por tres entidades principales:

- **Usuario**: representa a cada persona registrada en la wallet.
- **Moneda**: define las monedas disponibles en el sistema.
- **Transacción**: registra los movimientos de dinero entre usuarios.

Las relaciones entre las entidades son:

- Un usuario puede realizar múltiples transacciones (como emisor o receptor).
- Cada transacción pertenece a una moneda específica.
- Cada usuario tiene asociada una moneda principal.

El modelo fue diseñado siguiendo buenas prácticas de diseño relacional.

---

## Normalización

El modelo se encuentra normalizado hasta Tercera Forma Normal (3FN) debido a que:

- Cada tabla posee una clave primaria.
- No existen dependencias parciales.
- No existen dependencias transitivas.
- Los datos de moneda se encuentran separados en una tabla independiente.
- Las transacciones no almacenan datos redundantes de usuario, utilizando claves foráneas.

Esto permite reducir la redundancia y mejorar la integridad de los datos.

---

## Propiedades ACID

La base de datos cumple con las propiedades ACID:

- **Atomicidad**: las transacciones se ejecutan completamente o se revierten mediante COMMIT y ROLLBACK.
- **Consistencia**: se mantienen las reglas de integridad referencial y restricciones CHECK.
- **Aislamiento**: las operaciones se ejecutan de forma controlada dentro de transacciones.
- **Durabilidad**: una vez confirmado un COMMIT, los cambios persisten en la base de datos.

---

## Consultas SQL

El proyecto incluye consultas SQL para:

- Obtener todos los usuarios, monedas y transacciones.
- Obtener la moneda asociada a un usuario específico.
- Obtener los datos completos de un usuario mediante JOIN.
- Obtener el historial de transacciones de un usuario específico.
- Actualizar el correo electrónico de un usuario.
- Eliminar una transacción específica.

Estas consultas pueden ser utilizadas como base para una aplicación web o API REST.

---

## Ejecución del proyecto

1. Ejecutar el archivo `AlkeWallet.sql` en un entorno MySQL o compatible.
2. El script crea la base de datos, las tablas, inserta datos de prueba y ejecuta consultas.
3. Se incluyen ejemplos de transacciones exitosas y fallidas para demostrar el uso de COMMIT y ROLLBACK.

---

## Mejoras futuras

Algunas mejoras que podrían implementarse en versiones futuras del sistema son:

- Validación de saldo disponible antes de realizar una transacción.
- Centralizar la lógica de transferencia en procedimientos almacenados.
- Sincronizar automáticamente el saldo del usuario con cada transacción registrada.
- Implementar control de usuarios y autenticación.

Estas mejoras permitirían simular un sistema financiero más cercano a un entorno real de producción.