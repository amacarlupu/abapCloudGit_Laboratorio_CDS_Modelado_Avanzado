@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS - Conversion Moneda'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZSALES_CONVERTED_AM
  as select from /dmo/booking
{
  @Semantics.amount.currencyCode: 'OriginalCurrencyCod'
  flight_price                                           as OriginalFlightPrice,
  currency_code                                          as OriginalCurrencyCod,

  @Semantics.amount.currencyCode: 'CurrencyCodeConverted'
  currency_conversion( amount => flight_price,
                       source_currency => currency_code ,
                       target_currency => abap.cuky'USD',
                       exchange_rate_date => flight_date,
                       client => $session.client,
                       error_handling => 'SET_TO_NULL' ) as FlightPriceConverted,
  abap.cuky'USD'                                         as CurrencyCodeConverted
}
