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
5. Saklı yordamları `veritabani/03_sakli_yordamlar.sql` dosyasını çalıştırarak oluşturdum.
6. Trigger'ları `veritabani/04_triggerlar.sql` dosyasını çalıştırarak oluşturdum.
7. Index'leri `veritabani/05_indexler.sql` dosyasını çalıştırarak oluşturdum.
8. Özel sorguları `veritabani/06_ozel_sorgular.sql` dosyasından çalıştırarak denedim.
9. Görsel uygulamayı `uygulama/CicekOtomasyonu.sln` dosyasından Visual Studio ile açıp çalıştırdım.

## Saklı Yordamlar

Veritabanındaki işlemleri saklı yordam (stored procedure) ile yaptım. Saklı yordam,
SQL Server'da kayıtlı duran ve çağrılınca çalışan SQL kodudur; her seferinde uzun sorgu
yazmak yerine yordamın adını ve parametrelerini vererek çalıştırıyorum. Yordamları
`CREATE PROCEDURE` yapısıyla oluşturdum; dosyada `CREATE OR ALTER PROCEDURE` yazıyor,
yani "yoksa oluştur, varsa güncelle". Kodlar `veritabani/03_sakli_yordamlar.sql`
dosyasında.

Her tablo için dört yordam var:

- **Ekle:** Yeni kayıt ekler (kategori, ürün, müşteri, sipariş gibi).
- **Listele:** Kayıtları listeler. Ürün, sipariş ve satış listelerinde JOIN ile diğer
  tablolardaki isimler de gösterilir.
- **Guncelle:** Kaydı ID'sine göre günceller (fiyat, stok, durum gibi).
- **Sil:** Kaydı ID'sine göre siler. Bağlı kayıt varsa silmez ve Türkçe uyarı verir.
  Örneğin ürünü olan bir kategori, siparişi olan bir müşteri silinemez.

Kullandığım SQL işlevleri: `GETDATE()` (tarih), `ISNULL()` (boş tarih kontrolü),
`EXISTS` (bağlı kayıt kontrolü) ve `THROW` (hata mesajı).

Yordam isimlerinin anlamı: `sp_` saklı yordam olduğunu, sonraki kelime (`Kategori`,
`Urun`, `Musteri` gibi) hangi tabloya ait olduğunu, en sonda `Ekle` / `Listele` /
`Guncelle` / `Sil` ise ne yaptığını gösterir. Örneğin `sp_UrunEkle` ürün ekler,
`sp_SatisSil` satışı siler, `sp_MusterileriListele` müşterileri listeler.

| Tablo | Ekle | Listele | Güncelle | Sil |
|---|---|---|---|---|
| Kategoriler | `sp_KategoriEkle` | `sp_KategorileriListele` | `sp_KategoriGuncelle` | `sp_KategoriSil` |
| Tedarikçiler | `sp_TedarikciEkle` | `sp_TedarikcileriListele` | `sp_TedarikciGuncelle` | `sp_TedarikciSil` |
| Ürünler | `sp_UrunEkle` | `sp_UrunleriListele` | `sp_UrunGuncelle` | `sp_UrunSil` |
| Müşteriler | `sp_MusteriEkle` | `sp_MusterileriListele` | `sp_MusteriGuncelle` | `sp_MusteriSil` |
| Siparişler | `sp_SiparisEkle` | `sp_SiparisleriListele` | `sp_SiparisGuncelle` | `sp_SiparisSil` |
| Satışlar | `sp_SatisEkle` | `sp_SatislariListele` | `sp_SatisGuncelle` | `sp_SatisSil` |

CRUD yordamlarının yanında arama için `sp_GenelArama` saklı yordamı da var. Bu yordam
girilen kelimeyi kategori, tedarikçi, ürün, müşteri, sipariş ve satış kayıtlarında arar.

## Trigger'lar

Trigger, bir tabloya ekleme, silme veya güncelleme yapıldığında otomatik çalışan koddur.
Ben dört trigger yazdım:

- `trg_SiparisEkle_StokDusur`: Sipariş eklenince ürünün stoğunu sipariş adedi kadar
  azaltır. Stok yetersizse siparişi eklemez ve uyarı verir.
- `trg_SiparisSil_StokGeriEkle`: Sipariş silinince stoğu geri ekler.
- `trg_SiparisGuncelle_StokGuncelle`: Sipariş güncellenince eski stoğu geri ekler ve yeni
  ürün ve adede göre stoğu düşer. Stok yetersizse güncellemeyi geri alır.
- `trg_SatisEkle_DurumGuncelle`: Satış eklenince siparişin durumunu "Teslim Edildi" yapar.

Kodlar `veritabani/04_triggerlar.sql` dosyasında.

## Index'ler

Index (indeks), tablodaki kayıtları daha hızlı bulmak için kullanılan bir yapıdır.
Bir tabloda aradığımız değere daha kısa yoldan ulaşmamızı sağlar.

Ben dört tane nonclustered index ekledim, her biri farklı bir tabloda. Index'lerde
`INCLUDE` da kullandım; yani arama sütununun yanına sorguda lazım olan sütunları da
ekledim:

| Index adı | Tablo | Key sütunu | INCLUDE sütunları | Ne işe yarar? |
|---|---|---|---|---|
| `IX_Urunler_Kategori_Id` | Urunler | `Kategori_Id` | `Urun_Adı`, `Birim_Fiyat`, `Stok_Adedi`, `Aktif_mi` | Bir kategorideki ürünleri bulmayı hızlandırır |
| `IX_Siparisler_Musteri_Id` | Siparisler | `Musteri_Id` | `Siparis_Tarihi`, `Durum`, `Adet` | Bir müşterinin siparişlerini bulmayı hızlandırır |
| `IX_Satislar_Satis_Tarihi` | Satislar | `Satis_Tarihi` | `Toplam_Tutar`, `Odeme_Yöntemi` | Satışları tarihe göre aramayı hızlandırır |
| `IX_Musteriler_Ad_Soyad` | Musteriler | `Ad_Soyad` | `Telefon`, `Eposta` | Müşteriyi isme göre bulmayı hızlandırır |

Kodlar `veritabani/05_indexler.sql` dosyasında.

## Özel Sorgular

Özel sorgular, veritabanındaki bilgilere bakıp sonuç çıkarmak için yazdığım sorgulardır.
Ödevde istenen "en pahalı ürün" ve "en çok ürün satın alan müşteri" sorguları da burada.
Toplam 10 sorgu yazdım:

| # | Sorgu | Ne yapıyor? | Kullandığım yapılar |
|---|---|---|---|
| 1 | En pahalı ürün | Ürünün adını, kategorisini, tedarikçisini ve fiyatını getirir | `JOIN`, `TOP 1`, `ORDER BY` |
| 2 | En çok ürün satın alan müşteri | Müşterinin sipariş sayısını, toplam ürün adedini ve toplam harcamasını getirir | `JOIN`, `GROUP BY`, `SUM`, `TOP 1` |
| 3 | Kategori bazında ürün sayısı ve ortalama fiyat | Her kategoride kaç ürün olduğunu ve ortalama fiyatını gösterir | `JOIN`, `COUNT`, `AVG`, `GROUP BY` |
| 4 | Satışı olmayan siparişler | Satış kaydı olmayan siparişleri müşteri ve ürün adıyla listeler | `LEFT JOIN`, `IS NULL` |
| 5 | En çok sipariş edilen ürün | Sipariş adetlerini toplayıp en yüksek olan ürünü bulur | `SUM`, `GROUP BY`, `TOP 1` |
| 6 | Tedarikçi bazında ürün sayısı ve toplam stok | Tedarikçilerin ürün sayısını ve toplam stoğunu listeler | `LEFT JOIN`, `GROUP BY`, `SUM` |
| 7 | Ödeme yöntemine göre satışlar | Her ödeme yöntemindeki satış sayısını ve toplam tutarı gösterir | `GROUP BY`, `COUNT`, `SUM` |
| 8 | Aylık sipariş sayısı ve ciro | Siparişleri yıl ve aya göre gruplayıp ciroyu hesaplar | `YEAR`, `MONTH`, `LEFT JOIN`, `GROUP BY` |
| 9 | Her kategorinin en pahalı ürünü | Her kategorideki en pahalı ürünü bulur | Alt sorgu, `MAX` |
| 10 | Her müşterinin en son siparişi | Müşterilerin en son siparişini ve durumunu getirir | Alt sorgu, `MAX`, `JOIN` |

Sorgularda tabloları `JOIN` ile birleştirdim, `GROUP BY` ile grupladım ve `LEFT JOIN` ile
kaydı olmayanları da gösterdim. 9 ve 10. sorgularda alt sorgu içinde `MAX` kullandım.
Böylece her kategorinin en pahalı ürününü ve her müşterinin en son siparişini buldum.
6. sorguda ekstra bir filtre yok; bütün tedarikçiler listeleniyor. Örneğin 1. sorgu
Karışık Mevsim Buketi'ni, 2. sorgu Zeynep Arslan'ı getiriyor.

Kodlar `veritabani/06_ozel_sorgular.sql` dosyasında.

## Görsel Uygulama

Veritabanını kullanmak için C# Windows Forms ile bir görsel uygulama yaptım. Uygulama
`.NET Framework 4.8` ile çalışıyor ve proje dosyası `uygulama/CicekOtomasyonu.sln`
konumunda.

Uygulamada altı veri sekmesi var: **Kategoriler, Tedarikçiler, Ürünler, Müşteriler, Siparişler
ve Satışlar**. Her sekmede üstte kayıtları gösteren bir `DataGridView`, altta bilgi giriş
kutuları ve **Ekle, Listele, Güncelle, Sil, Temizle** butonları bulunuyor. Tablodaki bir
satıra tıklayınca bilgiler kutulara doluyor.

Uygulamayı çiçek temasına uygun pembe, yeşil ve pastel renklerle hazırladım. Tablo
başlıkları koyu pembe, satırlar açık pembe tonlarında. Ekle butonları pembe, Listele
yeşil, Güncelle turuncu, Sil kırmızı ve Temizle gri renkte.

Ayrıca bir **Arama** sekmesi ekledim. Aranacak kelimeyi yazıp türü seçiyorum (Tümü,
Kategoriler, Tedarikçiler, Ürünler, Müşteriler, Siparişler, Satışlar) ve **Ara** butonuna
basıyorum. Enter tuşu da aramayı çalıştırıyor. Sonuçlar Tür, Kayıt ID, Başlık ve Detay
olarak listeleniyor. Arama `sp_GenelArama` saklı yordamı ile yapılıyor. Örneğin "gül"
yazınca ürün, tedarikçi, sipariş ve satış sonuçları birlikte geliyor.

Butonlar C# içinde doğrudan SQL yazmıyor; `Baglanti.cs` sınıfındaki `TabloGetir` ve
`Calistir` metotlarıyla saklı yordamları çalıştırıyor. Bağlantıda
`System.Data.SqlClient` ve `CommandType.StoredProcedure` kullanılıyor.

Sipariş ekleyince stok düşüyor, sipariş güncellenince yeni adede göre düzeltiliyor,
sipariş silince stok geri geliyor ve satış ekleyince siparişin durumu "Teslim Edildi"
oluyor. Yani trigger'lar uygulama üzerinden de çalışıyor.

Uygulamayı çalıştırmak için SQL Server açıkken `uygulama/CicekOtomasyonu.sln` dosyasını
Visual Studio ile açıp başlatmak yeterli. Bağlantı cümlesi `Baglanti.cs` içinde:
`Server=.;Database=Çiçek_Otomasyonu;Trusted_Connection=True;TrustServerCertificate=True;`

![Görsel Uygulama](gorseller/uygulama.png)

![Arama Ekranı](gorseller/arama.png)

## Yapılanlar

- [x] Veritabanını ve 6 tabloyu oluşturdum
- [x] Tablolar arasındaki ilişkileri (foreign key) ekledim
- [x] İlişkileri gösteren diyagramı README'ye ekledim
- [x] Veritabanını ve tabloları oluştururken SQL Server'ın hazır araçlarını kullandım
- [x] Her tablo için ekleme, listeleme, güncelleme ve silme saklı yordamlarını yazdım
- [x] Sipariş ve satış işlemleri için trigger'ları yazdım
- [x] Her biri farklı tabloda olmak üzere 4 nonclustered index ekledim
- [x] Özel sorguları (en pahalı ürün, en çok ürün satın alan müşteri gibi) yazdım ve README'ye ekledim
- [x] Windows Forms görsel uygulamasını yaptım ve butonları saklı yordamlara bağladım
- [x] Uygulamayı çiçek temalı renklerle güncelledim ve Arama sekmesini ekledim
- [x] Uygulamanın ekran görüntülerini README'ye ekledim
- [x] Projeyi GitHub'a yükledim
