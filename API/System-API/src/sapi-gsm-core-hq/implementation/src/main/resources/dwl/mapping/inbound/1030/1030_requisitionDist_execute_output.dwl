%dw 2.0
/*
 * 20250616 - soumallya dutta - original version - prepares output params for stored proc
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
     key : "P_ERROR_MESSAGE",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    } 
]