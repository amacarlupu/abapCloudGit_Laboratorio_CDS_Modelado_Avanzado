@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS - Agregacion clientes'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZDATA_AGGREGATION_USER
  as select from /dmo/booking
{
  @Semantics.amount.currencyCode : 'CurrencyCode'
  sum( flight_price ) as SumaFlightPrice,
  currency_code       as CurrencyCode
}
group by
  currency_code;
