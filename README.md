# Çiçek Otomasyonu

Bu proje final ödevim için hazırladığım **Çiçek Otomasyonu** projesidir. SQL Server'da bir
çiçekçinin kategorilerini, tedarikçilerini, ürünlerini, müşterilerini, siparişlerini ve
satışlarını takip edebileceği bir veritabanı tasarladım. Şu an veritabanı kısmı hazır,
sonraki adımda C# Windows Forms ile arayüzünü yapacağım.

Veritabanını **SQL Server 2025** ve **SSMS 22** ile oluşturdum.

## Tablolar

Veritabanının adı: `Çiçek_Otomasyonu`

6 tablo var:

- **Kategoriler**: Ürün kategorileri (buket, saksı çiçeği gibi) tutuluyor.
  - `Kategori_id` (PK, otomatik artıyor)
  - `Kategori_adi` (aynı isim iki kez eklenemez)
  - `Aciklama`
- **Tedarikciler**: Çiçek aldığımız firmalar.
  - `Tedarikçi_İd` (PK, otomatik artıyor)
  - `Firma_Adi`, `Yetkili_Kisi`, `Telefon`, `Sehir`
- **Urunler**: Satılan ürünler.
  - `Urun_Id` (PK, otomatik artıyor)
  - `Kategori_Id` (Kategoriler'e bağlı)
  - `Tedarikci_Id` (Tedarikciler'e bağlı)
  - `Urun_Adı`, `Birim_Fiyat`, `Stok_Adedi`, `Aktif_mi`
- **Musteriler**: Müşteri bilgileri.
  - `Musteri_Id` (PK, otomatik artıyor)
  - `Ad_Soyad`, `Telefon`, `Eposta`, `Adres`
- **Siparisler**: Verilen siparişler.
  - `Siparis_Id` (PK, otomatik artıyor)
  - `Musteri_Id` (Musteriler'e bağlı)
  - `Urun_Id` (Urunler'e bağlı)
  - `Siparis_Tarihi` (varsayılan olarak kayıt anındaki tarihi alıyor)
  - `Teslim_Etkinlik_Tarihi`, `Teslim_Adresi`, `Kart_Notu`, `Adet`, `Durum`
- **Satislar**: Tamamlanan satışlar ve ödeme bilgileri.
  - `Satis_Id` (PK, otomatik artıyor)
  - `Siparis_Id` (Siparisler'e bağlı, tekil)
  - `Satis_Tarihi` (varsayılan olarak kayıt anındaki tarihi alıyor)
  - `Toplam_Tutar`, `Odeme_Yöntemi`

Not: Bazı sütun adlarında Türkçe karakter var (`Tedarikçi_İd`, `Urun_Adı`, `Odeme_Yöntemi`).
Sorgu yazarken bu adları köşeli parantez içinde yazıyorum, örneğin `u.[Urun_Adı]`.

## İlişkiler ve Diyagram

Tablolar arasındaki ilişkiler (foreign key):

- `Urunler.Kategori_Id` → `Kategoriler.Kategori_id`
- `Urunler.Tedarikci_Id` → `Tedarikciler.Tedarikçi_İd`
- `Siparisler.Musteri_Id` → `Musteriler.Musteri_Id`
- `Siparisler.Urun_Id` → `Urunler.Urun_Id`
- `Satislar.Siparis_Id` → `Siparisler.Siparis_Id` (bu alan tekil olduğu için bir siparişin
  en fazla bir satış kaydı olabiliyor)

İlişki diyagramı:

```mermaid
erDiagram
    Kategoriler ||--o{ Urunler : "kategori"
    Tedarikciler ||--o{ Urunler : "tedarikci"
    Musteriler ||--o{ Siparisler : "musteri"
    Urunler ||--o{ Siparisler : "urun"
    Siparisler ||--o| Satislar : "satis"

    Kategoriler {
        int Kategori_id PK
        nvarchar Kategori_adi
        nvarchar Aciklama
    }
    Tedarikciler {
        int Tedarikci_Id PK
        nvarchar Firma_Adi
        nvarchar Yetkili_Kisi
        varchar Telefon
        nvarchar Sehir
    }
    Urunler {
        int Urun_Id PK
        int Kategori_Id FK
        int Tedarikci_Id FK
        nvarchar Urun_Adi
        decimal Birim_Fiyat
        int Stok_Adedi
        bit Aktif_mi
    }
    Musteriler {
        int Musteri_Id PK
        nvarchar Ad_Soyad
        varchar Telefon
        nvarchar Eposta
        nvarchar Adres
    }
    Siparisler {
        int Siparis_Id PK
        int Musteri_Id FK
        int Urun_Id FK
        datetime Siparis_Tarihi
        datetime Teslim_Etkinlik_Tarihi
        nvarchar Teslim_Adresi
        nvarchar Kart_Notu
        int Adet
        nvarchar Durum
    }
    Satislar {
        int Satis_Id PK
        int Siparis_Id FK
        datetime Satis_Tarihi
        decimal Toplam_Tutar
        nvarchar Odeme_Yontemi
    }
```

(Diyagramda Türkçe karakterli sütun adlarını sade yazdım: `Tedarikçi_İd`, `Urun_Adı`,
`Odeme_Yöntemi`.)

## İndeksler (Indexing)

Veritabanında şu an bulunan index'ler:

| Index | Tablo | Sütun | Türü | Ne işe yarıyor? |
|---|---|---|---|---|
| PK_Kategoriler | Kategoriler | Kategori_id | Clustered, Primary Key | Birincil anahtar |
| IX_Kategoriler | Kategoriler | Kategori_adi | Unique, Nonclustered | Aynı kategori adı iki kez eklenemesin diye |
| PK_Tedarikciler | Tedarikciler | Tedarikçi_İd | Clustered, Primary Key | Birincil anahtar |
| PK_Urunler | Urunler | Urun_Id | Clustered, Primary Key | Birincil anahtar |
| PK_Musteriler | Musteriler | Musteri_Id | Clustered, Primary Key | Birincil anahtar |
| PK_Siparisler | Siparisler | Siparis_Id | Clustered, Primary Key | Birincil anahtar |
| PK_Satislar | Satislar | Satis_Id | Clustered, Primary Key | Birincil anahtar |
| IX_Satislar | Satislar | Siparis_Id | Unique, Nonclustered | Bir siparişin en fazla bir satışı olsun diye |

Ayrıca ilişki sütunlarında arama hızlanması için ileride şu index'leri ekleyeceğim:
`Urunler(Kategori_Id)`, `Urunler(Tedarikci_Id)`, `Siparisler(Musteri_Id)`,
`Siparisler(Urun_Id)`. *(Yapılacak)*

## Trigger (Tetikleyici)

Henüz eklenmedi. Sıradaki adımda `Siparisler` tablosuna bir `AFTER INSERT` trigger
ekleyeceğim (`trg_SiparisEkle_StokDusur`): yeni sipariş eklendiğinde ilgili ürünün
`Stok_Adedi` değeri sipariş `Adet` kadar azalacak, stok yetersizse hata verecek.
*(Yapılacak)*

## Stored Procedure'ler (CRUD)

CRUD işlemlerinin tamamını stored procedure ile yapacağım. Her tablo için
`Ekle`, `Listele`, `Guncelle`, `Sil` olmak üzere 4 yordam yazacağım
(örnek: `sp_KategoriEkle`, `sp_KategorileriListele`, `sp_KategoriGuncelle`, `sp_KategoriSil`).
C# tarafında bağlantı kurarken parametre olarak **stored procedure** tipini seçeceğim,
query yazmayacağım. *(Yapılacak)*

## Özel Sorgular

**1) En pahalı ürün:**

```sql
SELECT TOP 1 [Urun_Adı], Birim_Fiyat, Stok_Adedi
FROM dbo.Urunler
ORDER BY Birim_Fiyat DESC;
```

Sonuç: `Karışık Mevsim Buketi | 600.00 | 15`

**2) En çok ürün satın alan müşteri:**

```sql
SELECT TOP 1 m.Ad_Soyad, SUM(s.Adet) AS Toplam_Adet
FROM dbo.Siparisler s
INNER JOIN dbo.Musteriler m ON m.Musteri_Id = s.Musteri_Id
GROUP BY m.Musteri_Id, m.Ad_Soyad
ORDER BY Toplam_Adet DESC;
```

Sonuç: `Zeynep Arslan | 11`

## Dosyalar

```text
README.md                                  -> bu dosya
.gitignore                                 -> GitHub'a yüklenmeyecek dosyalar (bin, obj, .bak vs.)
veritabani/01_veritabani_ve_tablolar.sql  -> veritabanını ve tabloları oluşturan script
veritabani/02_ornek_veriler.sql            -> test için örnek kayıtlar (isteğe bağlı)
```

## Veritabanını Kurma

1. SSMS'i açıp SQL Server'a bağlanıyorum.
2. `New Query` ile yeni sorgu açıyorum.
3. `veritabani/01_veritabani_ve_tablolar.sql` içindeki kodları yapıştırıp F5'e basıyorum.
   Veritabanı ve 6 tablo oluşuyor.
4. İstersem `veritabani/02_ornek_veriler.sql` dosyasını da çalıştırıp tablolara örnek
   kayıt ekliyorum.

C# tarafında kullanacağım bağlantı cümlesi:

```text
Server=.;Database=Çiçek_Otomasyonu;Trusted_Connection=True;TrustServerCertificate=True;
```

## Ödev Şartları ve Durum

| Şart | Durum |
|---|---|
| En az 3 tablo | ✅ 6 tablo var |
| Tüm tabloların birbiriyle ilişkili olması | ✅ 5 foreign key ile bağlı |
| İlişkiler için diyagram | ✅ README'de (mermaid diyagramı) |
| CRUD işlemlerinin stored procedure ile yapılması | ⏳ Yapılacak |
| Trigger ve indexing kullanılması | ✅ Indexing var (PK + unique index'ler), ⏳ trigger yapılacak |
| Özel sorgular | ✅ En pahalı ürün ve en çok ürün satın alan müşteri sorguları yukarıda |
| Görsel programlama ile otomasyon | ⏳ C# Windows Forms yapılacak |
| GitHub'a yüklenmesi (en az 3 commit, farklı günlerde) | ✅ Repo yüklendi, farklı günlerde commit atmaya devam ediyorum |
| Dışarıdan erişilebilen README | ✅ Bu dosya |
