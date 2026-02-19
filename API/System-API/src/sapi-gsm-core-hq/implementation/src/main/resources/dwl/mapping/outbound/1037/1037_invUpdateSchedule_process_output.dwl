%dw 2.0
/*
 * 20250604 - Shubham Singh -  initial draft for INT-1037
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