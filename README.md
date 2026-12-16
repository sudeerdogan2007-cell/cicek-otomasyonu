# Çiçek Otomasyonu

Bu proje final ödevim için hazırladığım **Çiçek Otomasyonu** projesidir. SQL Server'da bir
çiçekçinin kategorilerini, tedarikçilerini, ürünlerini, müşterilerini, siparişlerini ve
satışlarını takip edebileceği bir veritabanı tasarladım.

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

## İlişkiler ve Diyagram

Tablolar arasındaki ilişkiler (foreign key):

- `Urunler.Kategori_Id` → `Kategoriler.Kategori_id`
- `Urunler.Tedarikci_Id` → `Tedarikciler.Tedarikçi_İd`
- `Siparisler.Musteri_Id` → `Musteriler.Musteri_Id`
- `Siparisler.Urun_Id` → `Urunler.Urun_Id`
- `Satislar.Siparis_Id` → `Siparisler.Siparis_Id` (bu alan tekil olduğu için bir siparişin
  en fazla bir satış kaydı olabiliyor)

İlişki diyagramı:

![Veritabanı İlişki Diyagramı](gorseller/diyagram.png)

## Veritabanını Kurma

1. SSMS'i açıp SQL Server'a bağlanıyorum.
2. `New Query` ile yeni sorgu açıyorum.
3. `CREATE` ile veritabanını kurdum, tabloları da bu şekilde oluşturdum.
4. Daha sonra `Edit Top 200 Rows` seçeneğiyle verilerimi ekledim.

## Yapılanlar

- [x] Veritabanını ve 6 tabloyu oluşturdum
- [x] Tablolar arasındaki ilişkileri (foreign key) ekledim
- [x] İlişkileri gösteren diyagramı README'ye ekledim
- [x] Veritabanını ve tabloları oluştururken SQL Server'ın hazır araçlarını kullandım
- [x] Projeyi GitHub'a yükledim
