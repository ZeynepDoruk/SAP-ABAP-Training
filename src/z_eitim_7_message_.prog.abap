*&---------------------------------------------------------------------*
*& Report Z_EITIM_7_MESSAGE_
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_eitim_7_message_ MESSAGE-ID zbk_. "direk program içinde mesaj classını kullanma

*gösterme yöntemimleri 6  tane tip var 3 tanesin progmaın altında gösterilebilir . warning success ve errror . 2 tanesi message box olarak gösterilir error veya bilgi mesaji 1 tane exito olan
*program terminteed dump mesajı

START-OF-SELECTION.
*MESSAGE 'hello abap world  ' TYPE 'S' . "program altı success  mes
*MESSAGE 'hello abap world  ' TYPE 'S'  DISPLAY LIKE 'I' . " mesajların açlışşma mantığından ziyade ikonlarını değiştirebilieiz S I W E  A X verilebilir bu mssg box içinde yapılabilir.
*MESSAGE 'hello abap world  ' TYPE 'I' . "messg box bilgilendirme mesajı
*MESSAGE 'hello abap world  ' TYPE 'W' . "prog altı uyarı msg ro ilerlemesini durdurabilir düzeltilebilir durduma
*MESSAGE 'hello abap world  ' TYPE 'E' . " prog altı hata mesh pro ilerlemesini durdurabilir bu dah viddi bi sorun var gibi
*MESSAGE 'hello abap world  ' TYPE 'A' . "mssg box hata mesaj tamama basınca prog çıkış yapar
*MESSAGE 'hello abap world  ' TYPE 'X' . "dump mesajı.

*MESSAGE text-001 TYPE 'I' .
*MESSAGE text-001 TYPE 'S' .

* se91 den mesaj classı  oluşturabilirim istediğim yerde kulllanabilirim

*MESSAGE i000(zbk_). "classli mesaj
*MESSAGE i000 . "classli mesaj


*mesaj classında paremetre kullanmak istersem eğer classa giderim yani dinamaik progrmamdan göndererek çalışma bunu için classta dinamik olmasını istediğime & işateri kouyorum
*sonra porgramda with ile günü ekliyorum
*MESSAGE i001 WITH 'çarşamdba' . "dinamik örnek
*MESSAGE i002 WITH 'çarşamdba' 'perşembe' . "dinamik çoklu örnek
MESSAGE i002 WITH 'çarşamdba' 'perşembe' . "dinamik çoklu örnek


data: lv_gun TYPE CHAR20.
lv_gun = 'perşembe'.
MESSAGE i002 WITH 'çarşamdba' lv_gun . "dinamik çoklu örnek


  WRITE  'messaj eitim vidosu' .
