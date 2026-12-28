*&---------------------------------------------------------------------*
*& Include          Z_EGITIM_4_FORM
*&---------------------------------------------------------------------*

*FORM sayiya_bir_ekle.
*  gv_num1 = gv_num1 + 1.
*ENDFORM.
*
*"formlara paremetre eklemek
*
*FORM iki_sayi_carp USING p_num1
*      p_num2.
*  DATA lv_res TYPE i.
*  lv_res = p_num1 * p_num2 .
*  WRITE: / 'sonuç :', lv_res.
*ENDFORM.
*
*
**&---------------------------------------------------------------------*
**& Form IKI_SAYI_FARK
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**&      --> GV_NUM2
**&      --> GV_NUM3
**&---------------------------------------------------------------------*
*FORM iki_sayi_fark  USING    p_gv_num2
*                             p_gv_num3.
*  DATA lv_res TYPE i.
*  lv_res = p_gv_num2 - p_gv_num3.
*  WRITE: / 'sonuç :', lv_res.
*
*ENDFORM.
