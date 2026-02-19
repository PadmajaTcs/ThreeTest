<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
	xmlns:ctx="java:com.capeclear.mediation.MediationContext"
	xmlns:fl="java:com.workday.custom.intIcscAllowances.ssk147.FlexLogBean" 
	xmlns:cl="java:com.workday.custom.intIcscAllowances.ssk112.CloudLogEntry" 
	xmlns:ssk="urn:com.workday.custom.ssk.common" 
    exclude-result-prefixes="xsd tube ctx fl cl ssk"
    version="3.0">
    
    <xsl:param name="sskFlexLog" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskFlexLog')"/>
    
    <xsl:function name="ssk:getLogValue" as="xsd:string">
        <xsl:param name="v" as="item()?"/>
        
        <xsl:sequence select="if (empty($v)) then '' else if ($v instance of xsd:string) then $v else if ($v instance of node()) then $v/xsd:string(.) else xsd:string($v)"/>
    </xsl:function>
    
    <xsl:function name="ssk:flexLog" as="item()*">
    	<xsl:param name="log" as="xsd:string"/>
    	<xsl:param name="severity" as="xsd:string"/>
    	<xsl:param name="values" as="xsd:string*"/>
    	
    	<!-- Attempt to write the entry DIRECTLY to the log via extension.  If an error occurs, it will be returned to the variable. -->
    	<xsl:variable name="flexLogError" as="xsd:string?" select="fl:writeLogEntryFromXsltExtension($sskFlexLog, $log, $severity, $values)"/>

    	<xsl:if test="not(empty($flexLogError))">
    		<xsl:message select="cl:createMessage('error', 'FlexLog Entry Error', $flexLogError)"/>
    	</xsl:if>
    </xsl:function>
</xsl:stylesheet>
