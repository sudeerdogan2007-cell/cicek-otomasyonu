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
        FROM inserted i
        INNER JOIN dbo.Urunler u ON u.Urun_Id = i.Urun_Id
        WHERE u.Stok_Adedi < i.Adet
    )
    BEGIN
        THROW 51001, N'Stok yeterli değil, sipariş eklenemedi.', 1;
    END;

    UPDATE u
    SET u.Stok_Adedi = u.Stok_Adedi - i.Adet
    FROM dbo.Urunler u
    INNER JOIN inserted i ON i.Urun_Id = u.Urun_Id;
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
    INNER JOIN deleted d ON d.Urun_Id = u.Urun_Id;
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
