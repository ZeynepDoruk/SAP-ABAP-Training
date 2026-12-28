*&---------------------------------------------------------------------*
*& Report Z_EGITIM_1
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_1.



*data tipler sap de data tiplerini belirlerken Data değişken ismi type ve tipi verilie

*DATA gv_deg1 type P DECIMALS 2.
*DATA GV_DEG2 TYPE int4.
*DATA gv_deg3 type n.
*DATA gv_deg4 type c.
*DATA gv_deg5 type string.


*ZBK EĞİTİM 002

DATA gv_deg1 TYPE i.
DATA gv_deg2 TYPE n LENGTH 10 .
* n tek katerkeli tutar yazamasan
*yorum satırı
"pragrama müdahlel etmez
*ctrl + <  ile seçili yer yorum satırına alınır .
* ctrl + . ile yorumdan çıkar
DATA : gv_deg3  TYPE i,
       gv_deg4  TYPE n LENGTH 10,
       gv_sonuc TYPE i,
       gv_metin TYPE string.


gv_metin = ' toplamı ='.
gv_deg1 = 1.
gv_deg4 = 36.
*WRITE gv_deg1.  "int ifade başında boşluk olur
*WRITE / gv_deg4.  " numeric ifade başında 0 lar olır sayıya kada
*
*"/ ile alt satıra kayar
*gv_sonuc = gv_deg1 + gv_deg4.
*
*WRITE : gv_metin , gv_sonuc.
*
*gv_sonuc = gv_deg1 - gv_deg4.
*
*WRITE  : / 'farkı : ', gv_sonuc.
*
*IF gv_deg1 < 20.
*  WRITE /'sayı 20 den küçük'.
*
*  ELSEIF gv_deg1 > 20.
*  WRITE /'sayı 20 denbüyük'.
*
*  ELSE .
*    WRITE 'sayı 20'.
*ENDIF.

" döngğker

*DO 10 TIMES.
*  WRITE /'do döngüsü '.
*ENDDO.

* < LT
* > GT
* <= LE
* >=  GE
* EQ
*WHILE  gv_deg1 < 10.
*
*  gv_deg1  = gv_deg1 + 1.
*  WRITE  / gv_deg1.
*
*ENDWHILE.

*WHILE gv_deg1 < 101.
*  IF gv_deg1  = 0 .
*    WRITE: / 'sayi çift: ' , gv_deg1..
*  ELSEIF gv_deg1 MOD 2 = 0 .
*    WRITE: / 'sayi çift: ' , gv_deg1.
*  ELSE.
*    WRITE: / 'sayi tek : ' , gv_deg1.
*
*  ENDIF.
*
*  gv_deg1 = gv_deg1 + 1.
*
*ENDWHILE.
*
*DATA: lv_sayi TYPE i,
*      lt_2 TYPE STRING,
*      lt_3 TYPE STRING,
*      lt_5 TYPE STRING.
*
*DO 100 TIMES.
*  lv_sayi = sy-index.
*
*  IF lv_sayi MOD 2 = 0.
*    CONCATENATE lt_2 lv_sayi INTO lt_2 SEPARATED BY ','.
*  ENDIF.
*
*  IF lv_sayi MOD 3 = 0.
*    CONCATENATE lt_3 lv_sayi INTO lt_3 SEPARATED BY ','.
*  ENDIF.
*
*  IF lv_sayi MOD 5 = 0.
*    CONCATENATE lt_5 lv_sayi INTO lt_5 SEPARATED BY ','.
*  ENDIF.
*ENDDO.
*
*" Son değer olarak 100'ü ekleyelim (2 ve 5 için geçerli)
*CONCATENATE lt_2 '100' INTO lt_2 SEPARATED BY ','.
*CONCATENATE lt_5 '100' INTO lt_5 SEPARATED BY ','.
*
*WRITE: '2''ye tam bölünebilen sayılar:', lt_2.
*SKIP.
*WRITE: '3''e tam bölünebilen sayılar:', lt_3.
*SKIP.
*WRITE: '5''e tam bölünebilen sayılar:', lt_5.

DATA: gv_index TYPE 1.
gv index = 0.
WRITE: '2 ye tam bölünebilen sayılar:'.
DO 101 TIMES.
gv_index=gv_index + 1.
IF gv_index MOD 2 EQ 0.
WRITE: gv_index.
ENDIF.
ENDDO.

gv_index = 0.
WRITE: '3 ye tam bölünebilen sayılar:'.
DO 101 TIMES.
gv_index=gv_index + 1.
IF gv_index MOD 3 EQ 0.
WRITE: gv_index.
ENDIF.
ENDDO.
gv_index=0.
WRITE: / '15 ye tam bölünebilen sayılar:'.
DO 101 TIMES.
gv_index=gv index + 1.
IF gv_index MOD 5 EQ 0.
WRITE gv_index
