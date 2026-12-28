*&---------------------------------------------------------------------*
*& Report Z_EGITIM_21_ALV_FIELDCAT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT Z_EGITIM_21_ALV_FIELDCAT.
 INCLUDE  Z_EGITIM21_TOP.
 INCLUDE  Z_EGITIM21_FORMS.

INITIALIZATION. "FORM GELMEDEN VARİANLARI DOLDURMALITIZ.
gs_variant_get-report = sy-repid.
 CALL FUNCTION 'REUSE_ALV_VARIANT_DEFAULT_GET'

   CHANGING
     cs_variant          = gs_variant_get
  EXCEPTIONS
    WRONG_INPUT         = 1
    NOT_FOUND           = 2
    PROGRAM_ERROR       = 3
    OTHERS              = 4
           .
 IF sy-subrc = 0.
* Implement suitable error handling here
   p_vari = gs_variant_get-variant.
 ENDIF.

START-OF-SELECTION.

"ALVLERDE İNTERNAL TABLE OLMASI ŞARTTIR
 PERFORM GET_DATA.
 PERFORM SET_FC.
 PERFORM SET_LAYOUT.
 PERFORM DISPLAY_ALV.
