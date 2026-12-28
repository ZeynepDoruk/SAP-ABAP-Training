*&---------------------------------------------------------------------*
*& Include          Z_EGITIM21_TOP
*&---------------------------------------------------------------------*
*DATA BEGIN OF gt_list OCCURS 0,
*         ebeln LIKE EKKO-ebeln,
*         ebelp LIKE EKPO-ebelp,
*         bstyp LIKE EKKO-ebstyp,
*         bsart LIKE EKKO-esart,
*         matnr LIKE EKPO-matnr,
*         menge LIKE EKPO-bstmg,
*         meins LIKE EKPO-meins,
*       END OF gt_list.
*
*
*
*
*
*
*
*TYPES: BEGIN OF qty_list,
*         ebeln TYPE ebeln,
*         ebelp TYPE ebelp,
*         bstyp TYPE ebstyp,
*         bsart TYPE esart,
*         matnr TYPE matnr,
*         menge TYPE bstmg,
*         meins TYPE meins,
*       END OF qty_list.
*
*DATA: "gt_list TYPE TABLE OF qty_list,
*      gs_list TYPE qty_list.
*
*DATA: gt_fieldcatalog TYPE slis_t_fieldcat_alv, "internal tablr
*      gs_fieldcatalog TYPE slis_fieldcat_alv. "srtucvture
*"internal table doldurabilmek iç.çin her zaman bitr srtucture gerekit tek tek bu structure ile appen ile dolduturuyoruz
*DATA: gs_layout TYPE slis_layout_alv.
*data : gt_events TYPE  SLIS_T_EVENT,  "ALV DE EVENLER İÇİN KULLANCVAĞIMIZ TABLOLO
*      gs_event TYPE   SLIS_alv_EVENT "BUDA İLGİLİ EVENTS İÇİN KULLANCAĞIMIZ NİR SATIR VERİYİ TUTAR REFERE EDER
*&---------------------------------------------------------------------*
*& Include          Z_EGITIM21_TOP
*&---------------------------------------------------------------------*
TYPES: BEGIN OF ty_list,
         selkz      TYPE char1, " bu alanı alv satırı seçme işleminde kullanyrıruz buna göre seçili alan vs diyerceğiz selection alanı gibi düşün
         carrid     LIKE sflight-carrid,    " Havayolu kodu
         connid     LIKE sflight-connid,    " Bağlantı numarası
         fldate     LIKE sflight-fldate,    " Uçuş tarihi
         cityfrom   LIKE spfli-cityfrom,    " Kalkış şehri
         cityto     LIKE spfli-cityto,      " Varış şehri
         price      LIKE sflight-price,     " Bilet fiyatı
         currency   LIKE sflight-currency,  " Fiyatın para birimi
         line_color TYPE char4, " alv de renklendirmke için EKLEDİĞİMİZ KOLON İNTERNAL TABLE  yaptığımız bi işlem linler için
         cell_color TYPE slis_t_specialcol_alv, " alv de renklendirmke için EKLEDİĞİMİZ KOLON İNTERNAL TABLE  yaptığımız bi işlem celler için daha kapsamlı her satırdaki her sutunu farklı farklı renkler
         "vwerebilidğmim için tablo yapııs plan bi tiplemesi var
       END OF ty_list.
DATA: gs_cell_color TYPE slis_specialcol_alv. " cell renklendirmesi için kullnacağımız yapı tablo tiplmesinfr olduğu için ve hert int taolalar yapıya ihtiyasç duya kullanılabilmesi içim

DATA: gt_list TYPE STANDARD TABLE OF ty_list,
      gs_list TYPE ty_list.

DATA: gt_fieldcatalog TYPE slis_t_fieldcat_alv,
      gs_fieldcatalog TYPE slis_fieldcat_alv.

DATA: gs_layout TYPE slis_layout_alv.

DATA: gt_events TYPE slis_t_event,
      gs_event  TYPE slis_alv_event. "eventler için

DATA  :gt_exclude TYPE slis_t_extab,
       gs_exclude TYPE slis_extab.  "toobardab buton kaptma

DATA: gt_sort TYPE slis_t_sortinfo_alv,
      gs_sort TYPE slis_sortinfo_alv.  "sırallama seçili kolon içnde

DATA: gt_filter TYPE slis_t_filter_alv,
      gs_filter TYPE slis_filter_alv.

DATA: gs_variant TYPE disvariant,
      gs_variant_get type  disvariant.

PARAMETERS p_vari TYPE disvariant-variant. "KULLANICITA VARİANT SEÇTİRME
