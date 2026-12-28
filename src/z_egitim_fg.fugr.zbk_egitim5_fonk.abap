FUNCTION zbk_egitim5_fonk.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_NUM1) TYPE  INT4 DEFAULT 10
*"     REFERENCE(IV_NUM2) TYPE  INT4 DEFAULT 2
*"  EXPORTING
*"     REFERENCE(EV_NUM) TYPE  INT4
*"  CHANGING
*"     REFERENCE(CV_MES) TYPE  CHAR20 OPTIONAL
*"  EXCEPTIONS
*"      DIVIDED_BY_ZERO
*"----------------------------------------------------------------------

  IF  iv_num2 IS INITIAL.

    RAISE divided_by_zero.


  ENDIF.

  ev_num = ıv_num1 / ıv_num2 .

  cv_mes = 'değiştirilmiş mesaj'.




ENDFUNCTION.
