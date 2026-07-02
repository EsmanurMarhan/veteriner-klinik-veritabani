# veteriner-klinik-veritabani.sql

Bu proje, MySQL/MariaDB kullanilarak hazirlanmis bir veteriner klinik veritabani tasarimidir. Projede veteriner kliniginde ihtiyac duyulabilecek hayvan sahipleri, hayvan kayitlari, randevular, muayeneler, asilar, tedaviler ve tibbi stok surecleri iliskisel veritabani yapisi ile modellenmistir.

## Projenin Amaci

Bu veritabani sistemi, bir veteriner kliniginin temel kayit ve takip sureclerini duzenli bir sekilde saklamak ve yonetmek amaciyla tasarlanmistir. Proje kapsaminda tablolar arasi iliskiler kurulmus, veri butunlugunu saglamak icin birincil anahtar ve yabanci anahtar yapilari kullanilmistir.

## Icerik

Projede asagidaki veritabani nesneleri bulunmaktadir:

- Hayvan sahipleri tablosu
- Hayvan kayitlari tablosu
- Randevu takip tablosu
- Muayene kayitlari tablosu
- Asi takip tablosu
- Tedavi kayitlari tablosu
- Tibbi stok tablosu
- Asi zamani gelen hayvanlari listeleyen view
- Muayene sonrasi recete/tetkik eklemek icin stored procedure
- Tibbi stok guncelleme islemi icin stored procedure
- Hayvan yasini insan yasina ceviren function
- Randevu durumu kontrolu icin trigger

## Kullanilan Teknolojiler

- MySQL / MariaDB
- SQL
- phpMyAdmin
- XAMPP

## Kurulum ve Calistirma

Projeyi calistirmak icin bilgisayarda MySQL veya MariaDB sunucusu kurulu olmalidir. XAMPP kullanilarak kolayca calistirilabilir.

1. XAMPP Control Panel uzerinden MySQL servisini baslatin.
2. Tarayicidan phpMyAdmin arayuzunu acin:

```text
http://localhost/phpmyadmin
```

3. Yeni bir veritabani olusturun:

```sql
veteriner_klinik
```

4. Olusturulan veritabanini secin.
5. Ust menuden "Ice Aktar / Import" sekmesine tiklayin.
6. `veteriner-klinik-veritabani.sql` dosyasini secerek ice aktarin.
7. Islem tamamlandiginda veritabani tablolari phpMyAdmin uzerinde goruntulenebilir.

## Veritabani Yapisi

Proje asagidaki temel tablolari icerir:

- `tblsahipler`: Hayvan sahiplerine ait ad, soyad, telefon ve e-posta bilgilerini tutar.
- `tblhayvanlar`: Hayvanlarin adi, turu, dogum tarihi ve sahip bilgilerini tutar.
- `tblrandevular`: Hayvanlara ait randevu tarihleri ve randevu durumlarini takip eder.
- `tblmuayeneler`: Muayene tarihleri ve muayene aciklamalarini saklar.
- `tblasilar`: Asi adi, asi tarihi ve sonraki asi tarihini takip eder.
- `tbltedaviler`: Muayene sonrasi uygulanan tedavi veya ilac bilgilerini saklar.
- `tbltibbistok`: Klinikte bulunan tibbi urunlerin stok bilgilerini tutar.

## One Cikan SQL Yapilari

Bu projede yalnizca tablo olusturma islemleri degil, veritabani yonetiminde kullanilan farkli SQL yapilari da kullanilmistir:

- Primary Key
- Foreign Key
- View
- Stored Procedure
- Function
- Trigger
- Transaction

## Ornek Kontrol Sorgulari

Veritabani ice aktarildiktan sonra asagidaki sorgularla tablolar kontrol edilebilir:

```sql
SHOW TABLES;
```

```sql
SELECT * FROM tblsahipler;
```

```sql
SELECT * FROM vwasizamanigelenhayvanlar;
```

## Not

Bu proje bir masaustu veya web arayuzu icermemektedir. Proje, veteriner klinigi sureclerine yonelik hazirlanmis bir iliskisel veritabani tasarimidir. phpMyAdmin, MySQL Workbench veya benzeri veritabani yonetim araclari uzerinden incelenebilir.
