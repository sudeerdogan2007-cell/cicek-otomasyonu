-- Çiçek Otomasyonu - örnek test verileri (isteğe bağlı)
-- Tablolara birkaç örnek kayıt ekler. Önce 01_veritabani_ve_tablolar.sql
-- dosyasını çalıştırmış olmak gerekir.
-- Boş veritabanında bir kez çalıştırılmalı; ikinci kez çalıştırınca
-- UNIQUE alanlardan dolayı hata verebilir.

USE [Çiçek_Otomasyonu];
GO

-- 1) Kategoriler
INSERT INTO dbo.Kategoriler (Kategori_adi, Aciklama) VALUES
(N'Buketler',        N'Hazır çiçek buketleri'),
(N'Saksı Çiçekleri', N'Saksıda satılan canlı çiçekler'),
(N'Kesme Çiçekler',  N'Adet olarak satılan tek çiçekler'),
(N'Aksesuarlar',     N'Vazo, kart ve hediye aksesuarları');
GO

-- 2) Tedarikçiler
INSERT INTO dbo.Tedarikciler (Firma_Adi, Yetkili_Kisi, Telefon, Sehir) VALUES
(N'Gül Bahçesi Çiçekçilik', N'Ayşe Kaya',    '05321112233', N'İstanbul'),
(N'Ege Çiçek Ltd.',         N'Mehmet Demir', '05334445566', N'İzmir'),
(N'Anadolu Sera Ürünleri',  N'Fatma Çelik',  '05357778899', N'Ankara');
GO

-- 3) Ürünler (Kategori_Id ve Tedarikci_Id yukarıdaki kayıtların ID'lerine bağlıdır)
INSERT INTO dbo.Urunler (Kategori_Id, Tedarikci_Id, Urun_Adı, Birim_Fiyat, Stok_Adedi, Aktif_mi) VALUES
(1, 1, N'Kırmızı Gül Buketi',      450.00,  25, 1),
(1, 2, N'Karışık Mevsim Buketi',   600.00,  15, 1),
(2, 3, N'Orkide Saksı',            350.00,  20, 1),
(2, 2, N'Barış Çiçeği',            280.00,  18, 1),
(3, 1, N'Tek Kırmızı Gül',          40.00, 200, 1),
(3, 3, N'Papatya (Adet)',           15.00, 300, 1),
(4, 2, N'Cam Vazo',                120.00,  40, 1);
GO

-- 4) Müşteriler
INSERT INTO dbo.Musteriler (Ad_Soyad, Telefon, Eposta, Adres) VALUES
(N'Ayşe Yılmaz',  '05551112233', N'ayse.yilmaz@example.com', N'Kadıköy / İstanbul'),
(N'Emre Koç',     '05552223344', N'emre.koc@example.com',    N'Çankaya / Ankara'),
(N'Zeynep Arslan','05553334455', NULL,                        N'Bornova / İzmir');
GO

-- 5) Siparişler
INSERT INTO dbo.Siparisler
    (Musteri_Id, Urun_Id, Siparis_Tarihi, Teslim_Etkinlik_Tarihi, Teslim_Adresi, Kart_Notu, Adet, Durum) VALUES
(1, 1, '2026-12-10 10:30:00', '2026-12-12 14:00:00', N'Kadıköy / İstanbul', N'İyi ki doğdun!', 1, N'Teslim Edildi'),
(2, 3, '2026-12-11 09:15:00', '2026-12-13 11:00:00', N'Çankaya / Ankara',   N'Geçmiş olsun, en kısa sürede iyileşmen dileğiyle.', 2, N'Teslim Edildi'),
(3, 5, '2026-12-12 16:45:00', '2026-12-12 18:00:00', N'Bornova / İzmir',    NULL, 11, N'Teslim Edildi'),
(1, 2, '2026-12-15 13:20:00', '2026-12-18 10:00:00', N'Kadıköy / İstanbul', N'Yeni yılınız kutlu olsun!', 1, N'Hazırlanıyor');
GO

-- 6) Satışlar (4 numaralı sipariş henüz hazırlanıyor, bu yüzden satış kaydı yok)
INSERT INTO dbo.Satislar (Siparis_Id, Satis_Tarihi, Toplam_Tutar, Odeme_Yöntemi) VALUES
(1, '2026-12-10 10:35:00', 450.00, N'Kredi Kartı'),
(2, '2026-12-11 09:20:00', 700.00, N'Havale/EFT'),
(3, '2026-12-12 16:50:00', 440.00, N'Nakit');
GO
