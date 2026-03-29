use master
drop DATABASE ProdutoEstoque

CREATE DATABASE ProdutoEstoque
GO
USE ProdutoEstoque
GO

CREATE TABLE Produtos(
	Codigo INT PRIMARY KEY,
	Nome VARCHAR(30),
	Valor DECIMAL(10,2),
	qtd_estoque INT)

INSERT INTO Produtos(Codigo, Nome, Valor, qtd_estoque) VALUES
(1, 'Camiseta', 25.99, 38),
(2, 'Calca', 89.49 , 25),
(3, 'Computador', 2999.99 , 43),
(4, 'Televisao', 1099.99, 78),
(5, 'Celular', 1599.99, 57),
(6, 'Monitor', 679.00, 87),
(7, 'Tenis', 299.99, 38);
(8, 'Gabinete', 149.99, 2);

CREATE FUNCTION fn_quantEstoqueBaixo (
	@Limite INT)
RETURNS INT
AS
BEGIN
	DECLARE @quant INT;

	SELECT @quant = count(*)
	FROM Produtos
	Where qtd_estoque < @Limite;
	RETURN @quant;
END;
GO
SELECT dbo.fn_quantEstoqueBaixo(10) as QtdAbaixoDoEstoque


CREATE FUNCTION fn_TabQuantEstoqueBaixo (
	@Limite INT)
RETURNS TABLE
AS
RETURN
(
	SELECT codigo, nome, qtd_estoque
	FROM Produtos
	Where qtd_estoque < @Limite
);
GO
SELECT * from dbo.fn_TabQuantEstoqueBaixo(10)
