USE [Çiçek_Otomasyonu];
GO

CREATE OR ALTER TRIGGER dbo.trg_SiparisEkle_StokDusur
ON dbo.Siparisler
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM (
            SELECT Urun_Id, SUM(Adet) AS Adet
            FROM inserted
            GROUP BY Urun_Id
        ) i
        INNER JOIN dbo.Urunler u ON u.Urun_Id = i.Urun_Id
        WHERE u.Stok_Adedi < i.Adet
    )
    BEGIN
        THROW 51001, N'Stok yeterli değil, sipariş eklenemedi.', 1;
    END;

    UPDATE u
    SET u.Stok_Adedi = u.Stok_Adedi - i.Adet
    FROM dbo.Urunler u
    INNER JOIN (
        SELECT Urun_Id, SUM(Adet) AS Adet
        FROM inserted
        GROUP BY Urun_Id
    ) i ON i.Urun_Id = u.Urun_Id;
END
GO

CREATE OR ALTER TRIGGER dbo.trg_SiparisSil_StokGeriEkle
ON dbo.Siparisler
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE u
    SET u.Stok_Adedi = u.Stok_Adedi + d.Adet
    FROM dbo.Urunler u
    INNER JOIN (
        SELECT Urun_Id, SUM(Adet) AS Adet
        FROM deleted
        GROUP BY Urun_Id
    ) d ON d.Urun_Id = u.Urun_Id;
END
GO

CREATE OR ALTER TRIGGER dbo.trg_SiparisGuncelle_StokGuncelle
ON dbo.Siparisler
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT UPDATE(Urun_Id) AND NOT UPDATE(Adet)
    BEGIN
        RETURN;
    END;

    IF EXISTS (
        SELECT 1
        FROM (
            SELECT Urun_Id, SUM(Adet) AS Adet
            FROM inserted
            GROUP BY Urun_Id
        ) y
        INNER JOIN dbo.Urunler u ON u.Urun_Id = y.Urun_Id
        LEFT JOIN (
            SELECT Urun_Id, SUM(Adet) AS Adet
            FROM deleted
            GROUP BY Urun_Id
        ) e ON e.Urun_Id = y.Urun_Id
        WHERE u.Stok_Adedi + ISNULL(e.Adet, 0) < y.Adet
    )
    BEGIN
        THROW 51002, N'Stok yeterli değil, sipariş güncellenemedi.', 1;
    END;

    UPDATE u
    SET u.Stok_Adedi = u.Stok_Adedi + e.Adet
    FROM dbo.Urunler u
    INNER JOIN (
        SELECT Urun_Id, SUM(Adet) AS Adet
        FROM deleted
        GROUP BY Urun_Id
    ) e ON e.Urun_Id = u.Urun_Id;

    UPDATE u
    SET u.Stok_Adedi = u.Stok_Adedi - y.Adet
    FROM dbo.Urunler u
    INNER JOIN (
        SELECT Urun_Id, SUM(Adet) AS Adet
        FROM inserted
        GROUP BY Urun_Id
    ) y ON y.Urun_Id = u.Urun_Id;
END
GO

CREATE OR ALTER TRIGGER dbo.trg_SatisEkle_DurumGuncelle
ON dbo.Satislar
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE s
    SET s.Durum = N'Teslim Edildi'
    FROM dbo.Siparisler s
    INNER JOIN inserted i ON i.Siparis_Id = s.Siparis_Id;
END
GO
