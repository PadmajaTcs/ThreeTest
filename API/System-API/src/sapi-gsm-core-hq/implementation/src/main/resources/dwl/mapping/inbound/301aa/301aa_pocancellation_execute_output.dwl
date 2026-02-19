%dw 2.0
/*
 * 20250630 - Thanees Ahmed -  PEXV2 PO Creation Process output params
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