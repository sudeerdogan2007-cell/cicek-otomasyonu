-- Çiçek Otomasyonu - örnek test verileri
-- Tablolara örnek kayıtlar ekler. Önce 01_veritabani_ve_tablolar.sql
-- dosyasını çalıştırmış olmak gerekir.
-- Script tekrar çalıştırılabilir: bir tabloda kayıt varsa o tabloya
-- yeniden ekleme yapmaz. ID'ler sabit yazıldığı için ilişkiler bozulmaz.

USE [Çiçek_Otomasyonu];
GO

-- 1) Kategoriler
IF NOT EXISTS (SELECT 1 FROM dbo.Kategoriler)
BEGIN
    SET IDENTITY_INSERT dbo.Kategoriler ON;

    INSERT INTO dbo.Kategoriler (Kategori_id, Kategori_adi, Aciklama) VALUES
    (1, N'Buketler',        N'Hazır çiçek buketleri'),
    (2, N'Saksı Çiçekleri', N'Saksıda satılan canlı çiçekler'),
    (3, N'Kesme Çiçekler',  N'Adet olarak satılan tek çiçekler'),
    (4, N'Aksesuarlar',     N'Vazo, kart ve hediye aksesuarları');

    SET IDENTITY_INSERT dbo.Kategoriler OFF;
END
GO

-- 2) Tedarikçiler
IF NOT EXISTS (SELECT 1 FROM dbo.Tedarikciler)
BEGIN
    SET IDENTITY_INSERT dbo.Tedarikciler ON;

    INSERT INTO dbo.Tedarikciler ([Tedarikçi_İd], Firma_Adi, Yetkili_Kisi, Telefon, Sehir) VALUES
    (1, N'Gül Bahçesi Çiçekçilik', N'Ayşe Kaya',    '05321112233', N'İstanbul'),
    (2, N'Ege Çiçek Ltd.',         N'Mehmet Demir', '05334445566', N'İzmir'),
    (3, N'Anadolu Sera Ürünleri',  N'Fatma Çelik',  '05357778899', N'Ankara');

    SET IDENTITY_INSERT dbo.Tedarikciler OFF;
END
GO

-- 3) Ürünler (Kategori_Id ve Tedarikci_Id yukarıdaki kayıtların ID'lerine bağlıdır)
IF NOT EXISTS (SELECT 1 FROM dbo.Urunler)
BEGIN
    SET IDENTITY_INSERT dbo.Urunler ON;

    INSERT INTO dbo.Urunler (Urun_Id, Kategori_Id, Tedarikci_Id, Urun_Adı, Birim_Fiyat, Stok_Adedi, Aktif_mi) VALUES
    (1, 1, 1, N'Kırmızı Gül Buketi',    450.00,  25, 1),
    (2, 1, 2, N'Karışık Mevsim Buketi', 600.00,  15, 1),
    (3, 2, 3, N'Orkide Saksı',          350.00,  20, 1),
    (4, 2, 2, N'Barış Çiçeği',          280.00,  18, 1),
    (5, 3, 1, N'Tek Kırmızı Gül',        40.00, 200, 1),
    (6, 3, 3, N'Papatya (Adet)',         15.00, 300, 1),
    (7, 4, 2, N'Cam Vazo',              120.00,  40, 1);

    SET IDENTITY_INSERT dbo.Urunler OFF;
END
GO

-- 4) Müşteriler
IF NOT EXISTS (SELECT 1 FROM dbo.Musteriler)
BEGIN
    SET IDENTITY_INSERT dbo.Musteriler ON;

    INSERT INTO dbo.Musteriler (Musteri_Id, Ad_Soyad, Telefon, Eposta, Adres) VALUES
    (1, N'Ayşe Yılmaz',   '05551112233', N'ayse.yilmaz@gmail.com', N'Kadıköy / İstanbul'),
    (2, N'Emre Koç',      '05552223344', N'emre.koc@gmail.com',    N'Çankaya / Ankara'),
    (3, N'Zeynep Arslan', '05553334455', NULL,                      N'Bornova / İzmir');

    SET IDENTITY_INSERT dbo.Musteriler OFF;
END
GO

-- 5) Siparişler
IF NOT EXISTS (SELECT 1 FROM dbo.Siparisler)
BEGIN
    SET IDENTITY_INSERT dbo.Siparisler ON;

    INSERT INTO dbo.Siparisler
        (Siparis_Id, Musteri_Id, Urun_Id, Siparis_Tarihi, Teslim_Etkinlik_Tarihi, Teslim_Adresi, Kart_Notu, Adet, Durum) VALUES
    (1, 1, 1, '2026-12-10 10:30:00', '2026-12-12 14:00:00', N'Kadıköy / İstanbul', N'İyi ki doğdun!', 1, N'Teslim Edildi'),
    (2, 2, 3, '2026-12-11 09:15:00', '2026-12-13 11:00:00', N'Çankaya / Ankara',   N'Geçmiş olsun, en kısa sürede iyileşmen dileğiyle.', 2, N'Teslim Edildi'),
    (3, 3, 5, '2026-12-12 16:45:00', '2026-12-12 18:00:00', N'Bornova / İzmir',    NULL, 11, N'Teslim Edildi'),
    (4, 1, 2, '2026-12-15 13:20:00', '2026-12-18 10:00:00', N'Kadıköy / İstanbul', N'Yeni yılınız kutlu olsun!', 1, N'Hazırlanıyor');

    SET IDENTITY_INSERT dbo.Siparisler OFF;
END
GO

-- 6) Satışlar (4 numaralı sipariş henüz hazırlanıyor, bu yüzden satış kaydı yok)
IF NOT EXISTS (SELECT 1 FROM dbo.Satislar)
BEGIN
    SET IDENTITY_INSERT dbo.Satislar ON;

    INSERT INTO dbo.Satislar (Satis_Id, Siparis_Id, Satis_Tarihi, Toplam_Tutar, Odeme_Yöntemi) VALUES
    (1, 1, '2026-12-10 10:35:00', 450.00, N'Kredi Kartı'),
    (2, 2, '2026-12-11 09:20:00', 700.00, N'Havale/EFT'),
    (3, 3, '2026-12-12 16:50:00', 440.00, N'Nakit');

    SET IDENTITY_INSERT dbo.Satislar OFF;
END
GO
