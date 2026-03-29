CREATE DATABASE Exercicio1
GO
USE Exercicio1
GO

CREATE TABLE Funcionario (
	Codigo INT PRIMARY KEY IDENTITY(1, 1),
	Nome VARCHAR(50), 
	Salario DECIMAL(10, 2)
);

CREATE TABLE Dependente (
	Codigo_Dep INT PRIMARY KEY IDENTITY(1,1),
	Codigo_Funcionario INT,
	Nome_Dependente VARCHAR(50),
	Salario_Dependente DECIMAL(10, 2)
	FOREIGN KEY (Codigo_Funcionario) REFERENCES Funcionario(Codigo)
);

INSERT INTO Funcionario (Nome, Salario) VALUES
('Luis', 5000.00),
('Carlos', 6200.00),
('Fernanda', 4800.00);

INSERT INTO Dependente (Codigo_Funcionario, Nome_Dependente, Salario_Dependente) VALUES
(1, 'Marta', 1500.00),
(1, 'Ana', 1200.00),
(2, 'Joao', 1800.00),
(3, 'Eduardo', 1000.00),
(3, 'Murilo', 900.00);

CREATE FUNCTION fn_funcionariosDep()
RETURNS TABLE
AS
RETURN
(
	SELECT
		f.Nome as Nome_Funcionario,
		d.Nome_Dependente,
		f.Salario as Salario_Funcionario,
		d.Salario_Dependente
		from Funcionario f
		INNER JOIN Dependente d ON f.Codigo = d.Codigo_Funcionario
	);
SELECT * from fn_funcionariosDep()


FUNCTION fn_somaSalarios(
	@CodigoFuncionaro INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
	DECLARE @Total DECIMAL(10,2);
	SELECT @Total - f.Salario + (SUM(d.Salario_Dependente))
	from Funcionario f
	LEFT JOIN Dependente d ON f.Codigo = d.Codigo_Funcionario
	WHERE f.Codigo = @CodigoFuncionario
	GROUP BY f.Salario;
	return @total;
END;
GO
select dbo.fn_somaSalarios(1) as TotalSalarioFunc1
