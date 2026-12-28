*&---------------------------------------------------------------------*
*& Report Z_EGITIM_16_DINAMIK
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_16_dinamik.
*
*DATA: gv_name    TYPE char20,gv_surname TYPE char30,
*      gv_age     TYPE i.
*
*DATA : gv_flag TYPE xfeld. "pai den pbo ya geçmek için kullanılıyor.

data :gv_num type i,
      gv_text1 type char10,
      gv_text2 type char10,
      gv_text3 type char10,
      gv_text4 type char10,
      gv_text5 type char10.


START-OF-SELECTION.
  CALL SCREEN 0200.









*
**&---------------------------------------------------------------------*
**& Module STATUS_0100 OUTPUT
**&---------------------------------------------------------------------*
**&
**&---------------------------------------------------------------------*
*MODULE status_0100 OUTPUT.
*  SET PF-STATUS '0100'.
*
*
*  LOOP AT SCREEN.
**    BREAK-POINT.
**    IF  screen-name eq 'GV_NAME'.
**      screen-active = 0.
**      MODIFY SCREEN.
**
**    ENDIF.
**    IF  screen-name eq 'GV_SURNAME'.
**      screen-invisible = 1.
**      MODIFY SCREEN.
**
**    ENDIF.
**    IF  screen-name eq 'GV_AGE'.
**      screen-input = 0.
**      MODIFY SCREEN.
**
**    ENDIF.
**    IF  screen-group1 EQ 'X'.
**      screen-input = 0.
**      MODIFY SCREEN.
**    ENDIF.
**
**    IF  screen-group1 EQ 'A'.
**      screen-invisible = 1.
**      MODIFY SCREEN.
**    ENDIF.
**
**    IF  screen-group2 EQ 'X'.
**      screen-input = 1.
**      MODIFY SCREEN.
**    ENDIF.
*
*    IF  gv_flag EQ abap_true .
*      IF  screen-group1 EQ 'X'.
*        screen-input = 0.
*        MODIFY SCREEN.
*      ENDIF.
*    ENDIF.
*
*    IF  gv_flag EQ abap_false .
*      IF  screen-group1 EQ 'X'.
*        screen-input = 1.
*        MODIFY SCREEN.
*      ENDIF.
*    ENDIF.
*
*  ENDLOOP.
*
*
*
*
*ENDMODULE.
**&---------------------------------------------------------------------*
**&      Module  USER_COMMAND_0100  INPUT
**&---------------------------------------------------------------------*
**       text
**----------------------------------------------------------------------*
*MODULE user_command_0100 INPUT.
*
*  CASE sy-ucomm .
*    WHEN '&BCK'.
*      SET SCREEN 0.
*    WHEN '&ENABLE'.
*      gv_flag = abap_true. "X
*    WHEN '&DISABLE'.
*      gv_flag = abap_false. "''
*
*
*
*  ENDCASE.
*
*ENDMODULE.




*&---------------------------------------------------------------------*
*& Module STATUS_0200 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_0200 OUTPUT.
 SET PF-STATUS '0100'.


LOOP AT SCREEN.
   if screen-group4  eq 'X'.
     screen-input = 0.
     MODIFY SCREEN.
     endif.

     if screen-group3  eq 'X'.
     screen-input = 0.
     MODIFY SCREEN.
     endif.
     if screen-group2 eq 'X'.
     screen-input = 0.
     MODIFY SCREEN.
     endif.
     if screen-group1  eq 'X'.
     screen-input = 0.
     MODIFY SCREEN.
     endif.
  endloop.
 LOOP AT SCREEN.

   CASE gv_num.
   	WHEN 1.
       if screen-group1  eq 'X'.
     screen-input = 1.
     MODIFY SCREEN.
     endif.
   	WHEN 2.
       if screen-group2  eq 'X'.
     screen-input = 1.
     MODIFY SCREEN.
     endif.
   	WHEN 3.
       if screen-group3  eq 'X'.
     screen-input = 1.
     MODIFY SCREEN.
     endif.
    WHEN 4.
       if screen-group4  eq 'X'.
     screen-input = 1.
     MODIFY SCREEN.
     endif.
   ENDCASE.

   ENDLOOP.

ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.
  CASE sy-ucomm .
    WHEN '&BCK'.
      SET SCREEN 0.
      ENDCASE.
ENDMODULE.

*pai den sonra obo tekrarda ntetiklenir bu şekilde ekran güncelemesi ves gib şeyler yapılabilmektedr.
