%dw 2.0
 /*
* INT 27 - Mapping file Sync expenditure encumbrances
* 20250616 - Marius Paraschiv + Mapping the payload to json output
*/
output application/json
---
[
	{
     key : "P_STATUS",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    },
    {
     key : "P_ERR_MESG",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    } 
]