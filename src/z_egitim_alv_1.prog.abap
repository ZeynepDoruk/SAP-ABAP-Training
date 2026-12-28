*&---------------------------------------------------------------------*
*& Report Z_EGITIM_ALV_1
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_alv_1.
*alv = aplication list viewet bi internal table ekrana basılmasıdır ve excel görünüm vardıe
*neler yapabiliriz: başlı font farklılı kolın renklendirme yazı fontı renki hücresel bazda renk verebilme
*toplam alam veri giriş verebilme alt çizme

*3 çeşit görüntülee çeşiti var
* *BASİT: DÜZ ALV
*  HİYERARŞİK : İKİ TABLO BİRLEŞTİRİLDİĞİNİ VE Bİ TABLO HEADER DİĞERİ ITEM BAZINDA
*  AĞAÇ YAPISI: KLASÖR ALV MANTIĞI

*
*EN ÖNEMLİ PARAM
*internal table
*screen olmal alvnin basılacağı
* fiels catalog alvyi ekrana basarkken yapılabilecek değişiklikler
*   kolon genişliği başlığı renkli event değer

*çok param var  bunlarla kısıtlayamayız

*FONK VE METHODLAR
*   ALV yi ekrana bakasrken kullanılan fonklar
*   salv :  field ve screen oluşturma zorunlulupu yok otomatik yapıyoe

*  reuse alv : screen oluşturmaya gerek yok otomarik
*  oo alv (clgui alv) : herşeyi oluşturman lazım


START-OF-SELECTION .
*ınternal table salv bağla sonra onu ekrana bas
  DATA: gt_sbook TYPE TABLE OF sbook,
        go_salv  TYPE REF TO cl_salv_table.


  SELECT * UP TO 20 ROWS FROM sbook INTO TABLE gt_sbook.

  cl_salv_table=>factory(

    IMPORTING
      r_salv_table   =   go_salv                       " Basis Class Simple ALV Tables
    CHANGING
      t_table        =  gt_sbook
  ).

  go_salv->display( ).
