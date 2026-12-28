*&---------------------------------------------------------------------*
*& Report Z_EGITIM_3
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_3.
*"--KULLANICI VERŞ GİRİŞİ
*
*"PARAMETRE KULLANICIDAN VERİ GİRİŞİ ALMAK İÇİ KULLANILIR
*
*"ÇOKLU TANIM
*"parametrerye verdiğimiz değişken ismi ile gözükür çalıştırınca tabik bu estetik olarak okey eğil bunu için
*"bunun için en üstteki menüden : goto>text elements > selection text
*PARAMETERS : p_num1   TYPE int4,
*             p_ogr_ad TYPE zbk_ogrenci_ad. "bir data elemti de tip olarak verebiliriz.
*
*"SELECT-OPTİONS şimdi select optiın ile bi aralık veririz alt değer ve üst
*"değer olacak şekilde yanında olan ok ikonunu tıklayarak neye göre seçeceğimizfelan exclude include vs vs .
*
*" SELECT OPTİONS yine tekli çoklu ve işte bunun dışında diğerler gibi çeşitli kullanımı vardır
*"select options da tip olarak vereceğimiz şey datadır naısl mı iki yürlüde yapılabili
*"bir data yı tanımlayacağız onu vereceğiz aşağıdaki gibi
*DATA: gv_ogr_soyad TYPE zbk_ogrenci_soyad.
*"sonra o datayı tip olara vereceğiz
*SELECT-OPTIONS s_ogrsyd FOR  gv_ogr_soyad.
*" ikinci yöntem ise direkt datayı vermek dolaylı olarak değil : tablodan direk alarak ama bunun içinde tablo tanımlı olmalı
*TABLES :zbk_ogrenci.
*SELECT-OPTIONS s_drs_ıd FOR zbk_ogrenci-zbk_ders_id.
*"NOT: değiken ismim 8 karakterden fazla olamaz.
*
*"CHECKBOX : KLASİK CHECK BOX İŞTE TİKLE SEÇECNEK SEÇMECE.
*
*PARAMETERS: p_chbx1 AS CHECKBOX.
*
*"radio button çoklu seçenek sunulur ama sadece bşr tanesini seçebilirsiniz. chbx çoklu hali gibi
*"SELECTION-SCREEN BEGIN OF block b11 with frame bu kod ile gruplama yaparız içindekileri bir çerçevenin içine alırız.
*" TITLE text-001 çerçeye bir başlık vermece goto>text element >text sembols burada tıtle text yanında yazılı olan ismi ekleyip
*"tamsil ettiği değri yazıyoruz 001 yaş aralığı gib
*SELECTION-SCREEN BEGIN OF block b11 with frame TITLE text-001.
*PARAMETERS :p_rad1 RADIOBUTTON GROUP gr1,
*            p_rad2 RADIOBUTTON GROUP gr1,
*            p_rad3 RADIOBUTTON GROUP gr1.
*SELECTION-SCREEN END OF BLOCK   b11.
*SELECTION-SCREEN BEGIN OF block b12 with frame TITLE text-002.
*PARAMETERS : p_rad4 RADIOBUTTON GROUP gr2,
*             p_rad5 RADIOBUTTON GROUP gr2.
*SELECTION-SCREEN END OF BLOCK   b12.

"---- ÖDEV 1----
*PARAMETERS : p_num1 TYPE int4.
*IF  p_num1 > 0 AND p_num1 < 25.
*  WRITE:/ 'sayı 0 ile 25 arasında'.
*
*ELSEIF  p_num1 > 25 AND p_num1 < 50.
*  WRITE: /'sayı 25 ile 50 arasında'.
*
*ELSEIF  p_num1 > 50 AND p_num1 < 75.
*  WRITE: / 'sayı 50 0 ile 75 arasında'.
*
*ELSEIF  p_num1 > 75 AND p_num1 < 100.
*  WRITE: / 'sayı 75 ile 100 arasında'.
*
*ELSE.
*  WRITE: /  'sayı 100 den büyül'.
*ENDIF.

"--- ÖDEV 2---

*
*PARAMETERS: p_sayi1 TYPE i,
*            p_sayi2 TYPE i,
*            p_sayi3 TYPE i.
*
*START-OF-SELECTION.
*
*  " Birinci sayı ortada mı?
*  IF ( ( p_sayi1 > p_sayi2 AND p_sayi1 < p_sayi3 ) OR ( p_sayi1 < p_sayi2 AND p_sayi1 > p_sayi3 ) ).
*    WRITE: 'Birinci sayı diğer iki sayının ortasındadır.'.
*
*  " İkinci sayı ortada mı?
*  ELSEIF ( ( p_sayi2 > p_sayi1 AND p_sayi2 < p_sayi3 ) OR ( p_sayi2 < p_sayi1 AND p_sayi2 > p_sayi3 ) ).
*    WRITE: 'İkinci sayı diğer iki sayının ortasındadır.'.
*
*  " Üçüncü sayı ortada mı?
*  ELSEIF ( ( p_sayi3 > p_sayi1 AND p_sayi3 < p_sayi2 ) OR ( p_sayi3 < p_sayi1 AND p_sayi3 > p_sayi2 ) ).
*    WRITE: 'Üçüncü sayı diğer iki sayının ortasındadır.'.
*
*  ELSE.
*    WRITE: 'Ortada olan sayı bulunamadı veya sayılar eşit.'.
*  ENDIF.
"---- ÖDEV 3--- check box için

*DATA gv_numb1 TYPE i VALUE 10.
*
*PARAMETERS: p_chbx1 AS CHECKBOX,
*            p_chbx2 AS CHECKBOX,
*            p_chbx3 AS CHECKBOX.
*IF  p_chbx1 EQ abap_true.
*  gv_numb1 = gv_numb1 + 2.
*ENDIF.
*IF p_chbx2 eq abap_true.
*  gv_numb1 = gv_numb1 + 3.
*ENDIF.
*IF p_chbx3 eq abap_true.
*  gv_numb1 = gv_numb1 + 5.
*ENDIF.
*
*WRITE: / gv_numb1.

"--- ÖDEV 4--- radio button

" TITLE text-001 çerçeye bir başlık vermece goto>text element >text sembols burada tıtle text yanında yazılı olan ismi ekleyip
*"tamsil ettiği değri yazıyoruz 001 yaş aralığı gib
*SELECTION-SCREEN BEGIN OF BLOCK b11 WITH FRAME TITLE TEXT-001.
*
*DATA : gv_res TYPE p DECIMALS 1.
*PARAMETERS: p_num1 TYPE i,
*            p_num2 TYPE i.
*PARAMETERS :p_rad1 RADIOBUTTON GROUP gr1,
*            p_rad2 RADIOBUTTON GROUP gr1,
*            p_rad3 RADIOBUTTON GROUP gr1,
*            p_rad4 RADIOBUTTON GROUP gr1.
*SELECTION-SCREEN END OF BLOCK   b11.
*
*IF p_rad1 EQ abap_true.
*
*  gv_res = p_num1 + p_num2 .
*  WRITE / gv_res.
*ENDIF.
*IF p_rad2 EQ abap_true.
*
*  gv_res = p_num1 - p_num2 .
*  WRITE / gv_res.
*ENDIF.
*IF p_rad3 EQ abap_true.
*
*  gv_res = p_num1 / p_num2 .
*  WRITE / gv_res.
*ENDIF.
*IF p_rad4 EQ abap_true.
*
*  gv_res = p_num1 * p_num2 .
*  WRITE / gv_res.
*ENDIF.

*PARAMETERS: p_numl TYPE 1,
*            p_num2 TYPE 1.
*PARAMETERS:
*  p_sum RADIOBUTTON GROUP grl,
*  p_sub RADIOBUTTON GROUP grl,
*  p_mul RADIOBUTTON GROUP grl,
*  p_div RADIOBUTTON GROUP grl.
*DATA: gv_result TYPE i.
*
*START-OF-SELECTION.
*  CASE abap_true.
*    WHEN p_sum.
*      gv_result = p_numl + p_num2.
*    WHEN p_sub.
*      gv_result = p_numl - p_num2.
*    WHEN p_mul.
*      gv_result = p_numl * p_num2.
*    WHEN p_div.
*      gv_result = p_numl / p_num2.
*  ENDCASE.
*  WRITE: gv_result.
