CLASS lcl_vinv DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS setInitial FOR DETERMINE ON MODIFY
      IMPORTING keys FOR VInv~setInitial.
    METHODS validateData FOR VALIDATE ON SAVE
      IMPORTING keys FOR VInv~validateData.
    METHODS approve FOR MODIFY
      IMPORTING keys FOR ACTION VInv~approve RESULT result.
ENDCLASS.
