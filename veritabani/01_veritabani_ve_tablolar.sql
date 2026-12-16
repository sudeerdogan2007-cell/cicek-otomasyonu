-- Çiçek Otomasyonu - veritabanı ve tablolar
-- Kullanımı: SSMS'te New Query açıp bu dosyayı çalıştırın (F5).
-- Script veritabanını, 6 tabloyu ve aralarındaki ilişkileri oluşturur.

IF DB_ID(N'Çiçek_Otomasyonu') IS NULL
BEGIN
    CREATE DATABASE [Çiçek_Otomasyonu];
END
GO

USE [Çiçek_Otomasyonu];
GO
/****** Object:  Table [dbo].[Kategoriler]    Script Date: 16.12.2026 21:40:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Kategoriler](
	[Kategori_id] [int] IDENTITY(1,1) NOT NULL,
	[Kategori_adi] [nvarchar](100) NOT NULL,
	[Aciklama] [nvarchar](250) NULL,
 CONSTRAINT [PK_Kategoriler] PRIMARY KEY CLUSTERED 
(
	[Kategori_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [IX_Kategoriler] UNIQUE NONCLUSTERED 
(
	[Kategori_adi] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Musteriler]    Script Date: 16.12.2026 21:40:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Musteriler](
	[Musteri_Id] [int] IDENTITY(1,1) NOT NULL,
	[Ad_Soyad] [nvarchar](120) NOT NULL,
	[Telefon] [varchar](20) NOT NULL,
	[Eposta] [nvarchar](120) NULL,
	[Adres] [nvarchar](250) NOT NULL,
 CONSTRAINT [PK_Musteriler] PRIMARY KEY CLUSTERED 
(
	[Musteri_Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Satislar]    Script Date: 16.12.2026 21:40:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Satislar](
	[Satis_Id] [int] IDENTITY(1,1) NOT NULL,
	[Siparis_Id] [int] NOT NULL,
	[Satis_Tarihi] [datetime] NOT NULL,
	[Toplam_Tutar] [decimal](10, 2) NOT NULL,
	[Odeme_Yöntemi] [nvarchar](40) NOT NULL,
 CONSTRAINT [PK_Satislar] PRIMARY KEY CLUSTERED 
(
	[Satis_Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [IX_Satislar] UNIQUE NONCLUSTERED 
(
	[Siparis_Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Siparisler]    Script Date: 16.12.2026 21:40:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Siparisler](
	[Siparis_Id] [int] IDENTITY(1,1) NOT NULL,
	[Musteri_Id] [int] NOT NULL,
	[Urun_Id] [int] NOT NULL,
	[Siparis_Tarihi] [datetime] NOT NULL,
	[Teslim_Etkinlik_Tarihi] [datetime] NOT NULL,
	[Teslim_Adresi] [nvarchar](250) NOT NULL,
	[Kart_Notu] [nvarchar](300) NULL,
	[Adet] [int] NOT NULL,
	[Durum] [nvarchar](40) NOT NULL,
 CONSTRAINT [PK_Siparisler] PRIMARY KEY CLUSTERED 
(
	[Siparis_Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tedarikciler]    Script Date: 16.12.2026 21:40:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tedarikciler](
	[Tedarikçi_İd] [int] IDENTITY(1,1) NOT NULL,
	[Firma_Adi] [nvarchar](120) NOT NULL,
	[Yetkili_Kisi] [nvarchar](100) NOT NULL,
	[Telefon] [varchar](20) NOT NULL,
	[Sehir] [nvarchar](60) NOT NULL,
 CONSTRAINT [PK_Tedarikciler] PRIMARY KEY CLUSTERED 
(
	[Tedarikçi_İd] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Urunler]    Script Date: 16.12.2026 21:40:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Urunler](
	[Urun_Id] [int] IDENTITY(1,1) NOT NULL,
	[Kategori_Id] [int] NOT NULL,
	[Tedarikci_Id] [int] NOT NULL,
	[Urun_Adı] [nvarchar](150) NOT NULL,
	[Birim_Fiyat] [decimal](10, 2) NOT NULL,
	[Stok_Adedi] [int] NOT NULL,
	[Aktif_mi] [bit] NOT NULL,
 CONSTRAINT [PK_Urunler] PRIMARY KEY CLUSTERED 
(
	[Urun_Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Satislar] ADD  CONSTRAINT [DF_Satislar_Satis_Tarihi]  DEFAULT (getdate()) FOR [Satis_Tarihi]
GO
ALTER TABLE [dbo].[Siparisler] ADD  CONSTRAINT [DF_Siparisler_Siparis_Tarihi]  DEFAULT (getdate()) FOR [Siparis_Tarihi]
GO
ALTER TABLE [dbo].[Satislar]  WITH CHECK ADD  CONSTRAINT [FK_Satislar_Siparisler] FOREIGN KEY([Siparis_Id])
REFERENCES [dbo].[Siparisler] ([Siparis_Id])
GO
ALTER TABLE [dbo].[Satislar] CHECK CONSTRAINT [FK_Satislar_Siparisler]
GO
ALTER TABLE [dbo].[Siparisler]  WITH CHECK ADD  CONSTRAINT [FK_Siparisler_Siparisler] FOREIGN KEY([Musteri_Id])
REFERENCES [dbo].[Musteriler] ([Musteri_Id])
GO
ALTER TABLE [dbo].[Siparisler] CHECK CONSTRAINT [FK_Siparisler_Siparisler]
GO
ALTER TABLE [dbo].[Siparisler]  WITH CHECK ADD  CONSTRAINT [FK_Siparisler_Urunler] FOREIGN KEY([Urun_Id])
REFERENCES [dbo].[Urunler] ([Urun_Id])
GO
ALTER TABLE [dbo].[Siparisler] CHECK CONSTRAINT [FK_Siparisler_Urunler]
GO
ALTER TABLE [dbo].[Urunler]  WITH CHECK ADD  CONSTRAINT [FK_Urunler_Kategoriler] FOREIGN KEY([Kategori_Id])
REFERENCES [dbo].[Kategoriler] ([Kategori_id])
GO
ALTER TABLE [dbo].[Urunler] CHECK CONSTRAINT [FK_Urunler_Kategoriler]
GO
ALTER TABLE [dbo].[Urunler]  WITH CHECK ADD  CONSTRAINT [FK_Urunler_Tedarikciler] FOREIGN KEY([Tedarikci_Id])
REFERENCES [dbo].[Tedarikciler] ([Tedarikçi_İd])
GO
ALTER TABLE [dbo].[Urunler] CHECK CONSTRAINT [FK_Urunler_Tedarikciler]
GO
