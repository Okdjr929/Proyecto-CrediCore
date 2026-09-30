USE CrediCore;
GO

-- 1. Creamos el acceso al servidor
CREATE LOGIN AnalistaBI WITH PASSWORD = 'PasswordSeguro2026';
GO

-- 2. Entrada a la base de datos Credicore
CREATE USER AnalistaBI FOR LOGIN AnalistaBI;
GO

-- 3. Sólo tiene permiso para el SELECT a la vista
GRANT SELECT ON vistas.vw_AtencionAlCliente TO AnalistaBI;
GO


UPDATE Operaciones.Creditos
SET estado = 'Inactivo'
WHERE cliente_id BETWEEN 2 AND 10;


SELECT COUNT(*) FROM Operaciones.Clientes;