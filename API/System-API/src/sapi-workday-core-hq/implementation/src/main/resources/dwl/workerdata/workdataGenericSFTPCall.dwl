%dw 2.0
/*
 * 20250519 - Alex Stan - comment sftpConnection and use properties in http config 
 */
import * from dw::core::Binaries
output application/java
//var sftpConnection = do{
//	{
//		host: p('genericworkers.sftp.hostname') default "",
//		user: p('genericworkers.sftp.username')default "",
//		password: p('secure::genericworkers.sftp.password') default "",
//		port: p('genericworkers.sftp.port') default ""
//		
//	}
//}
var pathtoreadxmlsourcefile = do{
		(		
		    if (vars.eventQueryParams.workerData == "fullData") 
		    	p("sftp.int126c.fullDataPath")   
		    else 
		        p("sftp.int126c.dailyDataPath")
		)
}

var filesourcenameforworkerdata = do{
		(
	    if (vars.eventQueryParams.workerType == "workerdetails"	) 
		    	p("sftp.int126c.workerdetails") 
		else if(vars.eventQueryParams.workerType == "jobs" or vars.eventQueryParams.workerType == "activejobs")
		        p("sftp.int126c.jobs")
		else if (vars.eventQueryParams.workerType == "workers")
				p("sftp.int126c.workers")
		else if (vars.eventQueryParams.workerType == "addresses")
				p("sftp.int126c.addresses")
		else if (vars.eventQueryParams.workerType == "dependents")
				p("sftp.int126c.dependents")
		else
			p("sftp.int126c.workers")
		)
}


var asOf = do {
	var a = (attributes.timestamp default "" ) as String replace "+" with "-"
var b = (vars.pagesize default "") as String
var c = (vars.eventQueryParams.emailAddress default "") as String
var d = (vars.eventQueryParams.lastName default "") as String
var e = (vars.eventQueryParams.workerData default "") as String
var f = (vars.eventQueryParams.departmentCode default "") as String
var g = (vars.eventQueryParams.ProfileCompGrade default "") as String
var h = (vars.eventQueryParams.staffNetworkId default "") as String
var i= (vars.eventQueryParams.employeeNumber default "") as String
var j = (vars.eventQueryParams.majorOfficeId default "") as String
var k = (vars.eventQueryParams.procurementAccess default "") as String
---
a ++ "-" ++  toBase64(b ++ c ++ d ++ e ++ f ++ g ++ h ++ i ++ j ++ k)
}
---	
{
	fileSource: pathtoreadxmlsourcefile ++ filesourcenameforworkerdata,
	asOf: asOf,
	filteringFlow: 'workerdataByGenericFlowSub_Flow1',
//	sftpConnection: sftpConnection,
	collectionPath: "Worker_Sync.Workers",
	useGenericSFTPConnection: true,
	mimeType: "application/json",
	genericFinalPayload: false
}