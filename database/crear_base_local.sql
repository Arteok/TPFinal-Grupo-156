-- Ejecutar con psql conectado como administrador a la base postgres.
-- Crea únicamente recursos nuevos de la copia de trabajo 156.
-- Si ya existen, se detiene: no borra ni reemplaza bases o usuarios.
\set ON_ERROR_STOP on
CREATE ROLE turnos_156 LOGIN;
\password turnos_156
CREATE DATABASE turnos_156 OWNER turnos_156;
