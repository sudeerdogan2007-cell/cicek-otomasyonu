USE [Çiçek_Otomasyonu];
GO

CREATE OR ALTER PROCEDURE dbo.sp_KategoriEkle
    @Kategori_adi NVARCHAR(100),
    @Aciklama     NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Kategoriler (Kategori_adi, Aciklama)
    VALUES (@Kategori_adi, @Aciklama);
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_KategorileriListele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT Kategori_id, Kategori_adi, Aciklama
    FROM dbo.Kategoriler
    ORDER BY Kategori_adi;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_KategoriGuncelle
    @Kategori_id  INT,
    @Kategori_adi NVARCHAR(100),
    @Aciklama     NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Kategoriler
    SET Kategori_adi = @Kategori_adi,
        Aciklama     = @Aciklama
    WHERE Kategori_id = @Kategori_id;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_KategoriSil
    @Kategori_id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM dbo.Urunler WHERE Kategori_Id = @Kategori_id)
    BEGIN
        THROW 50001, N'Bu kategoriye bağlı ürünler var. Önce ürünleri silmelisin.', 1;
    END;

    DELETE FROM dbo.Kategoriler
    WHERE Kategori_id = @Kategori_id;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_TedarikciEkle
    @Firma_Adi    NVARCHAR(120),
    @Yetkili_Kisi NVARCHAR(100),
    @Telefon      VARCHAR(20),
    @Sehir        NVARCHAR(60)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Tedarikciler (Firma_Adi, Yetkili_Kisi, Telefon, Sehir)
    VALUES (@Firma_Adi, @Yetkili_Kisi, @Telefon, @Sehir);
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_TedarikcileriListele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT [Tedarikçi_İd], Firma_Adi, Yetkili_Kisi, Telefon, Sehir
    FROM dbo.Tedarikciler
    ORDER BY Firma_Adi;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_TedarikciGuncelle
    @Tedarikçi_İd INT,
    @Firma_Adi    NVARCHAR(120),
    @Yetkili_Kisi NVARCHAR(100),
    @Telefon      VARCHAR(20),
    @Sehir        NVARCHAR(60)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Tedarikciler
    SET Firma_Adi    = @Firma_Adi,
        Yetkili_Kisi = @Yetkili_Kisi,
        Telefon      = @Telefon,
        Sehir        = @Sehir
    WHERE [Tedarikçi_İd] = @Tedarikçi_İd;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_TedarikciSil
    @Tedarikçi_İd INT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM dbo.Urunler WHERE Tedarikci_Id = @Tedarikçi_İd)
    BEGIN
        THROW 50002, N'Bu tedarikçiye bağlı ürünler var. Önce ürünleri silmelisin.', 1;
    END;

    DELETE FROM dbo.Tedarikciler
    WHERE [Tedarikçi_İd] = @Tedarikçi_İd;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_UrunEkle
    @Kategori_Id  INT,
    @Tedarikçi_İd INT,
    @Urun_Adı     NVARCHAR(150),
    @Birim_Fiyat  DECIMAL(10,2),
    @Stok_Adedi   INT,
    @Aktif_mi     BIT = 1
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Urunler
        (Kategori_Id, Tedarikci_Id, [Urun_Adı], Birim_Fiyat, Stok_Adedi, Aktif_mi)
    VALUES
        (@Kategori_Id, @Tedarikçi_İd, @Urun_Adı, @Birim_Fiyat, @Stok_Adedi, @Aktif_mi);
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_UrunleriListele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT u.Urun_Id,
           u.Kategori_Id,
           k.Kategori_adi,
           u.Tedarikci_Id,
           t.Firma_Adi,
           u.[Urun_Adı],
           u.Birim_Fiyat,
           u.Stok_Adedi,
           u.Aktif_mi
    FROM dbo.Urunler u
    INNER JOIN dbo.Kategoriler k ON k.Kategori_id = u.Kategori_Id
    INNER JOIN dbo.Tedarikciler t ON t.[Tedarikçi_İd] = u.Tedarikci_Id
    ORDER BY u.[Urun_Adı];
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_UrunGuncelle
    @Urun_Id      INT,
    @Kategori_Id  INT,
    @Tedarikçi_İd INT,
    @Urun_Adı     NVARCHAR(150),
    @Birim_Fiyat  DECIMAL(10,2),
    @Stok_Adedi   INT,
    @Aktif_mi     BIT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Urunler
    SET Kategori_Id  = @Kategori_Id,
        Tedarikci_Id = @Tedarikçi_İd,
        [Urun_Adı]   = @Urun_Adı,
        Birim_Fiyat  = @Birim_Fiyat,
        Stok_Adedi   = @Stok_Adedi,
        Aktif_mi     = @Aktif_mi
    WHERE Urun_Id = @Urun_Id;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_UrunSil
    @Urun_Id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM dbo.Siparisler WHERE Urun_Id = @Urun_Id)
    BEGIN
        THROW 50003, N'Bu ürüne bağlı siparişler var. Önce siparişleri silmelisin.', 1;
    END;

    DELETE FROM dbo.Urunler
    WHERE Urun_Id = @Urun_Id;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_MusteriEkle
    @Ad_Soyad NVARCHAR(120),
    @Telefon  VARCHAR(20),
    @Eposta   NVARCHAR(120) = NULL,
    @Adres    NVARCHAR(250)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Musteriler (Ad_Soyad, Telefon, Eposta, Adres)
    VALUES (@Ad_Soyad, @Telefon, @Eposta, @Adres);
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_MusterileriListele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT Musteri_Id, Ad_Soyad, Telefon, Eposta, Adres
    FROM dbo.Musteriler
    ORDER BY Ad_Soyad;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_MusteriGuncelle
    @Musteri_Id INT,
    @Ad_Soyad   NVARCHAR(120),
    @Telefon    VARCHAR(20),
    @Eposta     NVARCHAR(120) = NULL,
    @Adres      NVARCHAR(250)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Musteriler
    SET Ad_Soyad = @Ad_Soyad,
        Telefon  = @Telefon,
        Eposta   = @Eposta,
        Adres    = @Adres
    WHERE Musteri_Id = @Musteri_Id;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_MusteriSil
    @Musteri_Id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM dbo.Siparisler WHERE Musteri_Id = @Musteri_Id)
    BEGIN
        THROW 50004, N'Bu müşteriye bağlı siparişler var. Önce siparişleri silmelisin.', 1;
    END;

    DELETE FROM dbo.Musteriler
    WHERE Musteri_Id = @Musteri_Id;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_SiparisEkle
    @Musteri_Id            INT,
    @Urun_Id               INT,
    @Siparis_Tarihi        DATETIME = NULL,
    @Teslim_Etkinlik_Tarihi DATETIME,
    @Teslim_Adresi         NVARCHAR(250),
    @Kart_Notu             NVARCHAR(300) = NULL,
    @Adet                  INT,
    @Durum                 NVARCHAR(40)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Siparisler
        (Musteri_Id, Urun_Id, Siparis_Tarihi, Teslim_Etkinlik_Tarihi,
         Teslim_Adresi, Kart_Notu, Adet, Durum)
    VALUES
        (@Musteri_Id, @Urun_Id, ISNULL(@Siparis_Tarihi, GETDATE()), @Teslim_Etkinlik_Tarihi,
         @Teslim_Adresi, @Kart_Notu, @Adet, @Durum);
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_SiparisleriListele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT s.Siparis_Id,
           s.Musteri_Id,
           m.Ad_Soyad,
           s.Urun_Id,
           u.[Urun_Adı],
           s.Siparis_Tarihi,
           s.Teslim_Etkinlik_Tarihi,
           s.Teslim_Adresi,
           s.Kart_Notu,
           s.Adet,
           s.Durum
    FROM dbo.Siparisler s
    INNER JOIN dbo.Musteriler m ON m.Musteri_Id = s.Musteri_Id
    INNER JOIN dbo.Urunler u ON u.Urun_Id = s.Urun_Id
    ORDER BY s.Siparis_Id DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_SiparisGuncelle
    @Siparis_Id             INT,
    @Musteri_Id             INT,
    @Urun_Id                INT,
    @Siparis_Tarihi         DATETIME,
    @Teslim_Etkinlik_Tarihi DATETIME,
    @Teslim_Adresi          NVARCHAR(250),
    @Kart_Notu              NVARCHAR(300) = NULL,
    @Adet                   INT,
    @Durum                  NVARCHAR(40)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Siparisler
    SET Musteri_Id             = @Musteri_Id,
        Urun_Id                = @Urun_Id,
        Siparis_Tarihi         = @Siparis_Tarihi,
        Teslim_Etkinlik_Tarihi = @Teslim_Etkinlik_Tarihi,
        Teslim_Adresi          = @Teslim_Adresi,
        Kart_Notu              = @Kart_Notu,
        Adet                   = @Adet,
        Durum                  = @Durum
    WHERE Siparis_Id = @Siparis_Id;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_SiparisSil
    @Siparis_Id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM dbo.Satislar WHERE Siparis_Id = @Siparis_Id)
    BEGIN
        THROW 50005, N'Bu siparişe bağlı satış kaydı var. Önce satışı silmelisin.', 1;
    END;

    DELETE FROM dbo.Siparisler
    WHERE Siparis_Id = @Siparis_Id;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_SatisEkle
    @Siparis_Id    INT,
    @Satis_Tarihi  DATETIME = NULL,
    @Toplam_Tutar  DECIMAL(10,2),
    @Odeme_Yöntemi NVARCHAR(40)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Satislar
        (Siparis_Id, Satis_Tarihi, Toplam_Tutar, [Odeme_Yöntemi])
    VALUES
        (@Siparis_Id, ISNULL(@Satis_Tarihi, GETDATE()), @Toplam_Tutar, @Odeme_Yöntemi);
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_SatislariListele
AS
BEGIN
    SET NOCOUNT ON;

    SELECT s.Satis_Id,
           s.Siparis_Id,
           m.Ad_Soyad,
           u.[Urun_Adı],
           s.Satis_Tarihi,
           s.Toplam_Tutar,
           s.[Odeme_Yöntemi]
    FROM dbo.Satislar s
    INNER JOIN dbo.Siparisler sp ON sp.Siparis_Id = s.Siparis_Id
    INNER JOIN dbo.Musteriler m ON m.Musteri_Id = sp.Musteri_Id
    INNER JOIN dbo.Urunler u ON u.Urun_Id = sp.Urun_Id
    ORDER BY s.Satis_Id DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_SatisGuncelle
    @Satis_Id      INT,
    @Siparis_Id    INT,
    @Satis_Tarihi  DATETIME,
    @Toplam_Tutar  DECIMAL(10,2),
    @Odeme_Yöntemi NVARCHAR(40)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Satislar
    SET Siparis_Id      = @Siparis_Id,
        Satis_Tarihi    = @Satis_Tarihi,
        Toplam_Tutar    = @Toplam_Tutar,
        [Odeme_Yöntemi] = @Odeme_Yöntemi
    WHERE Satis_Id = @Satis_Id;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_SatisSil
    @Satis_Id INT
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM dbo.Satislar
    WHERE Satis_Id = @Satis_Id;
END
GO

