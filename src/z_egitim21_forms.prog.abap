**&---------------------------------------------------------------------*
**& Include          Z_EGITIM21_FORMS
**&---------------------------------------------------------------------*
**&---------------------------------------------------------------------*
**& Form GET_DATA
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**& -->  p1        text
**& <--  p2        text
**&---------------------------------------------------------------------*
*FORM get_data .
*  SELECT h~ebeln i~ebelp h~bstyp h~bsart i~matnr i~menge i~meins
*     INTO TABLE gt_list
*     FROM ekko AS h
*     INNER JOIN ekpo AS i ON i~ebeln = h~ebeln
*     INTO TABLE gt_list.
*ENDFORM.
**&---------------------------------------------------------------------*
**& Form SET_FC
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**& -->  p1        text
**& <--  p2        text
**&---------------------------------------------------------------------*
*FORM set_fc .
*  "bu bi yöntem
*
**  PERFORM set_fc_sub USING  'EBELN' 'PO No' '0' ''.
**  PERFORM set_fc_sub USING  'EBELP' 'Kalem' '1' ''.
**  PERFORM set_fc_sub USING  'BSTYP ' 'Bstyp' '2' ''
**  PERFORM set_fc_sub USING  'BSART' 'Bsart' '3' ''.
**  PERFORM set_fc_sub USING  'MATNR' 'Malzeme' '4' '' .
**  PERFORM set_fc_sub USING  'MENGE' 'Miktar' '5' 'X'.
**  PERFORM set_fc_sub USING  'MEINS' 'ölçü birimi' '6'''.
*
*  " ft merge ise içeride oluşturduğum bi internal tabel vetya tdatabase seviysende oluşturduğum structure olabilir
*  "ÇALIŞTIRILMIŞ HALİNE YENİ Bİ SATIR EKLERSEK GELMEYEBİLİR ÇÜNKÜ CACHEDEN BUFFERDEN EÇKER PROG ÇIKIP GİRİNCE NORMAL ÇALIŞIR
*
*
*  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
*    EXPORTING
*      i_program_name = sy-repid
*"     i_internal_tabname = 'GT_LIST'
**     i_structure_name   = DATABASE SEVİYESİNDE BİR STRUCTURE BEKLİYOR
**"Bu ekranda SE11'de ZBK_EGT_0022_S adında bir DDIC yapısı (structure) oluşturduk. Açıklaması "alv fieldcatalog merge structure" olarak girilmiş. Yapı, EKKO ve EKPO'dan okuyacağımız alanların tiplerini tek bir yerde topluyor: EBELN, EBELP, BSTYP, BSART
**ve MATNR alanları SAP'nin hazır data element'lerine bağlanmış, MENGE alanı ise BSTMG tipinde. Bu yapı, programdaki TYPES bloğunun veritabanı sözlüğündeki karşılığıdır ve ileride ALV'nin field catalog'unu otomatik üretmek için de kullanılabilir.
***
***MENGE alanı için Reference table olarak kendi yapımızı, Ref. field olarak da MEINS alanını verdik. Miktar alanları (QUAN tipi) tek başına bir anlam taşımaz. 15 adet, 2.5 kg veya 100 metre gibi değerlerin hangi birimle okunacağını bilmek gerekir. SAP bu
**yüzden miktar alanlarını bir birim alanına bağlar, buna referans denir. MEINS de temel ölçü birimini tutan alandır. Bu bağlantı sayesinde ALV miktarı doğru ondalık hassasiyetiyle ve birimiyle gösterebilir. Gerçek SAP tablosu EKPO'da da MENGE alanı aynı
**şekilde MEINS alanına bağlıdır, biz de sözlükteki bu yapıyı birebir taklit ettik.
***
***Neden kendi tablomuzda birim alanını ayrıca tanımlamadık sorusuna gelince: Programdaki qty_list tipinde MEINS yoktu ve bu yüzden ALV'ye miktarın hangi birimle olduğunu bildirecek bir bilgi gitmiyordu. Ayrıca yapıyı SE11'de tanımlamak, TYPES ile program
**içinde tanımlamaya göre birkaç avantaj sağlar. Yapı tüm programlarda yeniden kullanılabilir, SE11'den görülüp değiştirilebilir ve ALV'nin field catalog'unu alan tiplerinden otomatik üretmesine (REUSE_ALV_FIELDCATALOG_MERGE veya LVC_FIELDCATALOG_MERGE)
**imkan verir. "Merge structure" adı da buradan geliyor. Böylece add_fieldcat ile elle kolon kolon tanımladığımız field catalog yerine, yapıdaki alanlardan otomatik bir katalog çıkarılabilir.
***
***Bu yapıyı programda kullanmak için TYPES bloğunu kaldırıp şu şekilde tanımlamak yeterli olur:
*      i_inclname     = sy-repid
*    CHANGING
*      ct_fieldcat    = gt_fieldcatalog.
*ENDFORM.
**&---------------------------------------------------------------------*
**& Form SET_LAYOUT
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**& -->  p1        text
**& <--  p2        text
**&---------------------------------------------------------------------*
*FORM set_layout .
*  "f,eld catalog  ile ekrana basmyı yapıyoruz alvlerde
*  "filed name ekrana basama bilmem için tekk tek kolanrımı eklemem lazım kolon şsaşmlkerini şilgil itablomun
*
*
*  "catalog ile kolon bazllı değişimler layout ile ise alv üzerinde değişklikler
*
*
*  gs_layout-window_titlebar = 'aaaa'.
*  gs_layout-zebra = abap_true.
*ENDFORM.
**&---------------------------------------------------------------------*
**& Form DİSPLAY_ALV
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**& -->  p1        text
**& <--  p2        text
**&---------------------------------------------------------------------*
*FORM display_alv .
*
*  gs_event-name = slis_ev_top_of_page.
*  gs_event-form = 'TOP_OF_PAGE'.
*  APPEND gs_event to gt_events.
*
*  "call back yapılar
*  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
*    EXPORTING
**     I_INTERFACE_CHECK      = ' '
**     I_BYPASSING_BUFFER     = ' '
**     I_BUFFER_ACTIVE        = ' '
* "     i_callback_program     = sy-repid "form ismi sadece yterle olmuyor bu formuın hangi programda kullanılacağınıda yazmamız gerekiyor sy repid ise içinde bulunduığu prog kullancağız demek
**     I_CALLBACK_PF_STATUS_SET          = ' ' " gui status eventler
**     I_CALLBACK_USER_COMMAND           = ' ' " buton func kodunu yakalanan kısım
* "     i_callback_top_of_page = 'TOP_OF_PAGE'  "sayfa üstü YSAPILACAK İEYLŞER,N FORMUNUN İSMİNİ EKLEDİK
**     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
**     I_CALLBACK_HTML_END_OF_LIST       = ' '
**     I_STRUCTURE_NAME       =
**     I_BACKGROUND_ID        = ' '
**     I_GRID_TITLE           =
**     I_GRID_SETTINGS        =
*      is_layout              = gs_layout
*      it_fieldcat            = gt_fieldcatalog
**     IT_EXCLUDING           =
**     IT_SPECIAL_GROUPS      =
**     IT_SORT                =
**     IT_FILTER              =
**     IS_SEL_HIDE            =
**     I_DEFAULT              = 'X'
**     I_SAVE                 = ' '
**     IS_VARIANT             =
*     IT_EVENTS              =  gt_events "IT_EVENTS, ALV'ye "belirli olaylar olduğunda şu FORM'u çalıştır" listesini vermek için kullanılan parametredir
** Not: gt_event ve gs_event
*
**Tanım
**s
**gt_event (TYPE slis_t_event): Olay eşleştirmelerinin tutulduğu internal table.
**gs_event (TYPE slis_alv_event): Tabloya tek bir satır eklemeden önce kullanılan work area (çalışma alanı).
**
**Satır yapısı
**
**name: Olayın adı (ör. TOP_OF_PAGE, END_OF_LIST, USER_COMMAND)
**form: Olay gerçekleştiğinde çalışacak FORM'un adı
*
*
*
*"    IT_EVENT_EXIT          =
**     IS_PRINT               =
**     IS_REPREP_ID           =
**     I_SCREEN_START_COLUMN  = 0
**     I_SCREEN_START_LINE    = 0
**     I_SCREEN_END_COLUMN    = 0
**     I_SCREEN_END_LINE      = 0
**     I_HTML_HEIGHT_TOP      = 0
**     I_HTML_HEIGHT_END      = 0
**     IT_ALV_GRAPHICS        =
**     IT_HYPERLINK           =
**     IT_ADD_FIELDCAT        =
**     IT_EXCEPT_QINFO        =
**     IR_SALV_FULLSCREEN_ADAPTER        =
** IMPORTING
**     E_EXIT_CAUSED_BY_CALLER           =
**     ES_EXIT_CAUSED_BY_USER =
*    TABLES
*      t_outtab               = gt_list
** EXCEPTIONS
**     PROGRAM_ERROR          = 1
**     OTHERS                 = 2
*    .
*  IF sy-subrc <> 0.
** Implement suitable error handling here
*  ENDIF.
*ENDFORM.
*
*
*FORM set_fc_sub USING p_fieldname
*  p_seltext_m p_colpos p_do_sum.
*  CLEAR gs_fieldcatalog.
*  gs_fieldcatalog-fieldname = p_fieldname.
*  gs_fieldcatalog-seltext_m = p_seltext_m.
*  gs_fieldcatalog-col_pos   = p_colpos.
*  gs_fieldcatalog-do_sum = p_do_sum. " bu sadece sayı olanlar için kullanılıor eğer sayı dışında ise bu paremetreyi boş göndeririz etkin hali ise X
*  APPEND gs_fieldcatalog TO gt_fieldcatalog.
*ENDFORM.
*
*FORM top_of_page.
*
*ENDFORM.
*&---------------------------------------------------------------------*
*& Include          Z_EGITIM21_FORMS
*&---------------------------------------------------------------------*

FORM get_data.
  SELECT f~carrid f~connid f~fldate
         p~cityfrom p~cityto
         f~price f~currency
    INTO CORRESPONDING FIELDS OF TABLE gt_list
    FROM sflight AS f
    INNER JOIN spfli AS p
      ON  p~carrid = f~carrid
      AND p~connid = f~connid.



  LOOP AT gt_list INTO gs_list.
    gs_list-line_color = 'C500'. "4 karakter gitilir ilk c ikinci col  renk değeri üçüncü int koyuluk 0 EN AÇIK  inv ise foreCOLOE 1 volor mu backgroun  0mu
*  MODIFY gt_list FROM gs_list.
    "2bu renklendirme klonlarımızın değerlerine göre iflerle değiştirebilir şartlar konuşabilir
    IF gs_list-carrid EQ 'AA'  .
      CLEAR gs_cell_color.
      gs_cell_color-color-col = '6'.
      gs_cell_color-color-int = '0'.
      gs_cell_color-color-inv = '0'.
      gs_cell_color-fieldname = 'CONNID'.
      APPEND gs_cell_color TO  gs_list-cell_color. "alv içnde alv intenal içnd internal
      MODIFY gt_list FROM gs_list.

    ENDIF.
  ENDLOOP.


ENDFORM.

"FORM set_fc.
*  PERFORM set_fc_sub USING 'CARRID'   'Havayolu'    0.
*  PERFORM set_fc_sub USING 'CONNID'   'Bağlantı'    1.
*  PERFORM set_fc_sub USING 'FLDATE'   'Uçuş Tarihi' 2.
*  PERFORM set_fc_sub USING 'CITYFROM' 'Kalkış'      3.
*  PERFORM set_fc_sub USING 'CITYTO'   'Varış'       4.
*  PERFORM set_fc_sub USING 'PRICE'    'Fiyat'       5.
*  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
*    EXPORTING
*      i_program_name = sy-repid
*"     i_internal_tabname = 'GT_LIST'
**     i_structure_name   = DATABASE SEVİYESİNDE BİR STRUCTURE BEKLİYOR
**"Bu ekranda SE11'de ZBK_EGT_0022_S adında bir DDIC yapısı (structure) oluşturduk. Açıklaması "alv fieldcatalog merge structure" olarak girilmiş. Yapı, EKKO ve EKPO'dan okuyacağımız alanların tiplerini tek bir yerde topluyor: EBELN, EBELP, BSTYP, BSART
**ve MATNR alanları SAP'nin hazır data element'lerine bağlanmış, MENGE alanı ise BSTMG tipinde. Bu yapı, programdaki TYPES bloğunun veritabanı sözlüğündeki karşılığıdır ve ileride ALV'nin field catalog'unu otomatik üretmek için de kullanılabilir.
***
***MENGE alanı için Reference table olarak kendi yapımızı, Ref. field olarak da MEINS alanını verdik. Miktar alanları (QUAN tipi) tek başına bir anlam taşımaz. 15 adet, 2.5 kg veya 100 metre gibi değerlerin hangi birimle okunacağını bilmek gerekir. SAP bu
**yüzden miktar alanlarını bir birim alanına bağlar, buna referans denir. MEINS de temel ölçü birimini tutan alandır. Bu bağlantı sayesinde ALV miktarı doğru ondalık hassasiyetiyle ve birimiyle gösterebilir. Gerçek SAP tablosu EKPO'da da MENGE alanı aynı
**şekilde MEINS alanına bağlıdır, biz de sözlükteki bu yapıyı birebir taklit ettik.
***
***Neden kendi tablomuzda birim alanını ayrıca tanımlamadık sorusuna gelince: Programdaki qty_list tipinde MEINS yoktu ve bu yüzden ALV'ye miktarın hangi birimle olduğunu bildirecek bir bilgi gitmiyordu. Ayrıca yapıyı SE11'de tanımlamak, TYPES ile program
**içinde tanımlamaya göre birkaç avantaj sağlar. Yapı tüm programlarda yeniden kullanılabilir, SE11'den görülüp değiştirilebilir ve ALV'nin field catalog'unu alan tiplerinden otomatik üretmesine (REUSE_ALV_FIELDCATALOG_MERGE veya LVC_FIELDCATALOG_MERGE)
**imkan verir. "Merge structure" adı da buradan geliyor. Böylece add_fieldcat ile elle kolon kolon tanımladığımız field catalog yerine, yapıdaki alanlardan otomatik bir katalog çıkarılabilir.
***
***Bu yapıyı programda kullanmak için TYPES bloğunu kaldırıp şu şekilde tanımlamak yeterli olur:
*      i_inclname     = sy-repid
*    CHANGING
*      ct_fieldcat    = gt_fieldcatalog.

FORM set_fc.
  PERFORM set_fc_sub USING 'CARRID'   'Havayolu'    0 ''.
  PERFORM set_fc_sub USING 'CONNID'   'Bağlantı'    1 'X'.
  PERFORM set_fc_sub USING 'FLDATE'   'Uçuş Tarihi' 2 ''.
  PERFORM set_fc_sub USING 'CITYFROM' 'Kalkış'      3 ''.
  PERFORM set_fc_sub USING 'CITYTO'   'Varış'       4 'X'.
  PERFORM set_fc_sub USING 'PRICE'    'Fiyat'       5 ''.
*  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
*    EXPORTING
*      i_program_name         = sy-repid
*      i_internal_tabname     = 'GT_LIST'
*    CHANGING
*      ct_fieldcat            = gt_fieldcatalog.
ENDFORM.

FORM set_fc_sub USING p_fieldname p_text p_pos p_hotspot.
  CLEAR gs_fieldcatalog.
  gs_fieldcatalog-fieldname = p_fieldname.
  gs_fieldcatalog-seltext_m = p_text.
  gs_fieldcatalog-col_pos   = p_pos.
  gs_fieldcatalog-hotspot = p_hotspot. "bu özellik altı çizili yyazar aktifletişilirse ama üstüne tıklanınca bu özelliği aktif olana tek tıklanmasına rağmen çift tık func kodu tetiklenmir çaılışır
  IF p_fieldname = 'PRICE'.
    gs_fieldcatalog-cfieldname = 'CURRENCY'.
    gs_fieldcatalog-do_sum = 'X'.
  ENDIF.
  APPEND gs_fieldcatalog TO gt_fieldcatalog.
ENDFORM.

FORM set_layout.
  gs_layout-window_titlebar   = 'SFLIGHT / SPFLI Uçuş Listesi'.
  gs_layout-zebra             = abap_true.
  gs_layout-colwidth_optimize = abap_true.
  gs_layout-box_fieldname = 'SELKZ'. " alvd kolon seçmke için oluıruduğumuz bir surun vardı internal tablomuzda o sutunun ismini veriyoruz alv ayalrında ve o sutunu box tipinde olduğunud söylüyoruz
  gs_layout-info_fieldname = 'LINE_COLOR'. " ALVD RENKELNEDİRME YAPMALİÇİN ÖNCE İNT TABLOYA RENK KOLUNUNU EKLDİN ŞİMDİ BU KOLONU ALV DE LAYOUTTA VERİYORUZ KKİ RENK VEREBİLERİM
  "BENİM  alvdemki line colo sutunu alv m renklendirmek için kullanıclaak selkz içinde aynıısı o kolon arık satır saymak için kullanılacak
  gs_layout-edit = abap_true.
  gs_layout-coltab_fieldname = 'CELL_COLOR'.  "alv de celler için yapılan renklendirme içi bi kolon ekledin int table bu ve kolunu re için kullnacağımı ayarladım hücre renklendşrmesi
ENDFORM.

FORM display_alv.
*  "GT_EVENTS BŞ TABLO VE EVENTLARMIIZI TUTTUĞUMUZ Bİ TABLO GS EVENT İSE BU TABLOYA EKLEEMEK İÇİN KULLANIDIĞIMI YAPI STRUCTURE
*  CLEAR gs_event.
*  gs_event-name = slis_ev_top_of_page. "HANGİ EVENT YASPAVAK
*  gs_event-form = 'TOP_OF_PAGE'. "top of page event eklenmesi FOTRMUN İSMİ  TETİKLENİNVE HANGİ FORM ÇALIŞACAK
*  APPEND gs_event TO gt_events.  " TABLOMUZA EKLENMESİ
*
*  CLEAR gs_event.
*  gs_event-name = slis_ev_end_of_list.
*  gs_event-form = 'END_OF_PAGE'.  "end of page eventlerinin eklenmesi
*  APPEND gs_event TO gt_events.
*
*  "gui satus butonlarının eventlerini eklenmesi için
**  CLEAR gs_event.
**  gs_event-name = slis_ev_pf_status_set .
**  gs_event-form = 'SET_PF_STATUS'.  "gu statusun eklenmesi eventlerinin eklenmesi
**  APPEND gs_event TO gt_events.
*
*  CLEAR gs_exclude.
*  gs_exclude-fcode = '&UMC'.
*  APPEND gs_exclude TO gt_exclude.
*  "şimdi normda bizim kendi gui statumüz var tamam mı kullandığımı ama biz bunu eğer kapatırsa reusen kendi gui statüsü de var ve onuda otoamtik devreye alıyor biz ıt exluce onuun üzerindeki
*  "butonları kpatmak iiçn kulnıırız
*
*  CLEAR gs_sort.
*  gs_sort-spos = 1."çoklu sıralmada öncellik belirmele
*  gs_sort-tabname = 'GT_LIST' .
*  gs_sort-fieldname = 'CARRID' .
*  gs_sort-down = abap_true .
*  APPEND gs_sort TO gt_sort.
*
*  CLEAR gs_sort.
*  gs_sort-spos = 2."çoklu sıralmada öncellik belirmele
*  gs_sort-tabname = 'GT_LIST' .
*  gs_sort-fieldname = 'CONNID' .
*  gs_sort-up = abap_true .
*  APPEND gs_sort TO gt_sort.
*
*
*  CLEAR gs_filter.
*  gs_filter-tabname = 'GT_LIST'.
*  gs_filter-fieldname = 'CONNID'.
*  gs_filter-sign0 = 'I'.
*  gs_filter-optio = 'EQ'. "EŞİT Mİ ARALIK MI HANGİSANE GÖÇRE OLARA
*  gs_filter-valuf_int = 17.  "FİLTRE DEĞERİM
*  APPEND gs_filter TO gt_filter.

*I_SAVE = ' '  --> Display variants cannot be saved
*I_SAVE = 'X'  --> Standard save mode
*I_SAVE = 'U'  --> User-specific save mode
*I_SAVE = 'A'  --> Standard and user-specific save mode
"  gs_variant = 'ZEYNEP'.
  "call back yapılar
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
*     I_INTERFACE_CHECK       = ' '
*     I_BYPASSING_BUFFER      = ' '
*     I_BUFFER_ACTIVE         = ' '
      i_callback_program      = sy-repid "form ismi sadece yterle olmuyor bu formuın hangi programda kullanılacağınıda yazmamız gerekiyor sy repid ise içinde bulunduığu prog kullancağız demek
"     i_callback_pf_status_set = 'SET_PF_STATUS ' " gui status eventler pf sratus ile toolbar ve butonlar eklediğimiz aktifleştirdiğimz vs v s status
      "PARAMETRE BEKLE BU STATUS O YÜZDEN KULLANMASAM BİLE FORMUNDA ONA UYGUN OLMALI
      i_callback_user_command = 'USER_COMM' " buton func kodunu yakalanan kısım 2 PARAMETRE ALIR
"     i_callback_top_of_page  = 'TOP_OF_PAGE'  "sayfa üstü YSAPILACAK İEYLŞER,N FORMUNUN İSMİNİ EKLEDİK
*     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*     I_CALLBACK_HTML_END_OF_LIST       = ' '
*     I_STRUCTURE_NAME        =
*     I_BACKGROUND_ID         = ' '
*     I_GRID_TITLE            =
*     I_GRID_SETTINGS         =
      is_layout               = gs_layout
      it_fieldcat             = gt_fieldcatalog
      it_excluding            = gt_exclude "toolbarda görünmesini istemediği butanları kaldırmamı sağlıyor ama bunu ypamak için gui status silmöek gerek çünkü gu status üzerinden zaten kalıdrabilirizm ıotamatik
      "bunu bkullanma için ex ıt tipinde yani ınternal table tipinde bş şey oluşturmam lqazım
*     IT_SPECIAL_GROUPS       =
      it_sort                 = gt_sort "sıralma
      it_filter               = gt_filter "REUSE FİLTRELEME
*     IS_SEL_HIDE             =
*     I_DEFAULT               = 'X'
      i_save                  = 'X' "save ile  yaptığımız alv değişiklillerini kayetme böylece her sefernde değişikliklerimizi tekrar tekrar yapmak zorunda değiliz
 "     is_variant              = gs_variant " "İLİGLİ SAVEDE OLNA VARİTANTI DİREKT VEREDEBİİRİZ TİP OLUŞTUR VE VARİANTI BURAYA VER BU VARİANTA OLUŞTURDUĞUMUZ VARİANTI VERİRİZ
      it_events               = gt_events "IT_EVENTS, ALV'ye "belirli olaylar olduğunda şu FORM'u çalıştır" listesini vermek için kullanılan parametredir EVENT TOBLOMUZUN VERİLMESİ
* Not: gt_event ve gs_event
*Tanım
*
*gt_event (TYPE slis_t_event): Olay eşleştirmelerinin tutulduğu internal table.
*gs_event (TYPE slis_alv_event): Tabloya tek bir satır eklemeden önce kullanılan work area (çalışma alanı).
*
*Satır yapısı
*
*name: Olayın adı (ör. TOP_OF_PAGE, END_OF_LIST, USER_COMMAND)
*form: Olay gerçekleştiğinde çalışacak FORM'un adı
 "    IT_EVENT_EXIT           =
*     IS_PRINT                =
*     IS_REPREP_ID            =
*     I_SCREEN_START_COLUMN   = 0
*     I_SCREEN_START_LINE     = 0
*     I_SCREEN_END_COLUMN     = 0
*     I_SCREEN_END_LINE       = 0
*     I_HTML_HEIGHT_TOP       = 0
*     I_HTML_HEIGHT_END       = 0
*     IT_ALV_GRAPHICS         =
*     IT_HYPERLINK            =
*     IT_ADD_FIELDCAT         =
*     IT_EXCEPT_QINFO         =
*     IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*     E_EXIT_CAUSED_BY_CALLER =
*     ES_EXIT_CAUSED_BY_USER  =
    TABLES
      t_outtab                = gt_list
* EXCEPTIONS
*     PROGRAM_ERROR           = 1
*     OTHERS                  = 2
    .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

ENDFORM.

FORM top_of_page.
  DATA: lt_header TYPE slis_t_listheader,
        ls_headr  TYPE slis_listheader.
  "ls_headr-info ls_headr-key ve ls_headr-typ üç surunu ve info ilgili bilgyi metin tutsa
  "ls_headr-typ = "type bir karakter H S veya A olur h header s selection a action h bizden key istemez sace infoyu dolduruuz bu metni büyük punta ile yazar s ise key ve info ister key bols infoyu düz gösteriri
  " a ise key yok info italic gösaterim
  DATA lv_date TYPE char10.
  DATA: lv_lines  TYPE i,
        lv_line_c TYPE char4.

  CLEAR ls_headr.
  ls_headr-typ = 'H'.
  ls_headr-info = 'UÇUŞLAR'.
  APPEND ls_headr TO lt_header.

  CLEAR ls_headr.
  ls_headr-typ = 'S'.
*ls_headr-info = '16,03,2020'.
  ls_headr-key = 'tarih'.

*sy-datum = 20261225.
  CONCATENATE sy-datum+6(2)
  '.'
  sy-datum+4(2)
  '.'
  sy-datum+0(4)
  INTO lv_date.
  ls_headr-info = lv_date.
  APPEND ls_headr TO lt_header.

*CLEAR ls_headr.
*ls_headr-typ = 'A'.
*DESCRIBE TABLE gt_list lines lv_lines.
*lv_line_c = lv_lines.
*
**ls_headr-info = 'raporda 50 adet kalen var'.
*CONCATENATE 'Raporda'
*             lv_line_c
*             'adet uçuş vardır'
*             INTO ls_headr-info
*             SEPARATED BY space.
*APPEND ls_headr to lt_header.
*
*"bunu locali alv gösterimine top og page kullanılması için func var
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = lt_header
*     I_LOGO             =
*     I_END_OF_LIST_GRID =
*     I_ALV_FORM         =
    .

ENDFORM.
FORM end_of_page.
  DATA: lt_header TYPE slis_t_listheader,
        ls_headr  TYPE slis_listheader.
  "ls_headr-info ls_headr-key ve ls_headr-typ üç surunu ve info ilgili bilgyi metin tutsa
  "ls_headr-typ = "type bir karakter H S veya A olur h header s selection a action h bizden key istemez sace infoyu dolduruuz bu metni büyük punta ile yazar s ise key ve info ister key bols infoyu düz gösteriri
  " a ise key yok info italic gösaterim
  DATA lv_date TYPE char10.
  DATA: lv_lines  TYPE i,
        lv_line_c TYPE char4.
*
*CLEAR ls_headr.
*ls_headr-typ = 'H'.
*ls_headr-info = 'UÇUŞLAR'.
*APPEND ls_headr to lt_header.
*
*CLEAR ls_headr.
*ls_headr-typ = 'S'.
**ls_headr-info = '16,03,2020'.
*ls_headr-key = 'tarih'.
*
**sy-datum = 20261225.
*CONCATENATE sy-datum+6(2)
*'.'
*sy-datum+4(2)
*'.'
*sy-datum+0(4)
*into lv_date.
*ls_headr-info = lv_date.
*APPEND ls_headr to lt_header.

  CLEAR ls_headr.
  ls_headr-typ = 'A'.
  DESCRIBE TABLE gt_list LINES lv_lines.
  lv_line_c = lv_lines.

*ls_headr-info = 'raporda 50 adet kalen var'.
  CONCATENATE 'Raporda'
               lv_line_c
               'adet uçuş vardır'
               INTO ls_headr-info
               SEPARATED BY space.
  APPEND ls_headr TO lt_header.

  "bunu locali alv gösterimine top og page kullanılması için func var
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = lt_header
*     I_LOGO             =
*     I_END_OF_LIST_GRID =
*     I_ALV_FORM         =
    .
ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_PF_STATUS
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM set_pf_status USING p_extab TYPE slis_t_extab  .
  SET PF-STATUS  'STANDARD'. "gui status ekledik
  "HAZIR GUİ STATUSU KOAYALAM DİYE Bİ ŞEY VAR SAPTA SAPLSALV ADLI PROFRAMDA GUİ STATUSTEN STANDART OLANI İLİGİLİ PROGRAMA VE STATUSE  KOPYALIYORUZ VEYA SE41 DEN PROGRAMI YAZIP STATUS
  "İSMİNİ YAZIP KOPYALAYABİLİRZ
ENDFORM.
*&---------------------------------------------------------------------*
*& Form USER_COMM
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM user_comm USING p_ucomm  TYPE sy-ucomm
      ps_selfield TYPE slis_selfield . "doublu click vs için koloık ve roe döner bi satıra çift veya tek tıklanınca ilgili func kodu tetikleni ve bu parametre ile ilgili tıklanan yerin bilgilerini tutarız
  "bir tabloda işte  konumu hangi kolnunda tuttğu değer vs vs
  DATA: lv_msg TYPE char200,
        lv_ind TYPE numc2. "ALV DE SATIRI SEÇERKEN  İNDEX  HHANİ YAKLAAMAMIZ LAZIM YA ONU kaç satır seçildiğini hesaplamak için

  CASE p_ucomm.
    WHEN '&MSG'.            "SE41'de butona verdiğin fcode ile birebir aynı olmalı
      LOOP AT   gt_list INTO gs_list WHERE selkz EQ 'X'. "selkz kolonun seçili olduğu surunları looop et
        lv_ind = lv_ind + 1.
      ENDLOOP.
      CONCATENATE lv_ind
  'şu kadar sayıda satır seçildi'
  INTO lv_msg SEPARATED BY space.
      MESSAGE lv_msg TYPE 'I'.
      " MESSAGE 'Butona tıklandı' TYPE 'I'.   "Önce form çağrılıyor mu bunu test et
    WHEN '&IC1'. "double click fun kodu
      CASE ps_selfield-fieldname . " çift tıklanan yerin değerine
        WHEN 'CONNID'  .
          CONCATENATE ps_selfield-value
          'numaralı bağlantı  tıklanmışitıer'
          INTO lv_msg SEPARATED BY space.
          MESSAGE lv_msg TYPE 'I'.

        WHEN 'CITYTO'.
          CONCATENATE ps_selfield-value
         'varış noktanız '
         INTO lv_msg SEPARATED BY space.
          MESSAGE lv_msg TYPE 'I'.

      ENDCASE.
      "    MESSAGE 'çift tıklanıd'  TYPE 'I'.

  ENDCASE.
ENDFORM.
