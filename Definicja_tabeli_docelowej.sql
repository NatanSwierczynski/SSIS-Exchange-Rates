--definicja tabeli docelowej
CREATE TABLE NBP.dbo.KursyWalut (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    DataKursu DATE NOT NULL,
    Waluta NVARCHAR(3) NOT NULL,
    Kurs DECIMAL(18,4) NOT NULL,
    DataPobrania DATETIME NOT NULL DEFAULT GETDATE()
);