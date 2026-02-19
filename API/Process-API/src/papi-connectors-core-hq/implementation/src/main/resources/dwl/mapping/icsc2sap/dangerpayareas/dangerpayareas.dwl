%dw 2.0
/*
* INT 351 - Mapping file danger pay areas
* 20250114 - Marius Paraschiv + Create mapping for danger pay areas
*/
import * from dw::core::Strings
fun listDangerStruct(travelRef, level, idRef, objRef, pointRef, targetRef) = ( do { level match {
    case 'level1' -> travelRef.Report.Tablix1.Details_Collection.*Details reduce ((detSans, referent = []) -> referent ++ [{
        sourceId:  substring(detSans.@DS_ID, 0, 3), typeObject: objRef,
        data: { 
            listId: idRef,
            shortCode: substring(detSans.@DS_ID, 0, 3), 
            value: detSans.@COUNTRY_NAME
        }}
    ]) distinctBy ((item, index) -> item) default []
    case 'level2' -> travelRef.Report.Tablix1.Details_Collection.*Details filter (substring($.@DS_ID, 0, 3) == targetRef) 
        reduce ((poiTrs, tablix = []) -> tablix ++ [{
            sourceId:  poiTrs.@DS_ID, typeObject: objRef,
            data: { 
                parentId: pointRef, listId: idRef,
                shortCode: poiTrs.@DS_ID, 
                value: poiTrs.@DS_NAME
        }}
    ])  
    else -> null
}})
fun requestStructObj(payAreasRef, itemCodeRef) = ( do {
        fun dataStr(dataRef) = if (!(itemCodeRef.errors.listItem.code contains(dataRef.code))) 'success' else 'error'
    ---
    if (payAreasRef != null) {
        data: payAreasRef.requests map (refCode, idxOf) -> {
            status: dataStr(refCode), action: 'delete',
            sourceId: refCode.code, targetId: '',
            error: ((itemCodeRef.errors map (items, idxOfs) -> ({
               ar: if(refCode.code == items.listItem.code) items.message else ''
        }).ar) filter (tr) -> tr != "")[0] default ''
    }}
    else null
})
