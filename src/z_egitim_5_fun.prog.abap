*&---------------------------------------------------------------------*
*& Report Z_EGITIM_5_FUN
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_5_fun.

"--- FONKSİYOM MODÜLLERİ ----
" Fonksiyon modülü belli amaca hizemt ede yapıyı bi fonksiyon altında toplarız ve her programda
"kullanılırç bi kere yzs gerektiğinde kullan
"fonksiyon grubu belli amaca hizmet eden fonksiyonlarım bir başlık altında toplanması
"fonk grubunun içinde br çok fınj modülğ olabilir

"ilk fonk grubu oluşturulur bunuda se80  object katagoriden yapılır oradan function grubu seçili
"ve oluşturulacak olan func grubu yazılır entera bas böyle yok diyip oluşturalım mı diyecek sende yse bask oradan oluştur klasik aynı süreç
"fonnk modülünü ise se27 transaction kodundan yapılmaktadır.
"oradan fonk ismi yazlır create bas sonrasonda ise fon mod fonk gruba bağla orada satır var ve ilgili fonk grubun ismini yaz
"

"---- function grubu-----
"attributes tabıı: ismi func gruu işlem tiple vs var
"import tabı:fonk verilecek olan paremetrelerin tanımı yapılır
"export tabı: fonk çıkacak olan paremetleri yani fonk işlemi sonucu geri döndüreceği parmaetlreler
"changing tablı: importu alacak(inputu) ve içerisinde olana göre değiştirecek ve değişmiş ypıyı bize verecek bir yapıdan
"tables tabı:changn giib ama  stucutre vs gib değil table giib çalışıyor birden fazla satır datayı verebildeceğimiz bi yapı diyebiliriz.
"exceptions tabı: burada fonk da yaşanabilecek hataları öncden grüp buraya tanımlayacağımız ve fon vereceğiz
"source kod tabı. fonk kodlarının olduğu yer.

"importun içinde name tip associed tip vs var default value ise: bir değer verilmediğinde fonk bu değişkenin değeri ne olacak veya olacak mı
"optional kısmı ise  checkli olduğunda ben bu paremetreyi fonk göndermek zorunda değilim
"pass bu vlaue ise bu içeride değiştirilsin değiştirilmesin demek tıklı ise değitirilebilir.

"-----oluşturalan fonk mod programda nasıl kullanılır -------

"srart ofu üstünde tanımlamaları vs


DATA : gv_num1 TYPE int4,
       gv_num2 TYPE int4,
       gv_res  TYPE int4,
       gv_mes  TYPE char20.

START-OF-SELECTION.
*  "start alrtında oluşturulan formnlar kodlar vs olur
*  gv_num1 = 40.
*  gv_num2 = 0.
*  gv_mes = 'mesaj gönderildi0'.
*  CALL FUNCTION 'ZBK_EGITIM5_FONK'
*    EXPORTING
*      iv_num1         = gv_num1
*      iv_num2         = gv_num2
*    IMPORTING
*      ev_num          = gv_res
*    CHANGING
*      cv_mes          = gv_mes
*    EXCEPTIONS
*      divided_by_zero = 1
*      OTHERS          = 2.
*  IF sy-subrc EQ 0.
*    WRITE : / 'sonuc: ', gv_res, gv_mes.
*  ELSEIF sy-subrc EQ 1 .
*    WRITE: / '0 bölemezsiniz'.
*  ENDIF.
  CALL FUNCTION 'ZBK_EGITIM5_FONK_2'
    IMPORTING
      iv_mes     = gv_mes
      iv_res_num = gv_res.

  IF sy-subrc EQ 0.
    WRITE : / 'üretilen syı: ', gv_res, /  gv_mes.
    ENDIF.


*  "func çağırmak için pattern butonun bas üsstw
