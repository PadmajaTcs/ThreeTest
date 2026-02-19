/*
* INT 90 - Mapping file Sync exchange rates
* 20250512 - Marius Paraschiv + Mapping for scheduler exchange rates
* 20250522 - Marius Paraschiv + Update point reference of exchange rates
* 20250912 - Marius Paraschiv + Update the date of a case regarding exchange rates
* 20250918 - Marius Paraschiv + Update the generic function regarding scheduler
*/
fun schedulerExchange(rates, sync: String) = ( do {
    fun time(refs, rate) = refs.Notifications.exchangeRates[rate] contains (now() as String {format: "d"} as Number)
    fun exchange(exch) = if (time(rates, exch) == true and rates.Schedulers."$(exch)".exchangeRates == 'On') rates else rates update {
        case .Schedulers."$(exch)".exchangeRates -> 'Off'}
    ---
    exchange(sync)
})