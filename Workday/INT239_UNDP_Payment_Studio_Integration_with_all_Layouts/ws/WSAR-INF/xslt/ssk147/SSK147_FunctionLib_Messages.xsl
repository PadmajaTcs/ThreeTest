<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:ssk="urn:com.workday.custom.ssk.common" 
    exclude-result-prefixes="xsd ssk wd"
    version="3.0">
    
	<xsl:variable name="flexLogSeparator" as="xsd:string" select="'&lt;ssk:fl&gt;'"/>
	<xsl:variable name="flexLogEmptyField" as="xsd:string" select="'&lt;ssk:nil&gt;'"/>
	
	<xsl:function name="ssk:getLogValue" as="xsd:string">
    	<xsl:param name="v" as="item()?"/>
    	
    	<xsl:sequence select="if (empty($v) or not(exists($v)) or $v = '') then $flexLogEmptyField else if ($v instance of xsd:string) then $v else if ($v instance of node()) then $v/xsd:string(.) else xsd:string($v)"/>
    </xsl:function>

	<xsl:function name="ssk:getIdForColumnExcludeWID" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		
		<xsl:sequence select="let $id := $referenceObject/wd:ID[@wd:type!='WID'][last()] 
			return if (empty($id)) 
				then $flexLogEmptyField 
				else $id/xsd:string(.)"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdForColumn" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		<xsl:param name="idType" as="xsd:string"/>
		
		<xsl:sequence select="let $id := $referenceObject/wd:ID[@wd:type=$idType][last()] 
			return if (empty($id)) 
				then $flexLogEmptyField 
				else $id/xsd:string(.)"/>
	</xsl:function>

	<!-- 
	This function option assumes that all messages will be written to a single FlexLog, and 
	that the FlexLog name is provided in the inLogTargetForDataMessages SSK component input parameter
	 -->	
    <xsl:function name="ssk:flexLog" as="item()*">
    	<xsl:param name="severity" as="xsd:string"/>
    	<xsl:param name="values" as="xsd:string*"/>
		
		<xsl:message select="concat(
				current-dateTime(), 
				$flexLogSeparator,
				$severity, 
				$flexLogSeparator,
				string-join($values, $flexLogSeparator)
			)"/>
    </xsl:function>
	
	<!-- 
	This function option assumes that messages can be written to different FlexLogs, not necessarily all to the same one. 
	Therefore, the FlexLog name is provided as an argument to the function parameters.  
	 -->	
    <xsl:function name="ssk:flexLog" as="item()*">
    	<xsl:param name="log" as="xsd:string"/>
    	<xsl:param name="severity" as="xsd:string"/>
    	<xsl:param name="values" as="xsd:string*"/>
		
		<xsl:message select="concat(
				$log,
				$flexLogSeparator,
				current-dateTime(), 
				$flexLogSeparator,
				$severity, 
				$flexLogSeparator,
				string-join($values, $flexLogSeparator)
			)"/>
    </xsl:function>

	<!-- 
	This function option assumes that messages can be written to different FlexLogs, not necessarily all to the same one. 
	Therefore, the FlexLog name is provided as an argument to the function parameters.  
	 -->	
	<xsl:function name="ssk:flexLogMessageBuilder" as="xsd:string">
		<xsl:param name="log" as="xsd:string"/>
		<xsl:param name="severity" as="xsd:string"/>
		<xsl:param name="values" as="item()*"/>
		
		<xsl:sequence select="concat(
			$log,
			$flexLogSeparator,
			current-dateTime(), 
			$flexLogSeparator,
			$severity, 
			fold-right($values, '', function($next, $accum){concat($flexLogSeparator, ssk:getLogValue($next), $accum)})
			)"/>
	</xsl:function>
</xsl:stylesheet>
