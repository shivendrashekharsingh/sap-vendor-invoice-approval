CLASS lcl_vinv IMPLEMENTATION.
  METHOD setInitial.
    MODIFY ENTITIES OF ZI_VendorInvoice IN LOCAL MODE
      ENTITY VInv UPDATE FIELDS ( Status )
      WITH VALUE #( FOR key IN keys ( %tky = key-%tky Status = 'N' ) ).
  ENDMETHOD.
  METHOD validateData.
    READ ENTITIES OF ZI_VendorInvoice IN LOCAL MODE
      ENTITY VInv ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      IF row-PurchaseOrder IS INITIAL OR row-InvoiceCents <= 0 OR row-PoCents <= 0.
        APPEND VALUE #( %tky = row-%tky ) TO failed-VInv.
        APPEND VALUE #( %tky = row-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = 'Enter a purchase order and positive amounts' ) ) TO reported-VInv.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  METHOD approve.
    READ ENTITIES OF ZI_VendorInvoice IN LOCAL MODE
      ENTITY VInv ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      DATA lv_status TYPE c LENGTH 1.
      IF row-InvoiceCents > 0 AND row-InvoiceCents = row-PoCents.
        lv_status = 'A'.
      ELSE.
        lv_status = 'M'.
      ENDIF.
      MODIFY ENTITIES OF ZI_VendorInvoice IN LOCAL MODE
        ENTITY VInv UPDATE FIELDS ( Status )
        WITH VALUE #( ( %tky = row-%tky Status = lv_status ) ).
    ENDLOOP.
    READ ENTITIES OF ZI_VendorInvoice IN LOCAL MODE
      ENTITY VInv ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(updated).
    result = VALUE #( FOR item IN updated ( %tky = item-%tky %param = item ) ).
  ENDMETHOD.
ENDCLASS.
