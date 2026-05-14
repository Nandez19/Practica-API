CREATE DATABASE db_licorera;
GO
USE db_licorera;
GO

CREATE TABLE [Distribuidores] (
	[Id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
	[Codigo] NVARCHAR(50) NOT NULL,
	[Nombre] NVARCHAR(100) NOT NULL,
	[Dirreccion] NVARCHAR(300) NOT NULL,
	[Telefono] NVARCHAR(20) NOT NULL,
);

CREATE TABLE [Productos] (
	[Id] INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
	[Codigo] NVARCHAR(50) NOT NULL,
	[Nombre] NVARCHAR(100) NOT NULL,
	[Lote] NVARCHAR(100) NOT NULL,
	[Cantidad] INT NOT NULL,
	[Precio] DECIMAL(10, 2) NOT NULL,
	[Distribuidor] INT NOT NULL REFERENCES [Distribuidores]([Id]),
);

INSERT INTO [Distribuidores] ([Codigo],[Nombre],[Dirreccion], [Telefono])
VALUES ('65468465', 'Pepito Perez', 'Ave 78 # 26 - 59 Sur', '604 5896324');

SELECT * FROM [Distribuidores];