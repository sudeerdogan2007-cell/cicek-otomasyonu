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

## İlişkiler

- `Urunler.Kategori_Id` → `Kategoriler.Kategori_id`
- `Urunler.Tedarikci_Id` → `Tedarikciler.Tedarikçi_İd`
- `Siparisler.Musteri_Id` → `Musteriler.Musteri_Id`
- `Siparisler.Urun_Id` → `Urunler.Urun_Id`
- `Satislar.Siparis_Id` → `Siparisler.Siparis_Id` (bu alan tekil olduğu için bir siparişin
  en fazla bir satış kaydı olabiliyor)

Not: Bazı sütun adlarında Türkçe karakter var (`Tedarikçi_İd`, `Urun_Adı`, `Odeme_Yöntemi`).
Sorgu yazarken bu adları köşeli parantez içinde yazıyorum, örneğin `u.[Urun_Adı]`.

## Dosyalar

```text
README.md                             -> bu dosya
.gitignore                            -> GitHub'a yüklenmeyecek dosyalar (bin, obj, .bak vs.)
veritabani/01_veritabani_ve_tablolar.sql -> veritabanını ve tabloları oluşturan script
veritabani/02_ornek_veriler.sql          -> test için örnek kayıtlar (isteğe bağlı)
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

## Örnek Sorgu

```sql
SELECT u.[Urun_Adı], k.Kategori_adi, u.Birim_Fiyat, u.Stok_Adedi
FROM dbo.Urunler u
INNER JOIN dbo.Kategoriler k ON k.Kategori_id = u.Kategori_Id;
```

## Durum

- [x] Veritabanını ve 6 tabloyu oluşturdum
- [x] Tablolar arasındaki ilişkileri (foreign key) ekledim
- [x] Kurulum scriptlerini ve örnek verileri hazırladım
- [ ] Stored procedure'leri (ekle, listele, güncelle, sil) ekleyeceğim
- [ ] C# Windows Forms formlarını yapacağım
- [ ] Raporlama ekranlarını ekleyeceğim
