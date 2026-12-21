USE [Çiçek_Otomasyonu];
GO

SELECT TOP (1)
       u.[Urun_Adı],
       k.Kategori_adi,
       t.Firma_Adi,
       u.Birim_Fiyat
FROM dbo.Urunler u
JOIN dbo.Kategoriler k ON k.Kategori_id = u.Kategori_Id
JOIN dbo.Tedarikciler t ON t.[Tedarikçi_İd] = u.Tedarikci_Id
ORDER BY u.Birim_Fiyat DESC;
GO

SELECT TOP (1)
       m.Ad_Soyad,
       COUNT(*) AS Siparis_Sayisi,
       SUM(s.Adet) AS Toplam_Urun_Adedi,
       ISNULL(SUM(sa.Toplam_Tutar), 0) AS Toplam_Harcama
FROM dbo.Musteriler m
JOIN dbo.Siparisler s ON s.Musteri_Id = m.Musteri_Id
LEFT JOIN dbo.Satislar sa ON sa.Siparis_Id = s.Siparis_Id
GROUP BY m.Musteri_Id, m.Ad_Soyad
ORDER BY Toplam_Urun_Adedi DESC;
GO

SELECT k.Kategori_adi,
       COUNT(u.Urun_Id) AS Urun_Sayisi,
       AVG(u.Birim_Fiyat) AS Ortalama_Fiyat
FROM dbo.Kategoriler k
LEFT JOIN dbo.Urunler u ON u.Kategori_Id = k.Kategori_id
GROUP BY k.Kategori_id, k.Kategori_adi
ORDER BY Urun_Sayisi DESC, k.Kategori_adi;
GO

SELECT s.Siparis_Id,
       m.Ad_Soyad,
       u.[Urun_Adı],
       s.Adet,
       s.Durum
FROM dbo.Siparisler s
JOIN dbo.Musteriler m ON m.Musteri_Id = s.Musteri_Id
JOIN dbo.Urunler u ON u.Urun_Id = s.Urun_Id
LEFT JOIN dbo.Satislar sa ON sa.Siparis_Id = s.Siparis_Id
WHERE sa.Satis_Id IS NULL
ORDER BY s.Siparis_Id;
GO

SELECT TOP (1)
       u.[Urun_Adı],
       SUM(s.Adet) AS Toplam_Adet
FROM dbo.Siparisler s
JOIN dbo.Urunler u ON u.Urun_Id = s.Urun_Id
GROUP BY u.Urun_Id, u.[Urun_Adı]
ORDER BY Toplam_Adet DESC;
GO

SELECT t.Firma_Adi,
       COUNT(u.Urun_Id) AS Urun_Sayisi,
       ISNULL(SUM(u.Stok_Adedi), 0) AS Toplam_Stok
FROM dbo.Tedarikciler t
LEFT JOIN dbo.Urunler u ON u.Tedarikci_Id = t.[Tedarikçi_İd]
GROUP BY t.[Tedarikçi_İd], t.Firma_Adi
ORDER BY Toplam_Stok DESC;
GO

SELECT [Odeme_Yöntemi],
       COUNT(*) AS Satis_Sayisi,
       SUM(Toplam_Tutar) AS Toplam_Tutar
FROM dbo.Satislar
GROUP BY [Odeme_Yöntemi]
ORDER BY Toplam_Tutar DESC;
GO

SELECT YEAR(s.Siparis_Tarihi) AS Yil,
       MONTH(s.Siparis_Tarihi) AS Ay,
       COUNT(*) AS Siparis_Sayisi,
       ISNULL(SUM(sa.Toplam_Tutar), 0) AS Ciro
FROM dbo.Siparisler s
LEFT JOIN dbo.Satislar sa ON sa.Siparis_Id = s.Siparis_Id
GROUP BY YEAR(s.Siparis_Tarihi), MONTH(s.Siparis_Tarihi)
ORDER BY Yil, Ay;
GO

SELECT k.Kategori_adi,
       u.[Urun_Adı],
       u.Birim_Fiyat
FROM dbo.Urunler u
JOIN dbo.Kategoriler k ON k.Kategori_id = u.Kategori_Id
WHERE u.Birim_Fiyat = (
    SELECT MAX(u2.Birim_Fiyat)
    FROM dbo.Urunler u2
    WHERE u2.Kategori_Id = u.Kategori_Id
)
ORDER BY k.Kategori_adi;
GO

SELECT m.Ad_Soyad,
       s.Siparis_Id,
       s.Siparis_Tarihi,
       s.Durum
FROM dbo.Musteriler m
JOIN dbo.Siparisler s ON s.Musteri_Id = m.Musteri_Id
WHERE s.Siparis_Tarihi = (
    SELECT MAX(s2.Siparis_Tarihi)
    FROM dbo.Siparisler s2
    WHERE s2.Musteri_Id = m.Musteri_Id
)
ORDER BY m.Ad_Soyad;
