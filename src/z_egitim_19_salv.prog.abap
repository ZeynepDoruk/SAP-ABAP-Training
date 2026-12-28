*&---------------------------------------------------------------------*
*& Report Z_EGITIM_19_SALV
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_19_salv.

*ALV: application list builder yani internel table basmak olarak düşünebiliriz.
*tabloyu görselleştirime ekrenan basma
*alv üstübde görüntü değişiklikleri yapabilirim  ek başşlık vs gbibi şeyleri ekliyoruz
* tablo işlemleri toplam alma veri girişi vs
*görüntüleme çeşitleri ise basit düz alv hiyerarşik iste iki tablo birleştirilip gösterilesi alt lata ağaç alv tree alv gibi dosya yapısı
*en öenmli parametreleri : internal table itab,screeen 8basılan ekran0 , field catalog alv yı basarken yapılan yapısal değişiklilkler.
*
*fonks ve metotlar temelde 3 tane alv çeşidi var salv reuse alv ooalv
*   salv: field cat ve screen oluturma zorunluluğu yok otomatik oluşturuyor
*   reuse alv : field oluşturu screen gerek yok
*   oo alv hem field screen oluşturman lazım

*şimdi ilgili metotda ctrl + space yapıp ilgili metodu seçip ctrl space enter yapınca metodun kenisi geliyor otomatik

*SALV basit
*DATA : gt_sbook TYPE TABLE OF sbook, "table tanımlı içi boş doldracağız
*       go_salv  TYPE REF TO cl_salv_table.
*
*START-OF-SELECTION.
*  SELECT * up to 20 rows FROM sbook INTO table gt_sbook.
**İKİ AŞAMA İTABI SALV YE BAĞLA SONRA SALVYİ EKRANA BAĞLA VE BASNA
*  cl_salv_table=>factory(
*    IMPORTING
*      r_salv_table   =        go_salv                   " Basis Class Simple ALV Tables
*    CHANGING
*      t_table        =   gt_sbook
*  ).
*
**şimdi tablomutuz internal table aldık(gt_sbook) salv yi oluşturdun (go_salv) ve tabloyu salv ye aktardık (cl_salv_table=>factory())
**şimdi bizim verilen hepsi go_salv de bunu ekrana basacağız bundan sonra bunula ilgileneceğiz
*
*
*
*
*go_salv->display( ). "salv ekrana gösterme


*GELİMİŞ SALV
*DATA : gt_sbook TYPE TABLE OF sbook, "table tanımlı içi boş doldracağız
*       go_salv  TYPE REF TO cl_salv_table. " salv objemiz
*
*START-OF-SELECTION.
*  SELECT * UP TO 20 ROWS FROM sbook INTO TABLE gt_sbook.
**İKİ AŞAMA İTABI SALV YE BAĞLA SONRA SALVYİ EKRANA BAĞLA VE BASNA
*  cl_salv_table=>factory(
*    IMPORTING
*      r_salv_table   =        go_salv   "salv öbjesi                  " Basis Class Simple ALV Tables
*    CHANGING
*      t_table        =   gt_sbook   "internal table
*  ).
*


*şimdi tablomutuz internal table aldık(gt_sbook) salv yi oluşturdun (go_salv) ve tabloyu salv ye aktardık (cl_salv_table=>factory())
*şimdi bizim verilen hepsi go_salv de bunu ekrana basacağız bundan sonra bunula ilgileneceğiz

  " get  ve set getler obje datası set ise özeliikleri değiştirmek için is ler ise true false var mı yok mu özelik vs vs

  DATA: lo_display TYPE  REF TO cl_salv_display_settings. " salv de görünümü değiştirmek için bir değişken oluşturdum



  lo_display = go_salv->get_display_settings( ). "  salvti değişkene verdim yani salv objem ile görünümün bağlanmış oldu aynı tip oldular
  lo_display->set_list_header( value = 'salv eğitim'). "başlık
  lo_display->set_striped_pattern( value = 'X' ). "zebra görünümü

  DATA: lo_cols TYPE REF TO cl_salv_columns. "salv de genel  kolon özelliklerini değiştirmek uğraşnak için

  lo_cols = go_salv->get_columns( ).  "salv deki kolonlRI ALDIK
  lo_cols->set_optimize( value = 'X')." kolon genişliğini optimize etme

  DATA:  lo_col  TYPE REF TO  cl_salv_column. " salv de spesifik bşr kolunu  değiştirmek için tanımlana değişken
  lo_col = lo_cols->get_column( columnname = 'INVOICE' ). "ALINAN KOLONLARIN SPRESİFİK Bİ TANESİNİ ALDIK
  lo_col->set_long_text( 'YENİ FATURA DÜZENLEYİCİ' ).
  lo_col->set_medium_text( 'FATURA DÜZEN.' ).
  lo_col->set_short_text( 'FAT. DZYN.' ).



  lo_col = lo_cols->get_column( columnname = 'MANDT' ). "ALINAN KOLONLARIN SPRESİFİK Bİ TANESİNİ ALDIK
  lo_col->set_visible(
      value = if_salv_c_bool_sap=>false "KOLUNU GÖRÜNÜRLÜĞÜNÜ KAPATTIK
  ).
  DATA: lo_func TYPE REF TO cl_salv_functions. "TOOLBAR
  lo_func = go_salv->get_functions( ).
  lo_func->set_all( abap_true ).





  DATA: lo_header  TYPE REF TO cl_salv_form_layout_grid,
        lo_h_label TYPE REF TO cl_salv_form_labEL,
        lo_h_flow  TYPE REF TO cl_salv_form_layout_flow.
  CREATE OBJECT lo_header.
  lo_h_label = lo_header->create_label(
                 row         = 1
                 column      =  1

               ).
  go_salv->display( ).
