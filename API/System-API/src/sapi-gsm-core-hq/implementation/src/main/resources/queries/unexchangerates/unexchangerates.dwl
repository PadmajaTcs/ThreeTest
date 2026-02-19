/*
* Function exchange rates based on two params
* 20250325 - Marius Paraschiv + Update the mapping function with new fields
* 20250326 - Marius Paraschiv + Update the effective time stamp name of field
* 20250512 - Marius Paraschiv + Update the mapping based on new requirments
*/
var conversionRates = "with xr as (
    select
        xr.from_currency
    ,   decode(xr.to_currency, 'ZIG', 'ZWG', xr.to_currency) as to_currency
    ,   trunc(conversion_date, 'month') as conversion_month
    ,   xr.conversion_date
	,	xrt.user_conversion_type as conversion_type
    ,   xr.conversion_rate
    ,   xr.created_by as created_by_id
    ,   uc.user_name as created_by
    ,   xr.creation_date
    ,   xr.last_updated_by as last_updated_by_id
    ,   uu.user_name as last_updated_by
    ,   xr.last_update_date
    ,   nvl(lag(xr.conversion_rate) over (partition by xr.from_currency, xr.to_currency, trunc(xr.conversion_date, 'month') order by xr.from_currency, xr.to_currency, trunc(xr.conversion_date)), xr.conversion_rate) unique_rate
    from apps.gl_daily_rates xr
	join apps.gl_daily_conversion_types xrt on xrt.conversion_type = xr.conversion_type
    join apps.fnd_user uc on uc.user_id = xr.created_by
    join apps.fnd_user uu on uu.user_id = xr.last_updated_by
    where 1=1
    and xr.from_currency = NVL(:fromCurrency,xr.from_currency)
    and xr.to_currency = NVL(:toCurrency,xr.to_currency)
	and xr.conversion_type = 1000 -- UN Rate
    order by xr.from_currency, xr.to_currency, xr.conversion_date
), mxr as (
select
    xr.from_currency
,   xr.to_currency
,   xr.conversion_month
,   xr.unique_rate
,   min(xr.conversion_date) as conversion_start_date
,   max(xr.conversion_date) as conversion_end_date
from xr
group by
    xr.from_currency
,   xr.to_currency
,   xr.conversion_month
,   xr.unique_rate
), x as (
select
    trunc(mxr.conversion_start_date) as Conversion_Start_Date
,   trunc(mxr.conversion_end_date) as Conversion_End_Date
,   xr.from_currency as From_Currency
,   xr.to_currency as To_Currency
,   xr.conversion_type as Currency_Rate_Type
,   xr.conversion_rate as Currency_Rate
,   xr.created_by_id
,   xr.created_by
,   xr.creation_date
,   xr.last_updated_by_id
,   xr.last_updated_by
,   xr.last_update_date
from xr
join mxr    on  mxr.from_currency = xr.from_currency
            and mxr.to_currency = xr.to_currency
            and mxr.conversion_start_date = xr.conversion_date
)
select
:xCorrelationId as x_Correlation_Id
,    x.From_Currency
,   x.To_Currency
,   x.Currency_Rate_Type
,   x.Currency_Rate
,   x.Conversion_Start_Date
,   x.Conversion_End_Date
,   x.Created_By_Id
,   x.Created_By
,   x.Creation_Date
,   x.Last_Updated_By_Id
,   x.Last_Updated_By
,   x.Last_Update_Date
,   count(1) over () maxrecords from x
where 1=1
and (trunc(to_date(:effectiveTimestamp,'YYYY-MM-DD')) between trunc(x.Conversion_Start_Date) and trunc(x.Conversion_End_Date) or :effectiveTimestamp is null)
order by
    decode(Currency_Rate_Type, 'Current', 1, 2)
,   Currency_Rate_Type
,   To_Currency
,   Conversion_Start_Date
offset :offset rows fetch next :pageSize rows only"

fun exchangeRatesStr(exchange, params, info) = ( do {
    var reference = if(isBlank(params.toCurrency) or params.toCurrency == 'null') 
        exchange replace 'and xr.to_currency = NVL(:toCurrency,xr.to_currency)' with ""
    else exchange  
    ---
    if (exchange != null) {
        request: if(isBlank(params.effectiveTimestamp) or params.effectiveTimestamp == 'null') reference replace "and (trunc(to_date(:effectiveTimestamp,'YYYY-MM-DD')) between trunc(x.Conversion_Start_Date) and trunc(x.Conversion_End_Date) or :effectiveTimestamp is null)" with '' 
            else reference replace ':effectiveTimestamp' with ("'" ++ params.effectiveTimestamp as Date ++ "'"),
        event: {
            fromCurrency: params.fromCurrency default 'USD',
            toCurrency: params.toCurrency,
            offset: ((params.page default "1") as Number - 1) * ((params.pageSize default "100") as Number),
            pageSize: (params.pageSize default "100") as Number,
            xCorrelationId: info
        }  filterObject (exch, point) -> !(isBlank(exch) or exch == 'null') 
    } 
    else 
        null
})