*&---------------------------------------------------------------------*
*& Report Z_EITIM_6_PACKAGE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT Z_EITIM_6_PACKAGE.

**sap jargonda 3 tane sistem var
* 1 dev.: danışmanların yazılmların vs geliştrildiği sistem
*2 qua : geliştirilen sistemin test edildi-i sisttem
*3. prod : müşterinin kullanmaya başladığı sistem
*genelde bu sistemlerin kısa kodları dev son harfi d  kalite kontrolün son q ve canlı sis b
* ve bu sistemler farklı ıpler üzerinden yönetilir
*clint mantığı ise var ola bi sistemde farklı bir session açılması olarak diyebiliriz . şimdi bu 3 sistem 3 ayrı ıp dedik ama dev de mesela 2 farkı yönetmek istediğim bi yapı olabilir .
*bunuda clint ile yazdığım programlar her clint için geçerli ama datalar clint bazında değişiyor
*request :
*bi program yazdım ve ben buna bi rquest aldım sonra bu requesti qua ya geçirdim oradan da profd ageçti böylece canlıya aldık ama bunu request ile yapıyoruz tyani
*se10 dan oluşturabiliriz
*4 çeşidi var
*cus : clint bazında alınan requestler
*work: sistem bazında
* transport: alınan requestlerin  tek bi rquest altında toplanmasını sağlayan req
* relocation :
* req olultuturkken ismi yaz sonra açıklama
