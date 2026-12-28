*&---------------------------------------------------------------------*
*& Report Z_EGITIM_17_DINAMIK_SEL
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_17_dinamik_sel.

*PARAMETERS: p_num  TYPE i.
*
*INITIALIZATION.
*  BREAK-POINT.
*
*AT SELECTION-SCREEN.
* "burası sürekli kendini refreshleyen bir screen ekrande değişim olunca tetiklenir
*
*  BREAK-POINT.
*
*START-OF-SELECTION.
*  BREAK-POINT.
*data : gv_num type i.
*PARAMETERS: p_num  TYPE i MODIF ID gr1.
*select-OPTIONS: s_num for gv_num MODIF ID gr1.
*INITIALIZATION.
*LOOP AT SCREEN.
*    "BREAK-POINT.
*  IF  screen-group1 eq 'GR1'.
*   screen-input = 0.
*   screen-display_3d = 1.
*   MODIFY SCREEN.
*
*  ENDIF.
*  ENDLOOP.

*  data : gv_num type i.
*PARAMETERS: p_num1  TYPE i MODIF ID gr1.
*PARAMETERS: p_num2 TYPE i MODIF ID gr1.
*PARAMETERS: p_num3  TYPE i MODIF ID gr2.
*PARAMETERS: p_num4  TYPE i MODIF ID gr2.
*PARAMETERS: p_num5  TYPE i MODIF ID gr3.
*PARAMETERS: p_num6  TYPE i MODIF ID gr3.
*
*INITIALIZATION.
*LOOP AT SCREEN.
*    "BREAK-POINT.
*  IF  screen-group1 eq 'GR1'.
*   screen-input = 0.
*   screen-display_3d = 1.
*   ENDIF.
*   MODIFY SCREEN.
*   IF  screen-group1 eq 'GR2'.
*   screen-display_3d = 1.
*   MODIFY SCREEN.
*  ENDIF.
*  IF  screen-group1 eq 'GR3'.
*   screen-input = 0.
*
*   MODIFY SCREEN.ENDIF.
*
*  ENDLOOP.

PARAMETERS: p_rad1 RADIOBUTTON GROUP rgr1,
            p_rad2 RADIOBUTTON GROUP rgr1.
