%dw 2.0
/*
 * 20250721 - jagath vasarla -  initial draft for INT-1041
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
     key : "P_ERR_MSG",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    } 
]