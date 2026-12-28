*&---------------------------------------------------------------------*
*& Report Z_EGITIM_12_SCREEN
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_12_screen.



START-OF-SELECTION.

  CALL SCREEN 0100.
*&---------------------------------------------------------------------*
*& Module STATUS_0100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'STATUS_0100'.
  SET TITLEBAR 'TITLE_0100'.
  "screen ekranı gelmeden önce çalışacak yer
  "gui starus mini bar ve toolbar kısımlarlaını aktid edip kullnmamızı sağlar
  "gui title : başlık tşttle bar
  "bu ikisni oluşturmanın yolu ise prog> ters ok>create>guistatus or gui title
ENDMODULE.


*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  "burası ekran gelince butona basılınva olan şeyler bölümü

  IF sy-ucomm EQ  '&BACK'.
    LEAVE TO SCREEN 0.
  ENDIF.


ENDMODULE.
