*&---------------------------------------------------------------------*
*& Report Z_EGITIM_4
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_4.
**INCLUDE z_egitim_5_top.
INCLUDE z_egitim_4_form.
INCLUDE z_egitim_4_odev_form.
**
**PARAMETERS : p_num1  TYPE i.
**"--- EVENTS BLOCKLARI
**"eveNtS blocklar  program akışını düzene sokmak ve programın takibini yapmak için kullanınılır.
**" ini
**"INITIALIZATION ekrana girile kullanııc paremetreerinden önce çalışmasını istediğimiz şeyler
**"yani program çalışmadan çalışacak şeyler ekrana gelmeden önce çalışan kod bloklrarı
**INITIALIZATION.
**p_num1 = 12.
**
**"at SELECTION-SCREEN scrrende kullanılan ınput paremetlerini özelleştirmemize  yarayan yapı
**"ekranda işlem yapma kısmı mesela enterea basma yani ekranda yapılan her işlem için burası kullanılır
**"yani işte veri gime vvs felan hani
**at SELECTION-SCREEN .
**   p_num1 = p_num1 + 1.
**
**
**"START-OF-SELECTION :  user interface kısmı geçince prgram run edilince çalışacak kodlar burda yerlaır
**START-OF-SELECTION.
**WRITE ' START-OF-SELECTION.'.
**"END-of-SELECTION  program bitmeden ypılack  olan şeyler
**END-of-SELECTION.
**WRITE ' end-OF-SELECTION.'.
**
**--- FORM ----
**FORMLAR OOP MANTIĞINI KULLANMAMIZA YARAYAN  Bİ KOD YAZDIK VE BU KODU SÜREKLİ YAZMAK İSTEMİYORSAK EĞER
**AMA SÜREKLİ KULLANACAKSAN BU KODU İŞTWE FORMLAR BURDA DEVREYE GİRER
**
**
**INITIALIZATION.
**
**AT SELECTION-SCREEN.
**
**
**START-OF-SELECTION.
**  PERFORM sayiya_bir_ekle.
**
**  WRITE / gv_num1.
**
**
**  PERFORM iki_sayi_carp USING 5
**        8.
**  gv_num2 = 15.
**  gv_num3 = 5.
**  PERFORM iki_sayi_fark USING gv_num2
**        gv_num3.
**
**
**END-OF-SELECTION.
**FORM sayiya_bir_ekle.
**  gv_num1 = gv_num1 + 1.
**ENDFORM.
**
**"formlara paremetre eklemek
**
**FORM iki_sayi_carp USING p_num1
**      p_num2.
**  DATA lv_res TYPE i.
**  lv_res = p_num1 * p_num2 .
**  WRITE: / 'sonuç :', lv_res.
**ENDFORM.
**
**
***&---------------------------------------------------------------------*
***& Form IKI_SAYI_FARK
***&---------------------------------------------------------------------*
***& text
***&---------------------------------------------------------------------*
***&      --> GV_NUM2
***&      --> GV_NUM3
***&---------------------------------------------------------------------*
**FORM iki_sayi_fark  USING    p_gv_num2
**                             p_gv_num3.
**  DATA lv_res TYPE i.
**  lv_res = p_gv_num2 - p_gv_num3.
**  WRITE: / 'sonuç :', lv_res.
**
**ENDFORM.
**
**"değilkenlerin başına koyduğumuz şeyler şimdi baktığında g gloabal yani her yerde kullanılabilir
**
**
**
**
**
**---- INCLUDE ----
**
**yukarıdada görüldüğü gibi yazdığımız bütün kodlar aynı sayfada olduğu için
**anlaşıması zor ve karmaşık oluyor
**daha rahat anlışma vs için ise modüler hale getirmek için işte ıncludeyi kullanıoruz
**ve böylece bütünk kodlar aynı sayfada olmuyor.
**ınclude için oluşturduğumuz programıın tipini include olarak değiştiririz yani tek başıma çalışmaz main değil ama bi programın içinde çalışabilir gibisinden
**
**
**
**
**"l ise her yerde kullanılamazloka demek formun vs içinde olururalnalara denir.

"---- ÖDEV 1 ----
*
*PARAMETERS : gv_num1 TYPE i,
*gv_num2 TYPE i.
*
*PERFORM iki_sayi_bol USING gv_num1
*      gv_num2.
**&---------------------------------------------------------------------*
**& Form IKI_SAYI_BOL
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**&      --> GV_NUM1
**&      --> GV_NUM2
**&---------------------------------------------------------------------*
*FORM iki_sayi_bol  USING    p_gv_num1
*                            p_gv_num2.
*  data lv_res TYPE p DECIMALS 2.
*
*  IF p_gv_num1 >= p_gv_num2.
*    lv_res = p_gv_num1 / p_gv_num2 .
*    WRITE : / 'sonuç : ' , lv_res.
* else.
*   lv_res = p_gv_num2 / p_gv_num1 .
*    WRITE : / 'sonuç : ' , lv_res.
*
*  ENDIF.
*
*ENDFORM.

"---- ÖDEV 2 ----

*START-OF-SELECTION.
*PERFORM burak.
*PERFORM abap.
*PERFORM yazilim.
*PERFORM biraz.
*PERFORM zorlaniyor.
*PERFORM ama.
*PERFORM yazilim.
*PERFORM dillerinden.
*PERFORM abap.
*PERFORM burak.
*PERFORM icin.
*PERFORM hic.
*PERFORM zor.
*PERFORM degil.
*WRITE /.
*
*PERFORM burak.
*PERFORM biraz.
*PERFORM isterse.
*PERFORM yapar.
*WRITE /.
*
*PERFORM burak.
*PERFORM yazilim.
*PERFORM dillerinden.
*PERFORM abap.
*PERFORM yazilim.
*PERFORM zor.
*PERFORM degil.
*WRITE /.

"---- ÖDEV 3 -----
PARAMETERS: p_user TYPE c LENGTH 20,
            p_pass TYPE c LENGTH 20.

AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    IF screen-name EQ ' p_pass'.
      screen-invisible = 1.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

START-OF-SELECTION.

  IF p_user = 'sapuser' AND p_pass = '12345678'.
    WRITE: 'Başarılı bir şekilde sisteme bağlandınız.'.
  ENDIF.
