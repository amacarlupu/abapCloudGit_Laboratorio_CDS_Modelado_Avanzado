@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS - Vista cliente'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZDATA_MODELING_USER
  as select from /dmo/customer
{
  key cast(customer_id as abap.int8) as CustomerId,
      first_name                     as FirstName,
      last_name                      as LastName,
      $session.client                as ClientField,
      $session.system_date           as SystemDate,
      //      country_code                   as countryCode
      case country_code
        when 'US' then 'United States'
        when 'DE' then 'Germany'
        else 'Other country'
      end                            as countryCode
}
