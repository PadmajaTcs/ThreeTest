%dw 2.0
output application/json
/*
 * 20250722 - sai vanukuru - initial draft added for INT-338AA
 */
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