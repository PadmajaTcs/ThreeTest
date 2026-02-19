%dw 2.0
/*
 * 20250707 - snehith pabba - original version - prepares output params for stored proc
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
     key : "P_ERROR_MSG",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    } 
]