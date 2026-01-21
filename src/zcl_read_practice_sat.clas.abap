CLASS zcl_read_practice_sat DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_read_practice_sat IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* READ sort statement
*    READ ENTITY ZI_travel_sat
*    FIELDS ( AgencyId CreatedAt CustomerId  )
*    WITH VALUE #( ( %key-TravelId = '00000052' ) )
*    RESULT DATA(lt_result_short)
*    FAILED DATA(lt_failed_short).
*
*    IF lt_failed_short IS NOT INITIAL.
*      out->write( 'Failed' ).
*
*    ELSE.
*      out->write( lt_result_short ).
*
*    ENDIF.

    READ ENTITIES OF ZI_travel_sat
*    ENTITY ZI_travel_sat
*    ALL FIELDS
*    WITH  VALUE #( ( %key-TravelId = '00000052' )
*                              ( %key-TravelId = '00000053' ) )
*     RESULT DATA(lt_travel)

     ENTITY zi_booking_sat
     ALL FIELDS WITH VALUE #( ( %key-TravelId = '00000052' )
                              ( %key-BookingId = '0001' ) )
      RESULT DATA(lt_booking)

      FAILED DATA(lt_failed).

    IF lt_failed IS NOT INITIAL.
      out->write( 'Failed' ).

    ELSE.
*      out->write( lt_travel ).
     out->write( lt_booking ).

    ENDIF.

*sort form read

*    READ ENTITY ZI_TRAVEL_SAT
*     FROM VALUE #( ( %key-TravelId = '0000004172'
*                     %control = VALUE #( AgencyId    = if_abap_behv=>mk-on
*                                         CUSTOMERID  = if_abap_behv=>mk-on
*                                         BEGINDATE   = if_abap_behv=>mk-on
*                                         )
*
*          )
*                    )
*     RESULT DATA(lt_result_short)
*     FAILED DATA(lt_failed_sort).
*
*    IF lt_failed_sort IS NOT INITIAL.
*      out->write( 'Read failed' ).
*
*    ELSE.
*      out->write( lt_result_short ).
*    ENDIF.

*    READ ENTITY ZI_TRAVEL_SAT
*     by \_Booking
*     ALL FIELDS
*     WITH VALUE #( ( %key-TravelId = '0000004172'   )
*                    ( %key-TravelId = '0000004136' )
*                    )
*     RESULT DATA(lt_result_short)
*     FAILED DATA(lt_failed_sort).
*
*    IF lt_failed_sort IS NOT INITIAL.
*      out->write( 'Read failed' ).
*
*    ELSE.
*      out->write( lt_result_short ).
*    ENDIF.


*    READ ENTITIES OF ZI_TRAVEL_SAT
*
*    ENTITY ZI_TRAVEL_SAT
*    ALL FIELDS
*    WITH VALUE #( ( %key-TravelId = '0000004172'   )
*                    ( %key-TravelId = '0000004136' )
*                    )
*     RESULT DATA(lt_result_travel)
*
*    ENTITY yi_booking_tech_m
*    ALL FIELDS WITH VALUE #( ( %key-TravelId = '0000004172'
*                               %key-BookingId = '0020'
*                                ) )
*     RESULT DATA(lt_result_book)
*
*     FAILED DATA(lt_failed_sort).
*
*    IF lt_failed_sort IS NOT INITIAL.
*      out->write( 'Read failed' ).
*
*    ELSE.
*      out->write( lt_result_travel ).
*      out->write( lt_result_book ).
*    ENDIF.

*    DATA: it_optab         TYPE abp_behv_retrievals_tab,
*          it_travel        TYPE TABLE FOR READ IMPORT ZI_travel_sat,
*          it_travel_result TYPE TABLE FOR READ RESULT  ZI_TRAVEL_SAT,
*          it_booking       TYPE TABLE FOR READ IMPORT ZI_TRAVEL_SAT\_Booking,
*          it_booking_result       TYPE TABLE FOR READ RESULT ZI_TRAVEL_SAT\_Booking.
*
*    it_travel = VALUE #( ( %key-TravelId = '0000004172'
*                          %control = VALUE #( AgencyId    = if_abap_behv=>mk-on
*                                             customerid  = if_abap_behv=>mk-on
*                                             begindate   = if_abap_behv=>mk-on
*                                          ) ) ).
*
*   it_booking = VALUE #( ( %key-TravelId = '0000004172'
*                           %control = VALUE #(
*                              BookingDate = if_abap_behv=>mk-on
*                               BookingStatus = if_abap_behv=>mk-on
*                               BookingId =  if_abap_behv=>mk-on
*                           )    ) ).
*
*    it_optab = VALUE #( ( op = if_abap_behv=>op-r-read
*                          entity_name = 'ZI_TRAVEL_SAT'
*                          instances = REF #( it_travel )
*                          results  = REF #( it_travel_result )  )
*                        ( op = if_abap_behv=>op-r-read_ba
*                          entity_name = 'ZI_TRAVEL_SAT'
*                          sub_name  = '_BOOKING'
*                          instances = REF #( it_booking )
*                          results  = REF #( it_booking_result )
*                            ) ).
*
*    READ ENTITIES
*       OPERATIONS it_optab
*         FAILED DATA(lt_failed_dy).
*
*    IF lt_failed_dy IS NOT INITIAL.
*      out->write( 'Read failed' ).
*
*    ELSE.
*      out->write( it_travel_result ).
*      out->write( it_booking_result ).
*    ENDIF.


  ENDMETHOD.
ENDCLASS.
