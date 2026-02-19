%dw 2.0
/*
 * 20250722 - snehith pabba -  initial file drafted for INT-1043
 * 20250730 - snehith pabba - mapping changes for standard cost and active attributes
 */
output application/csv header=true
---
payload map ((item, index) -> 
    {
        "#Managing Ent Name" : "World Health Organization",
        "Item Name" : item.itemName,
        "Standard Cost" : item.marketPrice default 0,
        "Active": if(item.purchasingEnabledFlag == 'Y') "1" else "0"
    })