<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc">

    <xsl:mode streamable="yes"/>

	<xsl:template match="/">
    	<row>
    		<xsl:apply-templates select="/root/env:Envelope/env:Body/wd:Get_References_Response/wd:Response_Data/wd:Reference_ID"/>    
    	</row>
    </xsl:template>

	<xsl:template match="wd:Reference_ID">
		<!--
			Make an in-memory copy of the current streamed wd:Report_Entry element in order to simplify querying the data.  Note that this is less
			efficient than pure streaming of the data but is safe in terms of memory usage since we only have a single row of data in memory
			at any one time
		-->
		
		<xsl:variable name="ReportRow" select="copy-of()"/> 
		<!-- If an XPATH error is shown above, disable XPATH validation at the project or workspace level -->

		<row>
		  <type><xsl:value-of select="$ReportRow/wd:Reference_ID_Data/wd:Reference_ID_Type"/></type>
		  <instance_class><xsl:value-of select="$ReportRow/@wd:Descriptor"/></instance_class>
		  <name><xsl:value-of select="$ReportRow/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor"/></name>
		  <wid><xsl:value-of select="$ReportRow/wd:Reference_ID_Reference/wd:ID[@wd:type='WID']"/></wid>
		  <ref_id><xsl:value-of select="$ReportRow/wd:Reference_ID_Data/wd:ID"/></ref_id>
		</row>
	</xsl:template>
</xsl:stylesheet>