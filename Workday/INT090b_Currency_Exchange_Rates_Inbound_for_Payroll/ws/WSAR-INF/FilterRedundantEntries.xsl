<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:jt="http://saxon.sf.net/java-type" 
    xmlns:set="java:java.util.Set"
    xmlns:map="java:java.util.Map"
    xmlns:ctx="java:com.capeclear.mediation.MediationContext"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
    xmlns:tdf="urn:com.workday/tdf"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    exclude-result-prefixes="jt ctx tube tdf set env map env">

    <xsl:mode name="default" streamable="yes" on-no-match="deep-skip"/> 
    <xsl:mode name="copy" streamable="no" on-no-match="shallow-skip"/>
	<xsl:mode streamable="yes" on-no-match="deep-skip"/>
	
	<xsl:param name="p.date.set" as="jt:java.util.Set"/>
	<xsl:param name="p.row.id.map" as="jt:java.util.Map"/>
	
	<!-- xsl:template match="env:Envelope">
	  <xsl:apply-templates select="env:Body"/>
	</xsl:template>
	<xsl:template match="env:Body">
	   <xsl:apply-templates select="wd:Get_Advanced_Lookup_Tables_Response"/>
	</xsl:template -->
	
	<xsl:template match="wd:Get_Advanced_Lookup_Tables_Response">		 
	   <xsl:apply-templates select="wd:Response_Data"/>	
	</xsl:template>

	<xsl:template match="wd:Response_Data">		 
	   <xsl:apply-templates select="wd:Advanced_Lookup_Table"/>	
	</xsl:template>

	<xsl:template match="wd:Advanced_Lookup_Table">		 
	   <xsl:apply-templates select="wd:Advanced_Lookup_Table_Data"/>	
	</xsl:template>

	<xsl:template match="wd:Advanced_Lookup_Table_Data">
		<wd:Snapshots_In_Use>
		   <xsl:apply-templates select="wd:Snapshot_Data"/>
		</wd:Snapshots_In_Use>
	</xsl:template>
	
	<xsl:template match="wd:Snapshot_Data">
	    <xsl:variable name="context" select="tube:getCurrentMediationContext()"/>
        <xsl:variable name="setty" select="ctx:getProperty($context, 'p.date.set')" as="jt:java.util.Set"/>  
        <xsl:variable name="mappy" select="ctx:getProperty($context, 'p.row.id.map')" as="jt:java.util.Map"/>      
		<xsl:variable name="snap">
			<xsl:copy-of select="*"/>
		</xsl:variable>
		<xsl:if test="set:contains($setty,string($snap/wd:Effective_Date/text()))"> 
		   <xsl:variable name="effDt" select="$snap/wd:Effective_Date/text()"/>
		   <wd:Snapshot_Data>
		        <wd:Effective_Date><xsl:value-of select="$effDt"/></wd:Effective_Date>
		        <xsl:for-each select="$snap/wd:Row_Data">
		        <wd:Row_Data>
		             <wd:EffDt><xsl:value-of select="$effDt"/></wd:EffDt>
	                 <xsl:value-of select="map:put($mappy, concat(wd:Numeric_Search_Value, '_', ../wd:Effective_Date/text()), string(wd:Lookup_Table_Row_Instance))"/>
	                 <xsl:copy-of select="*"/>
	                 <wd:Report_Field_Search_Value_Display_Name_-_Read_Only>Conversion Rate</wd:Report_Field_Search_Value_Display_Name_-_Read_Only>
	            </wd:Row_Data>
		        </xsl:for-each>
		   </wd:Snapshot_Data>
		</xsl:if>
	</xsl:template>	
	
</xsl:stylesheet>