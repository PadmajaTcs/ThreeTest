%dw 2.0
/*
 * 20240625 - sai vanukuru - original version - prepare output params for stored proc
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