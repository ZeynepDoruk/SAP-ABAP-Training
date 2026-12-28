class Z_EGITIM_CLASS definition
  public
  final
  create public .

public section.

  methods SUM_NUM
    importing
      value(IV_NUM1) type INT4 optional
      !INV_NUM2 type INT4
    exporting
      !EV_RES type INT4 .
protected section.
private section.
ENDCLASS.



CLASS Z_EGITIM_CLASS IMPLEMENTATION.


  method SUM_NUM.

    ev_res =  ıv_num1 + inv_num2 .
  endmethod.
ENDCLASS.
