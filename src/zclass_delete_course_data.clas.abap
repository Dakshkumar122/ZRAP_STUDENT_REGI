CLASS zclass_delete_course_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.



CLASS ZCLASS_DELETE_COURSE_DATA IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " Delete all records from table
    DELETE FROM zcourse_t_m.

    IF sy-subrc = 0.
      out->write( 'All course records deleted successfully.' ).
    ELSE.
      out->write( 'No records found to delete.' ).
    ENDIF.

    COMMIT WORK AND WAIT.

  ENDMETHOD.
ENDCLASS.
