CREATE DATABASE ClienteProdutoDB
GO
USE ClienteProdutoDB
GO



CREATE TABLE Cliente(
	Codigo INT PRIMARY KEY,
	Nome VARCHAR(50)
);
GO
CREATE TABLE Produto(
	Codigo INT PRIMARY KEY,
	Nome VARCHAR(50),
	Valor DECIMAL(10, 2)
);
GO
CREATE TABLE Pedido(
	CodigoCliente INT,
	CodigoProduto INT,
	Quantidade INT,
	FOREIGN KEY (CodigoCliente) REFERENCES Cliente(Codigo),
    FOREIGN KEY (CodigoProduto) REFERENCES Produto(Codigo),
);
GO

INSERT INTO Cliente (Codigo, Nome) VALUES
(1, 'Ana Souza'),
(2, 'Carlos Pereira'),
(3, 'Mariana Lima'),
(4, 'João Mendes');

INSERT INTO Produto (Codigo, Nome, Valor) VALUES
(1, 'Notebook Dell', 4500.00),
(2, 'Mouse Sem Fio', 120.50),
(3, 'Teclado Mecânico', 350.00),
(4, 'Monitor 24"', 899.90);

INSERT INTO Pedido (CodigoCliente, CodigoProduto, Quantidade) VALUES
(1, 1, 1), 
(1, 2, 2), 
(2, 4, 1), 
(3, 3, 1), 
(4, 2, 3); 


CREATE FUNCTION fn_RelatorioVendas()
RETURNS TABLE
AS
RETURN
(
	SELECT
		c.Nome AS NomeCliente,
		p.Nome as NomeProduto,
		ped.Quantidade,
		(ped.Quantidade * p.Valor) as ValorTotal,
		GETDATE() as data
		from Pedido ped
		INNER JOIN Cliente c ON ped.CodigoCliente = c.Codigo
		INNER JOIN Produto p ON ped.CodigoProduto = p.Codigo
);
GO
SELECT * from fn_RelatorioVendas()