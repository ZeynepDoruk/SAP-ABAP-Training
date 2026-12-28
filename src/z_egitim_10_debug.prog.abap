*&---------------------------------------------------------------------*
*& Report Z_EGITIM_10_DEBUG
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_egitim_10_debug.

"---- DEBUG----
"debun yapılma yöntemi
  "1: transacton yerine /h yazıp F8 basmak debug modunu aktifleştirme
  "2:

*DATA: gv_num1 TYPE   int4,
*      gv_num2 TYPE int4.
*
*START-OF-SELECTION.
*gv_num1 = 10.
*gv_num1 = gv_num1 + 1.
*gv_num1 = gv_num1 + 1.
*gv_num1 = gv_num1 + 1.
*
*gv_num2 = 5.
*gv_num2 = gv_num2 + gv_num1.
*
*WRITE: / gv_num1, gv_num2.


DATA : gv_index type i,
      gv_mod2 type i,
      gv_mod3 type i.
START-OF-SELECTION.


   perform aa.
     WRITE : 'mod2 sayısı' , gv_mod2 ,/ 'mod 3 sayısı: ',gv_mod3.
     WRITE : 'mod2 sayısı' , gv_mod2 ,/ 'mod 3 sayısı: ',gv_mod3.
*&---------------------------------------------------------------------*
*& Form AA
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM aa .
  gv_index = 0.
 do 10 TIMES.
   IF gv_index MOD 2 eq 0 .
     gv_mod2 = gv_mod2 + 1.
   ENDIF.
      IF gv_index MOD 3 eq 0 .
     gv_mod3 = gv_mod3 + 1.
   ENDIF.
   gv_index = gv_index + 1.
   ENDDO.



ENDFORM.
