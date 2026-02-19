%dw 2.0
output application/json
/*
 * 20250630 - sai vanukuru - initial draft added for INT-1055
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
     key : "OP_PROJECT1_APPROVER",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    },
    {
     key : "OP_PROJECT2_APPROVER",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    } ,
    {
     key : "OP_PROJECT3_APPROVER",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    },
    {
     key : "OP_PA1_ERROR_MESG",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    },
    {
     key : "OP_PA2_ERROR_MESG",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    },
    {
     key : "OP_PA3_ERROR_MESG",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    },
    {
     key : "OP_MEETING_REQUEST_ID",     
     typeClassifier:{
        "type": "VARCHAR"
    	}
    } 
]