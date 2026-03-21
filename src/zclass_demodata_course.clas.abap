CLASS zclass_demodata_course DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    CLASS-METHODS:
      delete_all_course_data.
ENDCLASS.



CLASS ZCLASS_DEMODATA_COURSE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA ls_course TYPE  zcourse_t_m.

    ls_course-course_id = '1007'.
    ls_course-course_name = 'AI ML'.
    ls_course-credits = '2'.

    TRY.
        INSERT zcourse_t_m FROM @ls_course.
        out->write( |record inserted| ).
      CATCH cx_sy_open_sql_db INTO DATA(lx_sql).
        out->write( |insert failed: { lx_sql->get_text( ) }| ).
    ENDTRY.

  ENDMETHOD.


  METHOD delete_all_course_data.
    DELETE FROM zcourse_t_m.
    COMMIT WORK AND WAIT.
  ENDMETHOD.
ENDCLASS.
