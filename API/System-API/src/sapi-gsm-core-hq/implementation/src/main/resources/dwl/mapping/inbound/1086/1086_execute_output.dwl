%dw 2.0
/*
 * 20250707 - Jagath Vasarla - inital file drafted for INT-1086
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