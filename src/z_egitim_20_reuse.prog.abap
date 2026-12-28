*&---------------------------------------------------------------------*
*& Report Z_EGITIM_20_REUSE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT Z_EGITIM_20_REUSE.

START-OF-SELECTION.
"ALVLERDE İNTERNAL TABLE OLMASI ŞARTTIR

TYPES: BEGIN OF qty_list,
         ebeln TYPE ebeln,
         ebelp TYPE ebelp,
         bstyp TYPE ebstyp,
         bsart TYPE esart,
         matnr TYPE matnr,
         menge TYPE bstmg,
       END OF qty_list.

DATA: gt_list TYPE TABLE OF qty_list,
      gs_list TYPE qty_list.

DATA: gt_fieldcatalog TYPE slis_t_fieldcat_alv, "internal tablr
      gs_fieldcatalog TYPE slis_fieldcat_alv. "srtucvture
"internal table doldurabilmek iç.çin her zaman bitr srtucture gerekit tek tek bu structure ile appen ile dolduturuyoruz
  data: gs_layout type slis_layout_alv.
START-OF-SELECTION.

  SELECT h~ebeln i~ebelp h~bstyp h~bsart i~matnr i~menge
    INTO TABLE gt_list
    FROM ekko AS h
    INNER JOIN ekpo AS i ON i~ebeln = h~ebeln
    into table gt_list.
"f,eld catalog  ile ekrana basmyı yapıyoruz alvlerde
    "filed name ekrana basama bilmem için tekk tek kolanrımı eklemem lazım kolon şsaşmlkerini şilgil itablomun


  CLEAR gs_fieldcatalog.
  gs_fieldcatalog-fieldname = 'EBELN'.
  gs_fieldcatalog-seltext_m = 'PO No'.
  gs_fieldcatalog-col_pos   = 1.
  APPEND gs_fieldcatalog TO gt_fieldcatalog.

  CLEAR gs_fieldcatalog.
  gs_fieldcatalog-fieldname = 'EBELP'.
  gs_fieldcatalog-seltext_m = 'Kalem'.
  gs_fieldcatalog-col_pos   = 2.
  APPEND gs_fieldcatalog TO gt_fieldcatalog.

  CLEAR gs_fieldcatalog.
  gs_fieldcatalog-fieldname = 'BSTYP'.
  gs_fieldcatalog-seltext_m = 'Bstyp'.
  gs_fieldcatalog-col_pos   = 3.
  APPEND gs_fieldcatalog TO gt_fieldcatalog.

  CLEAR gs_fieldcatalog.
  gs_fieldcatalog-fieldname = 'BSART'.
  gs_fieldcatalog-seltext_m = 'Bsart'.
  gs_fieldcatalog-col_pos   = 4.
  gs_fieldcatalog-key = abap_true.
  APPEND gs_fieldcatalog TO gt_fieldcatalog.

  CLEAR gs_fieldcatalog.
  gs_fieldcatalog-fieldname = 'MATNR'.
  gs_fieldcatalog-seltext_m = 'Malzeme'.
  gs_fieldcatalog-col_pos   = 5.
  gs_fieldcatalog-outputlen = 40.
  gs_fieldcatalog-edit = abap_true.

  APPEND gs_fieldcatalog TO gt_fieldcatalog.

  CLEAR gs_fieldcatalog.
  gs_fieldcatalog-fieldname = 'MENGE'.
  gs_fieldcatalog-seltext_m = 'Miktar'.
  gs_fieldcatalog-col_pos   = 6.
  gs_fieldcatalog-do_sum = abap_true.
  APPEND gs_fieldcatalog TO gt_fieldcatalog.

"catalog ile kolon bazllı değişimler layout ile ise alv üzerinde değişklikler


  gs_layout-window_titlebar = 'aaaa'.
  gs_layout-zebra = abap_true.
CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
* EXPORTING
*   I_INTERFACE_CHECK                 = ' '
*   I_BYPASSING_BUFFER                = ' '
*   I_BUFFER_ACTIVE                   = ' '
*   I_CALLBACK_PROGRAM                = ' '
*   I_CALLBACK_PF_STATUS_SET          = ' '
*   I_CALLBACK_USER_COMMAND           = ' '
*   I_CALLBACK_TOP_OF_PAGE            = ' '
*   I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*   I_CALLBACK_HTML_END_OF_LIST       = ' '
*   I_STRUCTURE_NAME                  =
*   I_BACKGROUND_ID                   = ' '
*   I_GRID_TITLE                      =
*   I_GRID_SETTINGS                   =
   IS_LAYOUT                         =  gs_layout
  IT_FIELDCAT                       =   gt_fieldcatalog
*   IT_EXCLUDING                      =
*   IT_SPECIAL_GROUPS                 =
*   IT_SORT                           =
*   IT_FILTER                         =
*   IS_SEL_HIDE                       =
*   I_DEFAULT                         = 'X'
*   I_SAVE                            = ' '
*   IS_VARIANT                        =
*   IT_EVENTS                         =
*   IT_EVENT_EXIT                     =
*   IS_PRINT                          =
*   IS_REPREP_ID                      =
*   I_SCREEN_START_COLUMN             = 0
*   I_SCREEN_START_LINE               = 0
*   I_SCREEN_END_COLUMN               = 0
*   I_SCREEN_END_LINE                 = 0
*   I_HTML_HEIGHT_TOP                 = 0
*   I_HTML_HEIGHT_END                 = 0
*   IT_ALV_GRAPHICS                   =
*   IT_HYPERLINK                      =
*   IT_ADD_FIELDCAT                   =
*   IT_EXCEPT_QINFO                   =
*   IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*   E_EXIT_CAUSED_BY_CALLER           =
*   ES_EXIT_CAUSED_BY_USER            =
  TABLES
    t_outtab                          = gt_list
* EXCEPTIONS
*   PROGRAM_ERROR                     = 1
*   OTHERS                            = 2
          .
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.
