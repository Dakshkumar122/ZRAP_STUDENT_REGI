CLASS lhc_ZI_STUDENT_CDS_M DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Student RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Student RESULT result.
    METHODS setcreatedat FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Student~setcreatedat.
    METHODS Validate_name FOR VALIDATE ON SAVE
      IMPORTING keys FOR Student~Validate_name.






ENDCLASS.

CLASS lhc_ZI_STUDENT_CDS_M IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.



  METHOD setCreatedAt.
    DATA current_timestamp TYPE timestampl.

    " Get current timestamp
    GET TIME STAMP FIELD current_timestamp.

    " Read all students being created from the buffer class
    READ ENTITIES OF zi_student_cds_m IN LOCAL MODE
      ENTITY Student
        FIELDS ( StudentId )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_students).

    " Set created_at timestamp for all new students
    MODIFY ENTITIES OF zi_student_cds_m IN LOCAL MODE
      ENTITY Student
        UPDATE FIELDS ( CreatedAt )
        WITH VALUE #( FOR Student IN lt_students
                      ( %tky    = Student-%tky
                        CreatedAt = current_timestamp ) ).
  ENDMETHOD.



  METHOD Validate_name.
    READ ENTITIES OF ZI_STUDENT_CDS_M IN LOCAL MODE
      ENTITY Student
        FIELDS ( Name )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_student).

    LOOP AT lt_student INTO DATA(ls_student).

      " Check 1: Name empty to nae hona chahiye
      IF ls_student-Name IS INITIAL.
        APPEND VALUE #( %tky = ls_student-%tky ) TO failed-student.

        APPEND VALUE #( %tky = ls_student-%tky
                        %state_area = 'VALIDATE_NAME'
                        %msg = new_message(
                                 id       = 'ZSTUDENT_MESSAGE'
                                 number   = '001'
                                 severity = if_abap_behv_message=>severity-error

                               )
                        %element-name = if_abap_behv=>mk-on
                      ) TO reported-student.



                            " Check 2: Name length check (minimum 3 characters)
      ELSEIF strlen( ls_student-Name ) < 3.
        APPEND VALUE #( %tky = ls_student-%tky ) TO failed-student.

        APPEND VALUE #( %tky = ls_student-%tky
                        %state_area = 'VALIDATE_NAME'
                        %msg = new_message(
                                 id       = 'ZSTUDENT_MESSAGE'
                                 number   = '004'
                                 severity = if_abap_behv_message=>severity-error

                               )
                        %element-name = if_abap_behv=>mk-on
                      ) TO reported-student.
      ENDIF.

    ENDLOOP.




  ENDMETHOD.

ENDCLASS.
