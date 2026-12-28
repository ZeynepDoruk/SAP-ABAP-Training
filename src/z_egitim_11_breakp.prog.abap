*&---------------------------------------------------------------------*
*& Report Z_EGITIM_11_BREAKP
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_11_breakp.

data : gv_num1 type i,
      gv_tot type i.
START-OF-SELECTION.
gv_num1 = 0.
do 1000 TIMES .
  gv_num1 = gv_num1 + 1.
  gv_tot = gv_tot + gv_num1.
  ENDDO.
  WRITE: / gv_tot.


*DATA: gv_num1 TYPE i,
*      gv_num2 TYPE i,
*      gv_res  TYPE i.
*
*
*START-OF-SELECTION.
*  PERFORM form1.
*  PERFORM fomr2.
*  PERFORM form3.
*  WRITE : gv_res.
*
**&---------------------------------------------------------------------*
**& Form FORM1
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**& -->  p1        text
**& <--  p2        text
**&---------------------------------------------------------------------*
*FORM form1 .
*  gv_num1 = 100.
*  gv_num2 = 5.
*
*ENDFORM.
**&---------------------------------------------------------------------*
**& Form FOMR2
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**& -->  p1        text
**& <--  p2        text
**&---------------------------------------------------------------------*
*FORM fomr2 .
*
*  CALL FUNCTION 'ZBK_EGITIM5_FONK'
*    EXPORTING
*      iv_num1 = gv_num1
*      iv_num2 = gv_num2
*    IMPORTING
*      ev_num  = gv_res.
**    CHANGING
**      cv_mes          =
**    exceptions
**      divided_by_zero = 1
**      OTHERS          = 2.
**  IF sy-subrc EQ 0.
**    WRITE : / 'sonuc: ', gv_res, gv_mes.
**  ELSEIF sy-subrc EQ 1 .
**    WRITE: / '0 bölemezsiniz'.
**  ENDIF.
**ENDFORM.
**&---------------------------------------------------------------------*
**& Form FORM3
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**& -->  p1        text
**& <--  p2        text
**&---------------------------------------------------------------------*
*ENDFORM.
*FORM form3.
*
*  MESSAGE 'Bu bir SUCCESS mesajidir.' TYPE 'I'.
*  MESSAGE 'Bu bir SUCCESS mesajidir.' TYPE 'I'.
*  MESSAGE 'Bu bir SUCCESS mesajidir.' TYPE 'I'.
*
*ENDFORM.
