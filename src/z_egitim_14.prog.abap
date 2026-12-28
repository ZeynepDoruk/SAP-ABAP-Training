*&---------------------------------------------------------------------*
*& Report Z_EGITIM_14
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_14.
DATA :gv_ad    TYPE char20,
      gv_soyad TYPE char30.

DATA: gv_rad1 TYPE char1,
      gv_rad2 TYPE xfeld.

DATA: gv_chbx1 TYPE xfeld.


DATA : gv_yas TYPE i.

DATA :gv_id     TYPE vrm_id,
      gt_values TYPE  vrm_values,
      gs_value  TYPE vrm_value.

DATA : ok_code TYPE sy-ucomm.

DATA : gv_tarih TYPE datum.

DATA : gt_log TYPE TABLE OF zbk_egt_0001,
       gs_log TYPE  zbk_egt_0001.

CONTROLS tb_id TYPE tabstrip.

* SET TITLEBAR 'xxx'.
*  gv_id = 'GV_YAS'.
*  gs_value-key = '1'.
*  gs_value-text = '18 yaş'.
*  APPEND gs_value TO  gt_values.
*  gv_id = 'GV_YAS'.
*  gs_value-key = '2'.
*  gs_value-text = '19 yaş'.
*  APPEND gs_value TO  gt_values.



DATA gv_ind TYPE i .
gv_ind = 18.
DO 60 TIMES  .

  gs_value-key = gv_ind.
  gs_value-text = gv_ind.
  APPEND gs_value TO  gt_values.
  gv_ind = gv_ind + 1.

ENDDO.

START-OF-SELECTION .
  gv_chbx1 = abap_true.
  CALL SCREEN 0100.
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS '0100'.
  gv_id = 'GV_YAS'.


  CALL FUNCTION 'VRM_SET_VALUES'
    EXPORTING
      id     = gv_id
      values = gt_values.

ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.

* CASE sy-ucomm.
  CASE ok_code.
    WHEN '&BCK'.
*      "   IF gv_rad1 eq 'X'.
*      IF gv_rad1 EQ abap_true.
*        MESSAGE 'cinsiyet kadın 'TYPE 'I'.
*      ELSE.
*        MESSAGE 'cinsiyet erkek 'TYPE 'I'.
*      ENDIF.
*      IF gv_chbx1 EQ abap_true.
*        MESSAGE 'şartlar kabul edildi' TYPE 'I'.
*      ELSE.
*        MESSAGE 'şartlar kabul edilmedi' TYPE 'I'.
*      ENDIF.
*      DATA : lv_yas TYPE char10.
*      lv_yas = gv_yas.
*      MESSAGE lv_yas TYPE 'I'.
*
*      MESSAGE gv_tarih TYPE 'I'.
      LEAVE TO SCREEN 0.
    WHEN '&TAB1'.
      tb_id-activetab = '&TAB1'.
        WHEN '&TAB2'.
      tb_id-activetab = '&TAB2'.
      PERFORM clear.


    WHEN '&SAVE'.
      PERFORM save.
      MESSAGE 'bilgileriniz kaydedildi.' TYPE 'I' DISPLAY LIKE 'S'.
      PERFORM clear.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Form CLEAR
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM clear .
  CLEAR: gv_ad,
       gv_soyad,
       gv_yas,
       gv_chbx1,
       gv_tarih,
      gv_rad2.
  gv_rad1 = abap_true.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SAVE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM save .
  gs_log-ad = gv_ad.
  gs_log-soyad = gv_soyad.
  gs_log-cbox = gv_chbx1.
  gs_log-yas = gv_yas.
  gs_log-dg_tarih = gv_tarih.
  IF  gv_rad1 EQ abap_true.
    gs_log-cinsiyet = 'K'.
  ELSE.
    gs_log-cinsiyet = 'E'.
  ENDIF.
  INSERT zbk_egt_0001 FROM gs_log.
  COMMIT WORK AND WAIT.

ENDFORM.
