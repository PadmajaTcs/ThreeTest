%dw 2.0
/*
 * 20250806 - satyam pisal -  initial draft for INT-1059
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