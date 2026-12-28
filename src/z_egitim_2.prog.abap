*&---------------------------------------------------------------------*
*& Report Z_EGITIM_2
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_2.


"TABLE DATA ELEMENT VE DOMAİN OPEN SQL KOMUTLARI


"TABLE DATA ELEMENT VE DOMAİN

"domanin data elemente bu da table da olur yapısı vat veritabanı açısından
" domanin : teknik özellikleri yapısal özelliklerin tutlduğu veri tipi
" data element : daha tanimsal özellikleri tutulu bu ikisde veri tipidir
"her elementin domaini olmak zorundadır . domainler çoklu data elementlerde kullanılabilrler
"tablo oluşturma kısmını SE11 transaction kodu ilze oluşturulmaktadır.
"F4 arama kısmındır search help



"DOMANİN
" DOMANİN TANIMINI VE DATA TYPE ARTI OLARAK UZUNLUĞU VS GİBİ ŞEYLER DOLDURULUR definition alanında
" data type seçilince otomatik uzunluğu geli
" sonra  value range alanında domaninin açıklamasıvs konulur

" Data element
"tanımı girilir burada domain tabında ilgili domain seçilir
" field labe alanında kısa orta  uzun kısımlarındaın açıklamasını yazacağız
"


"table
" bu kısım nasıl bir tablo oşuturuyorsak onun gibi bir tablo oluşturacağız
" il önce kısa tanım girilir
" daha sonra delivery class girilir uygu ola a ile c çok kullanul
" sonra  izini veriyoruz
" fields kısmından kolonlar oluşturulmaktadır
" kolon ismini gireriz ondan sonra data element kısmına ilgili data eleminti gireriz
" key kısımın primary key kısmı
" initial kısmı ise ilgili kolona boş veri girilebili mi girilemez mi tikli hali boş olamaz demek
" mandt ise her tobla da bulunması gerekir  bu client kısmı old için her tablonun vardır mandt kısmı data elemtide mandt kolon ismide mandt
" bundsn sınra techincal sett kısmı var burda data class appl0 uygun kısma göre b
" biz ayarları yapatız


"OPEN SQL KOMUTLARI

" TABLO İSE BİDERN FAZLA STRUCTUREUN OLD YAPI
" TABLONUN HER BİR SATIRINA STRICTURE TANIMLAMASI YAPILIR TABLONN HER SATIRINA VERİLEN İSİM
" VARİABLE İSE HER BİR STRUCTURE UN HER BİR KOLUNU DEMEK TEK DATA

"gv delki v variable

*
*DATA :"variable tanımlaması
*  gv_ogrid    TYPE zbk_ogrenci_id,
*  gv_ograd    TYPE zbk_ogrenci_ad,
*  gv_ogrsoyad TYPE zbk_ogrenci_soyad,
*  gv_dersid   TYPE zbk_ders_id,
*  gv_puan     TYPE zbk_puan,
*  "structure tanımlaması
*  gs_ogre     TYPE zbk_ogrenci,
*  "table tanımlaması
*  gt_ogre     TYPE TABLE OF zbk_ogrenci.

"SQL KOMUTLAR

"SELECT
*
*SELECT * FROM zbk_ogrenci INTO TABLE gt_ogre. "tabloya veri çekme
**tablodaki kayıtlarımızı oluşturduğumuz şnternal table aktardık
*
*select SINGLE * FROM  zbk_ogrenci INTO gs_ogre. "struc veri çekme
*
*SELECT single  zbk_ogrenci_id from zbk_ogrenci INTO gv_ogrid. "varable ekleme veri
*
*select SINGLE * FROM  zbk_ogrenci INTO gs_ogre where  zbk_ogrenci_id eq 1 . "where koşulu
*
*
*"update
*
*UPDATE  zbk_ogrenci SET  zbk_ogrenci_soyad = 'zeynep' where zbk_ogrenci_id = 1.


"INSERT
*gs_ogre-zbk_ogrenci_id    = 1.
*gs_ogre-zbk_ogrenci_ad   = 'HALE'.
*gs_ogre-zbk_ogrenci_soyad = 'DORUK'.
*gs_ogre-zbk_ders_id   = 5.
*gs_ogre-zbk_puan     = 100.
**
*INSERT  zbk_ogrenci FROM gs_ogre.
*IF sy-subrc = 0.
*  WRITE: 'Veri başarıyla eklendi.'.
*ELSE.
*  WRITE: 'Hata oluştu, ekleme başarısız!'.
*ENDIF.

*DELETE

*DELETE    FROM zbk_ogrenci WHERE zbk_ogrenci_id = 2.
*IF sy-subrc = 0.
*  WRITE: 'Veri başarıyla eklendi.'.
*ELSE.
*  WRITE: 'Hata oluştu, ekleme başarısız!'.
*ENDIF.

*MODİFY
*
*MODIFY  zbk_ogrenci FROM gs_ogre . "EĞER SRTICTURE DAK KEY VERİTABANINDA VARS ASTRUCTURE GÖRE UPDATE YAPAR EĞER YOKSA VERİYİ YENİ VERİ OLARAK İNSERT EDER
*IF sy-subrc = 0.
*  WRITE: 'Veri başarıyla eklendi.'.
*ELSE.
*  WRITE: 'Hata oluştu, ekleme başarısız!'.
*ENDIF.
