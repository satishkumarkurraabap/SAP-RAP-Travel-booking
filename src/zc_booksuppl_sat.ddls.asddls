@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Supp projectiion View'
@Metadata.allowExtensions: true
define view entity ZC_BOOKSUPPL_SAT
  as projection on ZI_BOOKSUPPL_SAT
{
  key TravelId,
  key BookingId,
  key BookingSupplementId,
      @ObjectModel.text.element: [ 'SupplementDesc' ]
      SupplementId,
      _SupplementText.Description as SupplementDesc : localized,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      Price,
      CurrencyCode,
      LastChangedAt,
      /* Associations */
      _Travel  : redirected to ZC_TRAVEL_SAT,
      _Booking : redirected to parent ZC_BOOKING_SAT,
      _Supplement,
      _SupplementText

}
