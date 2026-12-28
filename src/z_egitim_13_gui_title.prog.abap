*&---------------------------------------------------------------------*
*& Report Z_EGITIM_13_GUI_TITLE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_13_gui_title.

START-OF-SELECTION.
  CALL SCREEN 0100.


*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
 SET PF-STATUS '0100'.
* SET TITLEBAR 'xxx'.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  DATA : lv_text TYPE char20.
  CONCATENATE sy-ucomm
  'butonuna basılmıştır'INTO lv_text SEPARATED BY space .
  " CONCATENATE cümleleri birleştirmek için kullanılır
  "bunun yanında birleştirilen ifade değişkene atanır birleştirirken boşluk için seperated kullanılır.
 MESSAGE lv_text TYPE 'I'.
  CASE sy-ucomm.
    WHEN '&BCK' .
      "MESSAGE lv_text TYPE 'I'.
      LEAVE TO SCREEN 0.
    WHEN '&EXT'.
     " MESSAGE lv_text TYPE 'I'.
    WHEN OTHERS.
  ENDCASE.

ENDMODULE.
