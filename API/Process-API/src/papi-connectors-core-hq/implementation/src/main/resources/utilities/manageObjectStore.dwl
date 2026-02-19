%dw 2.0
/*
 * 20240429 - jerome carton - update the status of the file being processed
 * This is used by INT372, INT3, INT5, INT104, INT2000
 */
fun updateObjectStoreStatus(newGobalstatus: String, newstatus: String, newstatusONE: String, fileName: String, newfileNameONE: String, myPayload: Object, newglobalerror: String, newerrorDesc: String) = do {
    var allFiles = myPayload.objectproperties.files default []
    ---
	{
	  "typeobject": myPayload.typeobject default "unknown",
	  "uniquekey": myPayload.uniquekey default "unknown",
	  "objectproperties":
	  {
		    "intid": myPayload.objectproperties.intid default "unknown",
		    "notifyOnSuccess": myPayload.objectproperties.notifyOnSuccess,
		    "notifyOnError": myPayload.objectproperties.notifyOnError,
		    "notifyOnWarning": myPayload.objectproperties.notifyOnWarning,
		    "isExpiredAfterMinutes": myPayload.objectproperties.isExpiredAfterMinutes,
    		"sendNotificationEveryMinutes": myPayload.objectproperties.sendNotificationEveryMinutes,
		    "gobalstatus": if (newGobalstatus !="") newGobalstatus else myPayload.objectproperties.gobalstatus,
		    "globalerror": if (newglobalerror !="") newglobalerror else myPayload.objectproperties.globalerror,
		    "workdayfile": myPayload.objectproperties.workdayfile,
		    "lastupdate": now(),
		    "files": allFiles map 
		    (
		    	$ update
		    	{
		    		case status at.status -> if($.name==fileName and newstatus != "") newstatus else $.status
		    		case statusfromONE at.statusfromONE -> if($.name==fileName and newstatusONE != "") newstatusONE else $.statusfromONE
		    		case filefromONE at.filefromONE -> if($.name==fileName and newfileNameONE != "") newfileNameONE else $.filefromONE
		    		case lastupdate at.lastupdate -> if($.name==fileName) now() else $.lastupdate
		    		case errordesc at.errordesc -> if($.name==fileName and newerrorDesc != "") newerrorDesc else $.errordesc
		    	}
			)
	  }
	}
}

fun updateObjectStoreFiles(myFiles: Array, myPayload: Object, newintId: String) = do {
    var allFiles = myFiles default [] map ((item, index) -> item ++ { ("status"): Mule::p('objecstoretypes.azurefactoryfiles.statusfiles.fileCreatedByAF'), "filefromONE": "", "statusfromONE": "", "lastupdate": "", "errordesc": "" })    
	---
	{
	  "typeobject": myPayload.typeobject default "unknown",
	  "uniquekey": myPayload.uniquekey default "unknown",
	  "objectproperties":
	  {
		    "intid": if (newintId !="") newintId else myPayload.objectproperties.intid,
		    "notifyOnSuccess": myPayload.objectproperties.notifyOnSuccess,
		    "notifyOnError": myPayload.objectproperties.notifyOnError,
		    "notifyOnWarning": myPayload.objectproperties.notifyOnWarning,
		    "isExpiredAfterMinutes": myPayload.objectproperties.isExpiredAfterMinutes,
    		"sendNotificationEveryMinutes": myPayload.objectproperties.sendNotificationEveryMinutes,
		    "gobalstatus": myPayload.objectproperties.gobalstatus,
		    "globalerror": myPayload.objectproperties.globalerror,
		    "workdayfile": myPayload.objectproperties.workdayfile,
		    "lastupdate": now(),
		    "files": allFiles
	  }
	}
}

fun InitObjectStorebyValue(wdseqid: String, newintid: String, newGlobalStatus: String, newWDfile: String, vmyglobalconfigvariable: Object) = do {
	{
	    "typeobject": Mule::p('objecstoretypes.azurefactoryfiles.type'),
	    "uniquekey": wdseqid,
	    "objectproperties":
	    {
			"intid": newintid,
		    "notifyOnSuccess": vmyglobalconfigvariable.Notifications.azureFactory.ToAddress default "",
		    "notifyOnError": vmyglobalconfigvariable.Notifications.azureFactory.ToAddress default "",
		    "notifyOnWarning": vmyglobalconfigvariable.Notifications.azureFactory.ToAddress default "",
		    "isExpiredAfterMinutes": vmyglobalconfigvariable.Notifications.azureFactory.isExpiredAfterMinutes default "60",
    		"sendNotificationEveryMinutes": vmyglobalconfigvariable.Notifications.azureFactory.sendNotificationEveryMinutes default "30",
			"gobalstatus": newGlobalStatus,
			"lastupdate": now(),
			"globalerror": "",
			"workdayfile": newWDfile,
			"files": []	
		}
	}
}

fun InitObjectStorebyObject(wdseqid: String, typeobject: String, newobjectproperties: Object, listofrecipients: Object) = do {
	{
	    "typeobject": typeobject,
	    "uniquekey": wdseqid,
	    "objectproperties":
	    {
		    "intid": newobjectproperties.intid,
		    "notifyOnSuccess": if ((listofrecipients.notifyOnSuccess default "") != "") listofrecipients.notifyOnSuccess else newobjectproperties.notifyOnSuccess default "",
		    "notifyOnError": if ((listofrecipients.notifyOnError default "") != "") listofrecipients.notifyOnError else newobjectproperties.notifyOnError default "",
		    "notifyOnWarning": if ((listofrecipients.notifyOnWarning default "") != "") listofrecipients.notifyOnWarning else newobjectproperties.notifyOnWarning default "",
		    "isExpiredAfterMinutes": if ((listofrecipients.isExpiredAfterMinutes default "") != "") listofrecipients.isExpiredAfterMinutes else newobjectproperties.isExpiredAfterMinutes default "",
    		"sendNotificationEveryMinutes": if ((listofrecipients.sendNotificationEveryMinutes default "") != "") listofrecipients.sendNotificationEveryMinutes else newobjectproperties.sendNotificationEveryMinutes default "",
		    "gobalstatus": newobjectproperties.gobalstatus,
		    "globalerror": newobjectproperties.globalerror,
		    "workdayfile": newobjectproperties.workdayfile,
		    "lastupdate": newobjectproperties.lastupdate,
		    "files": newobjectproperties.files
		}
	}
}
