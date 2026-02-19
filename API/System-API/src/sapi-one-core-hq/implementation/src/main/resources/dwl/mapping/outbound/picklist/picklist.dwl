%dw 2.0
/*
* INT 433 - Mapping file Get picklist
* 20250218 - Marius Paraschiv + Mapping the payload to json output
* 20250304 - Marius Paraschiv + Update mapping with new fields
* 20250505 - Alex Stan - Add fromLPN and toLPN
* 20250507 - Alex Stan - Use aggregated picklist
* 20250514 - Alex Stan - Update mapping with orderDeliverySchedule and shipmentLine
* 20250930 - Alex Stan - add expiryDate 
*/
output application/json skipNullOn="everywhere", indent=false
fun pickListStruct(barcode, start, finish) = ( do {
    fun organizeRef(orgEnt) = {
          enterpriseName: orgEnt.organization.enterpriseName, 
          name: orgEnt.organization.name
        }
    fun siteRef(siteEnt) = {
        enterpriseName: siteEnt.site.enterpriseName,
        organizationName: siteEnt.site.organizationName, 
        name: siteEnt.site.name
    }
    fun listPick(pick) = {
        pickLineNo: pick.pickLineNo, 
        locationName: pick.location.name,
        itemName: pick.item.name, 
        itemDescription: pick.itemDescription,
        qtyAmount: pick.qtyAmount, 
        qtyUOM: pick.qtyUOM,
        pickListLineState: pick.state,
        lotNumber: pick.lot.lotNumber,
        programName: pick.program.name, 
        receiptDate: pick.receiptDate,
        inventoryStatus: pick.status, 
        serialNumber: pick.serialNo.serialNumber,
        purposeCode: pick.purposeCode,
        orderDeliverySchedule: pick.orderDeliverySchedule,
        shipmentLine: pick.shipmentLine,  
        ownerCode: pick.ownerCode,
        fromLPN: pick.fromLPN, 
        toLPN: pick.toLPN,
        expiryDate: pick.expiryDate
    }
    ---
	{
	    records: sizeOf(barcode),
	    duration: ((finish default now()) - (start default now())),
        data: barcode map {
            organization: organizeRef($), 
            site: siteRef($),
            pickListNo: $.pickListNo, 
            state: $.state,
            pickListDate: $.pickListDate,
            pickLines: $.pickLines map listPick($)
            }
        } 
})
---
pickListStruct(vars.picklists, vars.startTime, vars.endTime)
