%dw 2.0
output application/json

/*
 *  17102024 - Leonardo Fernandes - version 1.0
 *  20241028 - Jerome Carton - updates on the fields name
 *  20241028 - Leonardo Fernandes - added addresses and dependents
 *  20241028 - Leonardo Fernandes - changed the script to facilitate the maintenance
 *  20241030 - Jerome Carton - updates on mapping
 *  20241030 - Leonardo Fernandes - added phones mapping for workerType PHONES
 *  20241030 - Leonardo Fernandes - added contracts mapping for workerType CONTRACTS
 *  20241030 - Leonardo Fernandes - added positions mapping for workerType POSITIONS
 *  20241030 - Jerome Carton - review on existing mapping and added DEPENDENTS
 *  20241113 - Leonardo Fernandes - added contract as array on workerDetails
 *  20241115 - Leonardo Fernandes - added the lastUpdateDate conditionally
 *  20241125 - Marius Paraschiv + Create mapping response of address function
 *  20241125 - Marius Paraschiv + Update mapping response of contracts function
 *  20241126 - Marius Paraschiv + Adjust the response of worker details
 *  20241126 - Marius Paraschiv + Update transformation response for dependents and positions
 *  20241127 - Marius Paraschiv + Function updates for workers and phones
 *  20241209 - Leonardo Fernandes - updated workPoints function to put as not found field that aren't present in payload only 
 *  20241209 - Leonardo Fernandes - dep mapping fixed
 *  20250109 - Aurelia Cadar - Added majorOfficeId in the workers output
 *  20250204 - Aurelia Cadar - Fixed dependents lastUpdated field
 *  20250307 - Aurelia Cadar - Added missing attributes majorOfficeId, workerCompGrade, departmentName, costCenterCode
 *  20250310 - Aurelia Cadar - Renamed gradeId to workerCompGrade
 *  20250313 - Aurelia Cadar - Fixed lastUpdateDate, added effectiveDate and fixed typo
 *  20250314 - Aurelia Cadar - Added spm worker type
 *  20251604 - Aurelia Cadar - Added wigiDueDt, additEndDt and additCreationDt attributes
 *  20250508 - Aurelia Cadar - Added wpro worker type
 *  20250825 - Aurelia Cadar - Added new attributes for wpro worker type
 */

// Default values and initial variable setup
var defaultvalue = "not found"
var unknownmapping = "n/a"
var workerType = if (vars.eventQueryParams.workerType != null) upper(vars.eventQueryParams.workerType) else "UNKNOWN"
// var workerType = "WORKERS"
// var workerType = "WORKERDETAILS"
// var workerType = "ADDRESSES"
// var workerType = "DEPENDENTS"
// var workerType = "PHONES"
// var workerType = "CONTRACTS"
// var workerType = "POSITIONS"

/*
 * Mapping functions for each session type
 */
fun workersStruct(works) = ( do {
    fun workersObj(wks) = {
        //fullName: if (wks.fullName?) wks.fullName else defaultvalue,
        //firstName: if (wks.firstName?) wks.firstName else defaultvalue,
        //middleName: if (wks.middleName?) wks.middleName else defaultvalue,
        title: if (wks.title?) wks.title else defaultvalue,
        gender: if (wks.sex?) wks.sex else defaultvalue,
        manager: {
            managerFullName: if (wks.managerFullName?) wks.managerFullName else defaultvalue,
            managerEmail: if (wks.managerEmail?) wks.managerEmail else defaultvalue
        },
        supervisor: {
            supervisoryOrgName: if (wks.supervisoryOrgName?) wks.supervisoryOrgName else defaultvalue,
            supervisorId: if (wks.supervisorId?) wks.supervisorId else defaultvalue
        },
        position: {
            dutyStation: if (wks.dutyStation?) wks.dutyStation else defaultvalue,
            organizationPath: if (wks.orgPath?) wks.orgPath else defaultvalue,
            appointmentType: if (wks.contrAppointmentType?) wks.contrAppointmentType else defaultvalue,
            majorOffice: if (wks.majorOffice?) wks.majorOffice else defaultvalue,
            majorOfficeId: if (wks.majorOfficeId?) wks.majorOfficeId else defaultvalue,
            primaryDutyStationCountryCode: if (wks.primaryDutyStationCountryCode?) wks.primaryDutyStationCountryCode else defaultvalue,
            costCenterCode: if (wks.costCenterCode?) wks.costCenterCode else defaultvalue,
            departmentCode: if (wks.departmentCode?) wks.departmentCode else defaultvalue,
            departmentName: if (wks.departmentName?) wks.departmentName else defaultvalue
        }
    }
    ---
    if (works != null) { conPos: valuesOf(works groupBy ($.employeeNumber)) map {
        employeeNumber: if ($[0].employeeNumber?) $[0].employeeNumber else defaultvalue,
        personId: if ($[0].personId?) $[0].personId else defaultvalue,
        fullName: if ($[0].fullName?) $[0].fullName else defaultvalue,
        lastName: if ($[0].lastName?) $[0].lastName else defaultvalue,
        firstName: if ($[0].firstName?) $[0].firstName else defaultvalue,
        middleName: if ($[0].middleName?) $[0].middleName else defaultvalue,
        email: if ($[0].email?) $[0].email else defaultvalue,
        userPersonType: if ($[0].userPersonType?) $[0].userPersonType else defaultvalue,
        creationDate: if ($[0].creationDate.timestamp?) $[0].creationDate.timestamp else defaultvalue,
        currentlyActive: if ($[0].currentlyActive?) $[0].currentlyActive else defaultvalue,
        contact: workersObj($[0]),
        lastUpdateDate: if ( $[0].lastUpdateDate?) $[0].lastUpdateDate.timestamp else defaultvalue,
        effectiveDate:  if ( $[0].effectiveDate?) $[0].effectiveDate.timestamp else defaultvalue
    }}
    else null
})

fun phoneObjRef(phones) = ( do {
    fun phoneObj(teleph) = {
        phoneNumber: if (teleph.phoneNumber?) teleph.phoneNumber else defaultvalue,
        phoneIsPrimary: if (teleph.phoneIsPrimary?) teleph.phoneIsPrimary else defaultvalue,
        phoneDeviceType: if (teleph.phoneDeviceType?) teleph.phoneDeviceType else defaultvalue,
        phoneType: if (teleph.phoneType?) teleph.phoneType else defaultvalue
    }
    ---
    if (phones != null) { phone: valuesOf(phones groupBy ($.employeeNumber)) map {
        employeeNumber: if ($[0].employeeNumber?) $[0].employeeNumber else defaultvalue,
        personId: if ($[0].personId?) $[0].personId else defaultvalue,
        fullName: if ($[0].fullName?) $[0].fullName else defaultvalue,
        lastName: if ($[0].lastName?) $[0].lastName else defaultvalue,
        firstName: if ($[0].firstName?) $[0].firstName else defaultvalue,
        middleName: if ($[0].middleName?) $[0].middleName else defaultvalue,
        email: if ($[0].email?) $[0].email else defaultvalue,
        userPersonType: if ($[0].userPersonType?) $[0].userPersonType else defaultvalue,
        creationDate: if ($[0].creationDate.timestamp?) $[0].creationDate.timestamp else defaultvalue,
        currentlyActive: if ($[0].currentlyActive?) $[0].currentlyActive else defaultvalue,
        phones: $ map (phn, inx) -> phoneObj(phn),
        lastUpdateDate: if ( $[0].lastUpdateDate?) $[0].lastUpdateDate.timestamp else defaultvalue,
        effectiveDate:  if ( $[0].effectiveDate?) $[0].effectiveDate.timestamp else defaultvalue,
        majorOfficeId: if ($[0].majorOfficeId?) $[0].majorOfficeId else defaultvalue
    }}
    else null
})

fun workPoints(point) = 
    if (point is Array) 
        point map (value, index) -> workPoints(value) default defaultvalue
    else if (point is Object)
        point mapObject (value, key) -> 
            { (key): if (point[key] is Null) null else workPoints(value) default defaultvalue }
    else 
        point default defaultvalue

fun workerDataStruct(workerRef) = ( do {
    fun refAddress(knt) = {
        addrRegion: if (knt.addrRegion?) knt.addrRegion else defaultvalue,
        addrCountrCode: if (knt.addrCountrCode?) knt.addrCountrCode else defaultvalue,
        addrPostalCode: if (knt.addrPostalCode?) knt.addrPostalCode else defaultvalue,
        addrCity: if (knt.addrCity?) knt.addrCity else defaultvalue,
        addrLine1: if (knt.addrLine1?) knt.addrLine1 else defaultvalue,
        addrPrimary: if (knt.addrPrimary?) knt.addrPrimary else defaultvalue,
        addrusageType: if (knt.addrusageType?) knt.addrusageType else defaultvalue
    }
    ---
    if (workerRef != null) { staff: valuesOf(workerRef groupBy ($.employeeNumber)) map {
        employeeNumber: if ($[0].employeeNumber?) $[0].employeeNumber else defaultvalue,
        personId: if ($[0].personId?) $[0].personId else defaultvalue,
        fullName: if ($[0].fullName?) $[0].fullName else defaultvalue,
        lastName: if ($[0].lastName?) $[0].lastName else defaultvalue,
        firstName: if ($[0].firstName?) $[0].firstName else defaultvalue,
        middleName: if ($[0].middleName?) $[0].middleName else defaultvalue,
        email: if ($[0].email?) $[0].email else defaultvalue,
        userPersonType: if ($[0].userPersonType?) $[0].userPersonType else defaultvalue,
        creationDate: if ($[0].creationDate.timestamp?) $[0].creationDate.timestamp else defaultvalue,
        currentlyActive: if ($[0].currentlyActive?) $[0].currentlyActive else defaultvalue,
        homeAddresses: $ filter ($.addrusageType ~= "HOME") map (pts, insOf) -> refAddress(pts),
        workAddresses: $ filter ($.addrusageType ~= "WORK") map (rns, inx) -> refAddress(rns),
        lastUpdateDate: if ( $[0].lastUpdateDate?) $[0].lastUpdateDate.timestamp else defaultvalue,
        effectiveDate:  if ( $[0].effectiveDate?) $[0].effectiveDate.timestamp else defaultvalue,
        majorOfficeId: if ($[0].majorOfficeId?) $[0].majorOfficeId else defaultvalue
    }}
    else null
})

fun dataCtrStruct(workerDt) = ( do {
    fun trsContracts(trsCr) = {
        contrAppointmentType: if (trsCr.contrAppointmentType?) trsCr.contrAppointmentType else defaultvalue,
        contrStartDate: if (trsCr.contrStartDate?) trsCr.contrStartDate else defaultvalue,
        contrEndDate: if (trsCr.contrEndDate?) trsCr.contrEndDate else defaultvalue,
        contrStatus: if (trsCr.contrStatus?) trsCr.contrStatus else defaultvalue,
        contrDurMon: if (trsCr.contrDurMon?) trsCr.contrDurMon else defaultvalue,
        contrDurDays: if (trsCr.contrDurDays?) trsCr.contrDurDays else defaultvalue,
        contrAssignmentId: if (trsCr.contrAssignmentId?) trsCr.contrAssignmentId else defaultvalue,
        contrExtension: if ((trsCr.contrExtension default 0) as Number == 1) true else false,
        contrSecondmentFlag: if ((trsCr.contrSecondmentFlag default 0) as Number == 1) true else false,
        contrDurYear: if (trsCr.contrDurYear?) trsCr.contrDurYear else defaultvalue
    }
    ---
    if (workerDt != null) { points: valuesOf(workerDt groupBy ($.employeeNumber)) map {
        employeeNumber: if ($[0].employeeNumber?) $[0].employeeNumber else defaultvalue,
        personId: if ($[0].personId?) $[0].personId else defaultvalue,
        fullName: if ($[0].fullName?) $[0].fullName else defaultvalue,
        lastName: if ($[0].lastName?) $[0].lastName else defaultvalue,
        firstName: if ($[0].firstName?) $[0].firstName else defaultvalue,
        middleName: if ($[0].middleName?) $[0].middleName else defaultvalue,
        email: if ($[0].email?) $[0].email else defaultvalue,
        userPersonType: if ($[0].userPersonType?) $[0].userPersonType else defaultvalue,
        creationDate: if ($[0].creationDate.timestamp?) $[0].creationDate.timestamp else defaultvalue,
        currentlyActive: if ($[0].currentlyActive?) $[0].currentlyActive else defaultvalue,
        contracts: $ map (pts, insOf) -> trsContracts(pts),
        lastUpdateDate: if ( $[0].lastUpdateDate?) $[0].lastUpdateDate.timestamp else defaultvalue,
        effectiveDate:  if ( $[0].effectiveDate?) $[0].effectiveDate.timestamp else defaultvalue,
        majorOfficeId: if ($[0].majorOfficeId?) $[0].majorOfficeId else defaultvalue
    }}
    else null
})

fun dataWorkerDetails(dataDetails) = ( do {
    fun contactFun(cont) = {
        //fullName: if (cont.fullName?) cont.fullName else defaultvalue,
        //firstName: if (cont.firstName?) cont.firstName else defaultvalue,
        //middleName: if (cont.middleName?) cont.middleName else defaultvalue,
        title: if (cont.title?) cont.title else defaultvalue,
        sex: if (cont.sex?) cont.sex else defaultvalue,
        dateOfBirth: if (cont.dateOfBirth?) cont.dateOfBirth else defaultvalue,
        nationalityCode: if (cont.nationalityCode?) cont.nationalityCode else defaultvalue,
        nationalityName: if (cont.nationalityName?) cont.nationalityName else defaultvalue,
        otherNatioCode: if (cont.otherNationalityName?) cont.otherNationalityName else defaultvalue,
        maritalStatus: if (cont.maritalStatus?) cont.maritalStatus else defaultvalue,
        cityOfBirth: if (cont.cityOfBirth?) cont.cityOfBirth else defaultvalue,
        countryOfBirthCode: if (cont.countryOfBirthCode?) cont.countryOfBirthCode else defaultvalue
    }
    fun workerStr(work) = {
        applicantNumber: if (work.applicantNumber?) work.applicantNumber else defaultvalue,
        termNotRetired: if (work.termNotRetired?) work.termNotRetired else defaultvalue,
        workerRetired: if (work.workerRetired?) work.workerRetired else defaultvalue,
        procurementAccess: if (work.procurementAccess?) work.procurementAccess else defaultvalue,
        hireDate: if (work.hireDate?) work.hireDate else defaultvalue,
        eodWhoDate: if (work.eodWhoDate?) work.eodWhoDate else defaultvalue,
        eodUnDate: if (work.eodUnDate?) work.eodUnDate else defaultvalue,
        retirementDate: if (work.retirementDate?) work.retirementDate else defaultvalue,
        retirementAge: if ((work.retirementAge default 0) == 0) "" else work.retirementAge,
        sourceOfRecr: if (work.sourceOfRecr?) work.sourceOfRecr else defaultvalue,
        separationDate: if (work.separationDate?) work.separationDate else defaultvalue,
        commLanguage: if (work.commLanguage?) work.commLanguage else defaultvalue,
        staffNetworkId: if (work.staffNetworkId?) work.staffNetworkId else defaultvalue,
        workerSubtype: if (work.workerSubtype?) work.workerSubtype else defaultvalue,
        appointmentType: if (work.contrAppointmentType?) work.contrAppointmentType else defaultvalue,
        departmentCode: if (work.departmentCode?) work.departmentCode else defaultvalue,
        departmentName: if (work.departmentName?) work.departmentName else defaultvalue,
        workerCompGrade: if (work.workerCompGrade?) work.workerCompGrade else defaultvalue,
        wigiDueDt: if (work.wigiDueDt?) work.wigiDueDt else defaultvalue
    }
    fun managStr(mns) = {
        managerFullName: if (mns.managerFullName?) mns.managerFullName else defaultvalue,
        managerEmail: if (mns.managerEmail?) mns.managerEmail else defaultvalue
    }
    fun supStr(sup) = {
        supervisoryOrgName: if (sup.supervisoryOrgName?) sup.supervisoryOrgName else defaultvalue,
        supervisorId: if (sup.supervisorId?) sup.supervisorId else defaultvalue
    }
    fun positionTrs(posRef) = {
        functionalTitle: if (posRef.functionalTitle?) posRef.functionalTitle else defaultvalue,
        dutyStation: if (posRef.dutyStation?) posRef.dutyStation else defaultvalue,
        orgId: if (posRef.orgId?) posRef.orgId else defaultvalue,
        orgPath: if (posRef.orgPath?) posRef.orgPath else defaultvalue,
        workPhoneNum: if (posRef.LandlinephoneNumber?) posRef.LandlinephoneNumber else defaultvalue,
        workMobileNum: if (posRef.MobilephoneNumber?) posRef.MobilephoneNumber else defaultvalue,
        majorOfficeId: if (posRef.majorOfficeId?) posRef.majorOfficeId else defaultvalue,
        companyCode: if (posRef.companyCode?) posRef.companyCode else defaultvalue,
        organizationUni: if (posRef.organizationUni?) posRef.organizationUni else defaultvalue,
        organizationId: if (posRef.organizationId?) posRef.organizationId else defaultvalue,
        supervisoryOrgCode: if (posRef.supervisoryOrgCode?) posRef.supervisoryOrgCode else defaultvalue,
        supervisoryOrgName: if (posRef.supervisoryOrgName?) posRef.supervisoryOrgName else defaultvalue,
        jobProfileCompGrade: if (posRef.jobProfileCompGrade?) posRef.jobProfileCompGrade else defaultvalue,
        costCenterCode: if (posRef.costCenterCode?) posRef.costCenterCode else defaultvalue,
        additEndDt: if (posRef.additEndDt?) posRef.additEndDt else defaultvalue,
        additCreationDt: if (posRef.additCreationDt?) posRef.additCreationDt else defaultvalue
    }
    fun contrStr(contr) = {
        contrAppointmentType: if (contr.contrAppointmentType?) contr.contrAppointmentType else defaultvalue,
        contrStartDate: if (contr.contrStartDate?) contr.contrStartDate else defaultvalue,
        contrEndDate: if (contr.contrEndDate?) contr.contrEndDate else defaultvalue,
        contrStatus: if (contr.contrStatus?) contr.contrStatus else defaultvalue,
        contrDurMon: if (contr.contrDurMon?) contr.contrDurMon else defaultvalue,
        contrDurDays: if (contr.contrDurDays?) contr.contrDurDays else defaultvalue,
        contrAssignmentId: if (contr.contrAssignmentId?) contr.contrAssignmentId else defaultvalue,
        contrExtension: if ((contr.contrExtension default 0) as Number == 1) true else false,
        contrSecondmentFlag: if ((contr.contrSecondmentFlag default 0) as Number == 1) true else false,
        contrDurYear: if (contr.contrDurYear?) contr.contrDurYear else defaultvalue
    }
    fun phoneLand(phone) = 
    [
        if (not isEmpty(phone.LandlinephoneNumber)) 
        {
            phoneNumber: if (phone.LandlinephoneNumber?) phone.LandlinephoneNumber else defaultvalue,
            phoneIsPrimary: if (phone.LandlinephoneIsPrimary?) phone.LandlinephoneIsPrimary else defaultvalue,
            phoneDeviceType: if (phone.LandlinephoneDeviceType?) phone.LandlinephoneDevice  else defaultvalue,
			phoneType: if(phone.LandlinephoneType?) phone.LandlinephoneType else defaultvalue
        } else null,
        if (not isEmpty(phone.MobilephoneNumber)) 
        {
            phoneNumber: if(phone.MobilephoneNumber?) phone.MobilephoneNumbe else defaultvalue ,
            phoneIsPrimary: if (phone.MobilephoneIsPrimary?) phone.MobilephoneIsPrimary else defaultvalue,
            phoneDeviceType: if (phone.MobilephoneDeviceType?) phone.MobilephoneDeviceType else defaultvalue,
            phoneType: if(phone.MobilephoneType?) phone.MobilephoneType else defaultvalue
        } else null
    ] filter ((phone) -> phone != null)
    fun regionTo(adrs) = {
        addrRegion: if (adrs.addrRegion?) adrs.addrRegion else defaultvalue ,
        addrCountrCode: if(adrs.addrCountrCode?) adrs.addrCountrCode else defaultvalue ,
        addrPostalCode: if (adrs.addrPostalCode?) adrs.addrPostalCode else defaultvalue,
        addrCity: if (adrs.addrCity?) adrs.addrCity else defaultvalue,
        addrLine1: if(adrs.addrLine1?) adrs.addrLine1 else defaultvalue,
        addrPrimary: if(adrs.addrPrimary?) adrs.addrPrimary else defaultvalue,
        addrusageType: if(adrs.addrusageType?) adrs.addrusageType else defaultvalue
    }
    ---
    if (dataDetails != null) { worker: valuesOf(dataDetails groupBy ($.employeeNumber)) map {
        employeeNumber: if($[0].employeeNumber?) $[0].employeeNumber else defaultvalue, 
        personId: if ($[0].personId?) $[0].personId else defaultvalue,
        fullName: if ($[0].fullName?) $[0].fullName else defaultvalue, lastName: if($[0].lastName?) $[0].lastName else defaultvalue,
        firstName: if($[0].firstName?) $[0].firstName else defaultvalue, email: if ($[0].email?) $[0].email else defaultvalue,
        middleName: if ($[0].middleName?) $[0].middleName else defaultvalue,
        userPersonType: if ($[0].userPersonType?) $[0].userPersonType else defaultvalue,
        creationDate: if ($[0].creationDate.timestamp?) $[0].creationDate.timestamp else defaultvalue,
        currentlyActive: if ($[0].currentlyActive?) $[0].currentlyActive else defaultvalue,
        contact: contactFun($[0]),
        worker: workerStr($[0]),
        manager: managStr($[0]),
        supervisor: supStr($[0]),
        position: positionTrs($[0]),
        contracts: $ map (pst, inx) -> contrStr(pst),
        phones: phoneLand($[0]),
        address: regionTo($[0]),
        lastUpdateDate: if ( $[0].lastUpdateDate?) $[0].lastUpdateDate.timestamp else defaultvalue,
        effectiveDate:  if ( $[0].effectiveDate?) $[0].effectiveDate.timestamp else defaultvalue
        
    } }
    else null
})
fun dependencyStr(depend) = ( do {
    fun dependRef(dpd) = {
        relationId: if (dpd.depRelationship?) dpd.depRelationship else defaultvalue , lastUpdated: if (dpd.depLastUpdated?) dpd.depLastUpdated.timestamp else defaultvalue,
        creationDate: if (dpd.depCreated.timestamp?) dpd.depCreated.timestamp else defaultvalue, otherNatioCode: if(dpd.depAdditionalNationality?) dpd.depAdditionalNationality else defaultvalue,
        nationalityCode: if (dpd.depNationality?) dpd.depNationality else defaultvalue , depMiddleName: if (dpd.depMiddleName?) dpd.depMiddleName else defaultvalue,
        dependentId: if(dpd.depId?) dpd.depId else defaultvalue, relationship: if(dpd.depRelationship?) dpd.depRelationship else defaultvalue ,
        dateOfBirth: if(dpd.dateOfBirth?) dpd.dateOfBirth else defaultvalue, depsex: if(dpd.depGender?) dpd.depGender else defaultvalue,
        depLastName: if (dpd.depLastName?) dpd.depLastName else defaultvalue, depFirstName: if(dpd.depFirstName?) dpd.depFirstName else defaultvalue,
        deptitle: if(dpd.deptitle?) dpd.deptitle else defaultvalue, dateOfDivorce: if (dpd.dateOfDivorce?) dpd.dateOfDivorce else defaultvalue,
        deathDate: if (dpd.deathDate?) dpd.deathDate else defaultvalue, dateOfLegalAdoptCustody: if(dpd.dateOfLegalAdoptCustody?) dpd.dateOfLegalAdoptCustody else defaultvalue,
        dateOfMarriage: if (dpd.dateOfMarriage?) dpd.dateOfMarriage else defaultvalue, depFullName: if(dpd.depFullName?) dpd.depFullName else defaultvalue,
        majorOfficeId: if (dpd.majorOfficeId?) dpd.majorOfficeId else defaultvalue
        //depPersonId: if(dpd.depPersonId?) dpd.depPersonId else defaultvalue, employeeNumber: if(dpd.employeeNumber?) dpd.employeeNumber else defaultvalue
    }
    ---
    if (depend != null) { depends: valuesOf(depend groupBy ($.employeeNumber)) map {
        employeeNumber: if ($[0].employeeNumber?) $[0].employeeNumber else defaultvalue, personId: if($[0].personId?) $[0].personId else defaultvalue,
        fullName: if($[0].fullName?) $[0].fullName else defaultvalue, lastName: if($[0].lastName?) $[0].lastName else defaultvalue,
        firstName: if($[0].firstName?) $[0].firstName else defaultvalue, email: if($[0].email?) $[0].email else defaultvalue,
        middleName: if ($[0].middleName?) $[0].middleName else defaultvalue,
        userPersonType: if($[0].userPersonType?) $[0].userPersonType else defaultvalue,
        creationDate: if ($[0].creationDate.timestamp?) $[0].creationDate.timestamp else defaultvalue,
        currentlyActive: if($[0].currentlyActive?) $[0].currentlyActive else defaultvalue,
        dependents: $ map (dpd, ins) -> dependRef(dpd),
        lastUpdateDate: if ( $[0].lastUpdateDate?) $[0].lastUpdateDate.timestamp else defaultvalue,
        effectiveDate:  if ( $[0].effectiveDate?) $[0].effectiveDate.timestamp else defaultvalue
    }}
    else null
})
fun positionObj(posTfs) = ( do {
    fun posTrsOfs(psn) = {
        positionID: if (psn.positionID?) psn.positionID else defaultvalue,
                    primaryPosition: if (psn.primaryPosition?) psn.primaryPosition else defaultvalue,
                    internationalAssignment: if (psn.internationalAssignment?) psn.internationalAssignment else defaultvalue,
                    functionalTitle: if (psn.functionalTitle?) psn.functionalTitle else defaultvalue,
                    workerSubtype: if (psn.workerSubtype?) psn.workerSubtype else defaultvalue,
                    positionTimeType: if (psn.positionTimeType?) psn.positionTimeType else defaultvalue,
                    assignCategory: if (psn.assignCategory?) psn.assignCategory else defaultvalue,
                    jobId: if (psn.jobId?) psn.jobId else defaultvalue,
                    positionStartDate: if (psn.positionStartDate?) psn.positionStartDate else defaultvalue,
                    managerFullName: if (psn.managerFullName?) psn.managerFullName else defaultvalue,
                    supervisorId: if (psn.supervisorId?) psn.supervisorId else defaultvalue,
                    managerLastName: if (psn.managerLastName?) psn.managerLastName else defaultvalue,
                    managerFirstName: if (psn.managerFirstName?) psn.managerFirstName else defaultvalue,
                    managerAssignID: if (psn.managerAssignID?) psn.managerAssignID else defaultvalue,
                    departmentCode: if (psn.departmentCode?) psn.departmentCode else defaultvalue,
                    locationName: if (psn.locationName?) psn.locationName else defaultvalue,
                    departmentName: if (psn.departmentName?) psn.departmentName else defaultvalue,
                    locationId: if (psn.locationId?) psn.locationId else defaultvalue,
                    jobProfileCompGrade: if (psn.jobProfileCompGrade?) psn.jobProfileCompGrade else defaultvalue,
                    managerEmail: if (psn.managerEmail?) psn.managerEmail else defaultvalue,
                    jobProfileName: if (psn.jobProfileName?) psn.jobProfileName else defaultvalue,
                    managerPersonID: if (psn.managerPersonID?) psn.managerPersonID else defaultvalue,
                    assignFteValue: if (psn.assignFteValue?) psn.assignFteValue else defaultvalue,
                    workerCompGrade: if (psn.workerCompGrade?) psn.workerCompGrade else defaultvalue,
                    assignmentNum: if (psn.assignmentNum?) psn.assignmentNum else defaultvalue,
                    stepStartDate: if (psn.stepStartDate?) psn.stepStartDate else defaultvalue,
                    assignType: if (psn.assignType?) psn.assignType else defaultvalue,
                    dutyStationStart: if (psn.dutyStationStart?) psn.dutyStationStart else defaultvalue,
                    emergencyGrade: if (psn.emergencyGrade?) psn.emergencyGrade else defaultvalue,
                    emergencyEvent: if (psn.emergencyEvent?) psn.emergencyEvent else defaultvalue,
                    actualStep: if (psn.actualStep?) psn.actualStep else defaultvalue,
                    employeeNumber: if (psn.employeeNumber?) psn.employeeNumber else defaultvalue,
                    staffNetworkId: if (psn.staffNetworkId?) psn.staffNetworkId else defaultvalue,
                    procurementAccess: if (psn.procurementAccess?) psn.procurementAccess else defaultvalue,
                    personId: if (psn.personId?) psn.personId else defaultvalue,
                    userPersonType: if (psn.userPersonType?) psn.userPersonType else defaultvalue,
                    organizationUni: if (psn.organizationUni?) psn.organizationUni else defaultvalue,
                    orgId: if (psn.orgId?) psn.orgId else defaultvalue,
                    companyCode: if (psn.companyCode?) psn.companyCode else defaultvalue,
                    companyName: if (psn.companyName?) psn.companyName else defaultvalue,
                    majorOffice: if (psn.majorOffice?) psn.majorOffice else defaultvalue,
                    majorOfficeId: if (psn.majorOfficeId?) psn.majorOfficeId else defaultvalue,
                    payrollName: if (psn.payrollName?) psn.payrollName else defaultvalue,
                    payrollID: if (psn.payrollID?) psn.payrollID else defaultvalue,
                    dutyStationName: if (psn.dutyStationName?) psn.dutyStationName else defaultvalue,
                    dutyStation: if (psn.dutyStation?) psn.dutyStation else defaultvalue,
                    dutyStationCode: if (psn.dutyStationCode?) psn.dutyStationCode else defaultvalue,
                    dutyStationCountryCode: if (psn.dutyStationCountryCode?) psn.dutyStationCountryCode else defaultvalue,
                    dutyStationCountryName: if (psn.dutyStationCountryName?) psn.dutyStationCountryName else defaultvalue,
                    primaryDutyStationCountryCode: if (psn.primaryDutyStationCountryCode?) psn.primaryDutyStationCountryCode else defaultvalue,
                    costCenterCode: if (psn.costCenterCode?) psn.costCenterCode else defaultvalue,
                    organizationId: if (psn.organizationId?) psn.organizationId else defaultvalue,
                    orgPath: if (psn.orgPath?) psn.orgPath else defaultvalue,
                    additEndDt: if (psn.additEndDt?) psn.additEndDt else defaultvalue,
                    additCreationDt: if (psn.additCreationDt?) psn.additCreationDt else defaultvalue
    }
    ---
    if (posTfs != null) { posTrs: valuesOf(posTfs groupBy ($.employeeNumber)) map {
        employeeNumber: if ($[0].employeeNumber?) $[0].employeeNumber else defaultvalue,
        personId: if ($[0].personId?) $[0].personId else defaultvalue,
        fullName: if ($[0].fullName?) $[0].fullName else defaultvalue,
        lastName: if ($[0].lastName?) $[0].lastName else defaultvalue,
        firstName: if ($[0].firstName?) $[0].firstName else defaultvalue,
        middleName: if ($[0].middleName?) $[0].middleName else defaultvalue,
        email: if ($[0].email?) $[0].email else defaultvalue,
        userPersonType: if ($[0].userPersonType?) $[0].userPersonType else defaultvalue,
        creationDate: if ($[0].creationDate?) $[0].creationDate.timestamp else defaultvalue,
        currentlyActive: if ($[0].currentlyActive?) $[0].currentlyActive else defaultvalue,
		positions: $ map (pso, ins) -> posTrsOfs(pso),
        lastUpdateDate: if ( $[0].lastUpdateDate?) $[0].lastUpdateDate.timestamp else defaultvalue,
        effectiveDate:  if ( $[0].effectiveDate?) $[0].effectiveDate.timestamp else defaultvalue
    }}
    else null
})
fun dataSpm(dataDetails) = ( do {
    fun contactFun(cont) = {
        title: if (cont.title?) cont.title else defaultvalue
    }
    fun positionTrs(posRef) = {
        dutyStation: if (posRef.dutyStation?) posRef.dutyStation else defaultvalue,
        workPhoneNum: if (posRef.LandlinephoneNumber?) posRef.LandlinephoneNumber else defaultvalue,
        workMobileNum: if (posRef.MobilephoneNumber?) posRef.MobilephoneNumber else defaultvalue,
        companyCode: if (posRef.companyCode?) posRef.companyCode else defaultvalue,
        organizationId: if (posRef.organizationId?) posRef.organizationId else defaultvalue,
        supervisoryOrgName: if (posRef.supervisoryOrgName?) posRef.supervisoryOrgName else defaultvalue,
        jobProfileCompGrade: if (posRef.jobProfileCompGrade?) posRef.jobProfileCompGrade else defaultvalue,
        jobId: if (posRef.jobId?) posRef.jobId else defaultvalue
    }
    fun workerStr(work) = {
        separationDate: if (work.separationDate?) work.separationDate else defaultvalue
    }
    fun contrStr(contr) = {
        contrStartDate: if (contr.contrStartDate?) contr.contrStartDate else defaultvalue,
        contrEndDate: if (contr.contrEndDate?) contr.contrEndDate else defaultvalue
    }
    ---
    if (dataDetails != null) { worker: valuesOf(dataDetails groupBy ($.employeeNumber)) map {
        employeeNumber: if($[0].employeeNumber?) $[0].employeeNumber else defaultvalue, 
        personId: if ($[0].personId?) $[0].personId else defaultvalue,
        fullName: if ($[0].fullName?) $[0].fullName else defaultvalue, lastName: if($[0].lastName?) $[0].lastName else defaultvalue,
        firstName: if($[0].firstName?) $[0].firstName else defaultvalue, email: if ($[0].email?) $[0].email else defaultvalue,
        middleName: if ($[0].middleName?) $[0].middleName else defaultvalue,
        currentlyActive: if ($[0].currentlyActive?) $[0].currentlyActive else defaultvalue,
        contact: contactFun($[0]),
        position: positionTrs($[0]),
        worker: workerStr($[0]),
        contracts: $ map (pst, inx) -> contrStr(pst)
    } }
    else null
})

fun dataWpro(dataDetails) = ( do {
	
    fun positionTrs(posRef) = {
    	dutyStation: if (posRef.dutyStation?) posRef.dutyStation else defaultvalue,
        organizationUni: if (posRef.organizationUni?) posRef.organizationUni else defaultvalue,
        orgPath: if (posRef.orgPath?) posRef.orgPath else defaultvalue,
        costCenterCode: if (posRef.costCenterCode?) posRef.costCenterCode else defaultvalue,
        majorOffice: if (posRef.majorOffice?) posRef.majorOffice else defaultvalue
    }
    fun workerStr(work) = {
        staffNetworkId: if (work.staffNetworkId?) work.staffNetworkId else defaultvalue,
        userPersonType: if (work.userPersonType?) work.userPersonType else defaultvalue,
        managerFullName: if (work.managerFullName?) work.managerFullName else defaultvalue,
        managerEmail: if (work.managerEmail?) work.managerEmail else defaultvalue,
        supervisoryOrgName: if (work.supervisoryOrgName?) work.supervisoryOrgName else defaultvalue,
        supervisorId: if (work.supervisorId?) work.supervisorId else defaultvalue,
        supervisoryOrgCode: if (work.supervisoryOrgCode?) work.supervisoryOrgCode else defaultvalue,
        workerSubtype: if (work.workerSubtype?) work.workerSubtype else defaultvalue
    }
    fun contrStr(contr) = {
    	contrAppointmentType: if (contr.contrAppointmentType?) contr.contrAppointmentType else defaultvalue,
    	contrStartDate: if (contr.contrStartDate?) contr.contrStartDate else defaultvalue,
        contrEndDate: if (contr.contrEndDate?) contr.contrEndDate else defaultvalue
    }
    fun contactFun(cont) = {
        nationalityName: if (cont.nationalityName?) cont.nationalityName else defaultvalue,
        title: if (cont.title?) cont.title else defaultvalue,
        sex: if (cont.sex?) cont.sex else defaultvalue,
        dateOfBirth: if (cont.dateOfBirth?) cont.dateOfBirth else defaultvalue,
        maritalStatus: if (cont.maritalStatus?) cont.maritalStatus else defaultvalue
    }
    ---
    if (dataDetails != null) { worker: valuesOf(dataDetails groupBy ($.employeeNumber)) map {
        employeeNumber: if($[0].employeeNumber?) $[0].employeeNumber else defaultvalue, 
        personId: if ($[0].personId?) $[0].personId else defaultvalue,
        fullName: if ($[0].fullName?) $[0].fullName else defaultvalue, lastName: if($[0].lastName?) $[0].lastName else defaultvalue,
        firstName: if($[0].firstName?) $[0].firstName else defaultvalue, email: if ($[0].email?) $[0].email else defaultvalue,
        middleName: if ($[0].middleName?) $[0].middleName else defaultvalue,
        currentlyActive: if ($[0].currentlyActive?) $[0].currentlyActive else defaultvalue,
        userPersonType: if($[0].userPersonType?) $[0].userPersonType else defaultvalue,
        position: positionTrs($[0]),
        worker: workerStr($[0]),
        contact: contactFun($[0]),
        contracts: $ map (pst, inx) -> contrStr(pst),
        majorOfficeId: if ($[0].majorOfficeId?) $[0].majorOfficeId else defaultvalue
    } }
    else null
})
/*
 * Main transformation based on workerType
 */
---
workerType match {
	case 'ADDRESSES' -> workPoints(workerDataStruct(payload)).staff
    case 'CONTRACTS' -> workPoints(dataCtrStruct(payload)).points
    case 'WORKERDETAILS' -> workPoints(dataWorkerDetails(payload)).worker
    case 'DEPENDENTS' -> workPoints(dependencyStr(payload)).depends
    case 'POSITIONS' -> workPoints(positionObj(payload)).posTrs
    case 'WORKERS' -> workPoints(workersStruct(payload)).conPos
    case 'PHONES' -> workPoints(phoneObjRef(payload)).phone
    case 'SPM' -> workPoints(dataSpm(payload)).worker
    case 'WPRO' -> workPoints(dataWpro(payload)).worker
    else -> {
        "message": "Unknown workerType",
        "workerType": workerType
}}