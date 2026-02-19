<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:ssk="urn:com.workday.custom.ssk.common" 
    xmlns:this="localhost"
    exclude-result-prefixes="xsd wd ssk this"
    version="3.0">
    
    <!-- shadow of ssk:getIdForColumnExcludeWID in WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl to simplify xsl:include and resolvability -->
    <xsl:function name="this:aunitHelperGetIdForColumnExcludeWID" as="xsd:string">
        <xsl:param name="referenceObject" as="node()?"/>
        <xsl:param name="emptyValue" as="xsd:string?"/>
        
        <xsl:sequence select="let $id := $referenceObject/wd:ID[@wd:type!='WID'][last()] 
            return if (empty($id)) 
            then if (empty($emptyValue)) then '' else $emptyValue 
            else $id/xsd:string(.)"/>
    </xsl:function>
    
    <!-- shadow of ssk:getIdForColumn in WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl to simplify xsl:include and resolvability -->
    <xsl:function name="this:aunitHelperGetIdForColumn" as="xsd:string">
        <xsl:param name="referenceObject" as="node()?"/>
        <xsl:param name="idType" as="xsd:string"/>
        <xsl:param name="emptyValue" as="xsd:string?"/>
        
        <xsl:sequence select="let $id := $referenceObject/wd:ID[@wd:type=$idType][last()] 
            return if (empty($id)) 
            then if (empty($emptyValue)) then '' else $emptyValue 
            else $id/xsd:string(.)"/>
    </xsl:function>
    
    <xsl:function name="this:getLogValue" as="item()">
        <xsl:param name="dataValue" as="item()?"/>
        <xsl:param name="emptyValue" as="xsd:string"/>
        
        <xsl:value-of select="if (empty($dataValue) or not(exists($dataValue)) or $dataValue = '') then $emptyValue else $dataValue"/>
    </xsl:function>
    
    <xsl:function name="this:customFlexLogFunction">
        <xsl:param name="isSuccess" as="xsd:boolean"/>
        <xsl:param name="importRequest" as="xsd:string"/>
        <xsl:param name="logName" as="xsd:string"/>
        <xsl:param name="importProcessWID" as="xsd:string"/>
        <xsl:param name="lineNumber" as="xsd:string?"/>
        <xsl:param name="importProcessMessage" as="item()?"/>
        <xsl:param name="summaryRecords" as="item()*"/>
        <xsl:param name="requestRecord" as="item()?"/>
        <xsl:param name="emptyValue" as="xsd:string"/>
        <xsl:param name="flexLogBuilderFunction" as="function(xsd:string, xsd:string, item()*) as xsd:string"/>
        
        <xsl:choose>
            <xsl:when test="$isSuccess and $importRequest = 'Import_Eligible_Earnings_Override_Request' and $logName = 'log2'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        'info',
                        (
                            concat($importRequest, ' Success'),
                            $lineNumber,
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Amount, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$isSuccess and $importRequest = 'Import_Eligible_Earnings_Override_Request' and $logName = 'Import_Eligible_Earnings_Override_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        'info',
                        (
                            concat($importRequest, ' Success'),
                            $lineNumber,
                            this:getLogValue($summaryRecords/wd:Eligible_Earnings_Override_Period_Reference/wd:ID[@wd:type='Eligible_Earnings_Period_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Amount, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$isSuccess and $importRequest = 'Import_Reported_Time_Blocks_Request' and $logName = 'Import_Reported_Time_Blocks_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        'info',
                        (
                            concat($importRequest, ' Success'),
                            $lineNumber,
                            this:getLogValue($requestRecord/wd:ID, $emptyValue),
                            this:getLogValue($requestRecord/wd:Worker_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Time_Entry_Code_Reference/wd:ID[@wd:type='Time_Code_Reference_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Date, $emptyValue),
                            this:getLogValue($requestRecord/wd:Quantity, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$isSuccess and $importRequest = 'Import_Eligible_Earnings_Override_Request' and $logName = 'flexlog'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        'info',
                        (
                            concat($importRequest, ' Success'),
                            'No errors reported',
                            $importProcessWID, 
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="not($isSuccess) and $importRequest = 'Import_Eligible_Earnings_Override_Request' and $logName = 'log2'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary,
                            $lineNumber,
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Amount, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="not($isSuccess) and $importRequest = 'Import_Eligible_Earnings_Override_Request' and $logName = 'Import_Eligible_Earnings_Override_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary,
                            $lineNumber,
                            this:getLogValue($summaryRecords/wd:Eligible_Earnings_Override_Period_Reference/wd:ID[@wd:type='Eligible_Earnings_Period_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Eligible_Earnings_Data/wd:Amount, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="not($isSuccess) and $importRequest = 'Import_Reported_Time_Blocks_Request' and $logName = 'Import_Reported_Time_Blocks_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary,
                            $lineNumber,
                            this:getLogValue($requestRecord/wd:ID, $emptyValue),
                            this:getLogValue($requestRecord/wd:Worker_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Time_Entry_Code_Reference/wd:ID[@wd:type='Time_Code_Reference_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Date, $emptyValue),
                            this:getLogValue($requestRecord/wd:Quantity, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="not($isSuccess) and $importRequest = 'Import_Eligible_Earnings_Override_Request' and $logName = 'flexlog'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, ' Error'),
                            $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary,
                            $importProcessWID, 
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$isSuccess and $importRequest = 'Import_Payroll_Input_Request' and $logName = 'log2'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        'info',
                        (
                            concat($importRequest, ' Success'),
                            $lineNumber,
                            this:getLogValue($requestRecord/wd:Worker_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Amount, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$isSuccess and $importRequest = 'Import_Payroll_Input_Request' and $logName = 'Import_Payroll_Input_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        'info',
                        (
                            concat($importRequest, ' Success'),
                            $lineNumber,
                            this:getLogValue($summaryRecords/wd:Default_Batch_ID, $emptyValue),
                            this:getLogValue($requestRecord/wd:Worker_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Amount, $emptyValue),
                            this:getLogValue($requestRecord/wd:Start_Date, $emptyValue),
                            this:getLogValue($requestRecord/wd:End_Date, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$isSuccess and $importRequest = 'Import_Payroll_Input_Request' and $logName = 'flexlog'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        'info',
                        (
                            concat($importRequest, ' Success'),
                            'No errors reported',
                            $importProcessWID, 
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="not($isSuccess) and $importRequest = 'Import_Payroll_Input_Request' and $logName = 'log2'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary,
                            $lineNumber,
                            this:getLogValue($requestRecord/wd:Worker_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Amount, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="not($isSuccess) and $importRequest = 'Import_Payroll_Input_Request' and $logName = 'Import_Payroll_Input_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary,
                            $lineNumber,
                            this:getLogValue($summaryRecords/wd:Default_Batch_ID, $emptyValue),
                            this:getLogValue($requestRecord/wd:Worker_Reference/wd:ID[@wd:type='Employee_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Position_Reference/wd:ID[@wd:type='Position_ID'], $emptyValue),
                            this:getLogValue($requestRecord/wd:Amount, $emptyValue),
                            this:getLogValue($requestRecord/wd:Start_Date, $emptyValue),
                            this:getLogValue($requestRecord/wd:End_Date, $emptyValue)
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="not($isSuccess) and $importRequest = 'Import_Payroll_Input_Request' and $logName = 'flexlog'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, ' Error'),
                            $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary,
                            $importProcessWID, 
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Accounting_Journal_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            this:getLogValue($summaryRecords/wd:Import_Accounting_Journal_Request/@wd:Add_Only, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Accounting_Journal_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Company_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Ledger_Account_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Reported_Time_Blocks_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Worker_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Payroll_Off-cycle_Payment_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Employee_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Ad_hoc_Bank_Transaction_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            this:getLogValue($summaryRecords/wd:Import_Ad_hoc_Bank_Transaction_Request/@wd:Add_Only, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Ad_hoc_Bank_Transaction_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Company_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Ledger_Account_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Time_Clock_Events_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Clock_Event_Type_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Time_Off_Request_Event_Batch_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Worker_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Request_Compensation_Change_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Request_Compensation_Change_Data/wd:Employee_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Request_One-Time_Payment_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:One-Time_Payment_Data/wd:Employee_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_External_Payroll_Result_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:Batch_ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Worker_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Change_Work_Contact_Information_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Change_Work_Contact_Information_Data/wd:Person_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Request_Leave_of_Absence_Events_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Worker_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Employee_Awards_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Compensation_Review_Event_Reference, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Employee_Award_Identification/wd:Employee_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Hire_Employee_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported'
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Hire_Employee_Data/wd:Applicant_Reference | $requestRecord/wd:Hire_Employee_Data/wd:Former_Worker_Reference | $requestRecord/wd:Hire_Employee_Data/wd:Student_Reference | $requestRecord/wd:Hire_Employee_Data/wd:Academic_Affiliate_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Request_Return_from_Leave_Batch_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Worker_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Change_Home_Contact_Information_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Change_Home_Contact_Information_Data/wd:Person_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Change_Job_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Change_Job_Data/wd:Worker_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Contract_Contingent_Worker_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Contract_Contingent_Worker_Data/wd:Applicant_Reference | $requestRecord/wd:Contract_Contingent_Worker_Data/wd:Former_Worker_Reference | $requestRecord/wd:Contract_Contingent_Worker_Data/wd:Student_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Person_Photo_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Person_Photo_Data/wd:Person_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Change_Organization_Assignment_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Change_Organization_Assignments_Data/wd:Position_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Currency_Conversion_Rates_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Cross_Rates_Anchor_Currency_Reference, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Target_Currency_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Supplier_Invoice_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            this:getLogValue($summaryRecords/wd:Import_Supplier_Invoice_Request/@wd:Add_Only, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Supplier_Invoice_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Company_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Purchase_Item_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Budget_High_Volume_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Budget_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Budget_Structure_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Company_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_External_Student_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Academic_Unit_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Bank_Statement_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            this:getLogValue($summaryRecords/wd:Import_Bank_Statement_Request/@wd:Add_Only, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Bank_Statement_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Bank_Account_Reference, $emptyValue),
                            this:getLogValue($requestRecord/wd:Transaction_Date, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Ad_Hoc_Schedules_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Employee_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_External_Payroll_Document_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:Batch_ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Worker_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Customer_Invoice_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            this:getLogValue($summaryRecords/wd:Import_Customer_Invoice_Request/@wd:Add_Only, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Customer_Invoice_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Company_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Sales_Item_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_External_Payroll_Input_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:Default_Batch_ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Payee_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Student_Applications_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Student_Application_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Taxable_Document_Tax_Details_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Taxable_Document_Reference, $emptyValue),
                            this:getLogValue($summaryRecords/wd:Submit, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Tax_Code_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Education_Test_Result_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Student_and_Universal_ID_Data/*[last()], $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_External_Student_Transcript_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:External_Student_Transcript_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Budget_Amendment_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Budget_Amendment_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Company_Or_Company_Hierarchy_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Ledger_Account_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Charge_for_Student_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:getLogValue($requestRecord/*/wd:Due_Date, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Employee_Reviews_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Worker_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Total_Financial_Assistance_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Institutional_Academic_Unit_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                    "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Statistic_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:Add_Only, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Statistic_Definition_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Student_Housing_Assignment_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Location_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Resource_Forecast_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            this:getLogValue($summaryRecords/wd:Resource_Forecast_Data/@wd:Replace_All, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Resource_Forecast_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Project_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Project_Resource_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_External_Award_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Student_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Student_Application_Admission_Decision_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Student_Application_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Student_Application_GPA_Assignment_Values_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Student_Application_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Learning_Enrollment_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Learning_Enrollment_Data/wd:Learning_Content_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Maintain_Payroll_Reporting_Codes_for_Worker_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            $emptyValue,
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Employee_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Universal_Identifier_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Universal_Identifier_Data/wd:Person_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Eligible_Earnings_Override_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Eligible_Earnings_Override_Period_Reference, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Eligible_Earnings_Data/wd:Employee_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Import_Payroll_Input_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:getLogValue($summaryRecords/wd:Default_Batch_ID, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Worker_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Credit_Card_Header__HV__Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            this:getLogValue($summaryRecords/wd:Credit_Card_Header__HV__Request/@wd:Add_Only, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Card_Holder_Listing_File_Reference, $emptyValue),
                            this:getLogValue($summaryRecords/wd:Card_Holder_Listing_File_Date, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Corporate_Credit_Card_Account_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Credit_Card_Transaction_Header__HV__Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            this:getLogValue($summaryRecords/wd:Credit_Card_Transaction_Header__HV__Request/@wd:Add_Only, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Expense_Credit_Card_Transaction_File_Reference, $emptyValue),
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Credit_Card_Type_Reference, $emptyValue),
                            this:getLogValue($requestRecord/wd:Transaction_Number, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:when test="$logName = 'regression' and $importRequest = 'Supplier_Item_Price_Update_Request'">
                <xsl:message select="
                    $flexLogBuilderFunction(
                        $logName,
                        if ($isSuccess) then 'info' else $importProcessMessage/wd:Import_Process_Message_Data/wd:Severity/xsd:string(.),
                        (
                            concat($importRequest, if ($isSuccess) then ' Success' else ' Error'),
                            if ($isSuccess) 
                                then 'No Errors were reported' 
                                else $importProcessMessage/wd:Import_Process_Message_Data/wd:Message_Summary/xsd:string(.),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($summaryRecords/wd:Supplier_Reference, $emptyValue),
                            $emptyValue,
                            this:aunitHelperGetIdForColumnExcludeWID($requestRecord/wd:Supplier_Reference, $emptyValue),
                            $lineNumber
                        )
                    )
                "/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:message select="'Unmatched Choose-When Condition Exception'"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>
</xsl:stylesheet>
