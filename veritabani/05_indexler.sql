USE [Çiçek_Otomasyonu];
GO

DROP INDEX IF EXISTS IX_Urunler_Kategori_Id ON dbo.Urunler;
GO
CREATE NONCLUSTERED INDEX IX_Urunler_Kategori_Id
ON dbo.Urunler (Kategori_Id)
INCLUDE ([Urun_Adı], Birim_Fiyat, Stok_Adedi, Aktif_mi);
GO

DROP INDEX IF EXISTS IX_Siparisler_Musteri_Id ON dbo.Siparisler;
GO
CREATE NONCLUSTERED INDEX IX_Siparisler_Musteri_Id
ON dbo.Siparisler (Musteri_Id)
INCLUDE (Siparis_Tarihi, Durum, Adet);
GO

DROP INDEX IF EXISTS IX_Satislar_Satis_Tarihi ON dbo.Satislar;
GO
CREATE NONCLUSTERED INDEX IX_Satislar_Satis_Tarihi
ON dbo.Satislar (Satis_Tarihi)
INCLUDE (Toplam_Tutar, [Odeme_Yöntemi]);
GO

DROP INDEX IF EXISTS IX_Musteriler_Ad_Soyad ON dbo.Musteriler;
GO
CREATE NONCLUSTERED INDEX IX_Musteriler_Ad_Soyad
ON dbo.Musteriler (Ad_Soyad)
INCLUDE (Telefon, Eposta);
GO
