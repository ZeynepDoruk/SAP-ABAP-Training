FUNCTION zbk_egitim5_fonk_2.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  EXPORTING
*"     REFERENCE(IV_MES) TYPE  CHAR20
*"     REFERENCE(IV_RES_NUM) TYPE  INT4
*"----------------------------------------------------------------------
  "Local Interface:
*  exporting
*     reference(iv_mes) type  char20
*     reference(iv_res_num) type  int4
*"----------------------------------------------------------------------

call function 'QF05_RANDOM_INTEGER'
 exporting
   ran_int_max         = 150
   ran_int_min         = 0
 importing
   ran_int             = iv_res_num
 exceptions
   invalid_input       = 1
   others              = 2
          .
    IF   ıv_res_num < 25 AND ıv_res_num >= 0 .
      ıv_mes = ' 0 ile 25 arasında '.
    ELSEIF  ıv_res_num >= 25 AND ıv_res_num < 50 .
      ıv_mes = ' 25 ile 50 arasında '.
    ELSEIF  ıv_res_num >= 50 AND ıv_res_num < 75 .
      ıv_mes = ' 75 ile 50 arasında '.
    ELSEIF  ıv_res_num >= 75 AND ıv_res_num < 100 .
      ıv_mes = ' 100 ile 75 arasında '.
      else.
        ıv_mes = ' 100 den büyüktür.'.

    ENDIF.



  ENDFUNCTION.
