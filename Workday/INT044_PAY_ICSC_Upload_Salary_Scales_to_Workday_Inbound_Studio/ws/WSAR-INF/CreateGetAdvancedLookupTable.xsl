<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:ws="urn:com.workday/workersync"
    xmlns:meta="metadata" xmlns:ns0="http://ICSC/textschema/"
    xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs" version="3.0">
    
    <xsl:output indent="no"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:param name="att.api.version"/>
   
    <xsl:template match="File">
        
        
        
        <wd:Get_Advanced_Lookup_Tables_Request xmlns:wd="urn:com.workday/bsvc" wd:version="{$att.api.version}">
	<wd:Request_References>
			<xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
	</wd:Request_References>
	<wd:Response_Group>
		<wd:Include_Reference>true</wd:Include_Reference>
	</wd:Response_Group>
</wd:Get_Advanced_Lookup_Tables_Request>
        
    </xsl:template>
    
    
   
    
    <xsl:template match="Input_File/Advanced_Lookup_Table" mode="in-memory">
        
        
        <wd:Advanced_Lookup_Table_Reference>
			<wd:ID wd:type="Advanced_Lookup_Table_ID">
				<xsl:value-of select="."/>
			</wd:ID>
		</wd:Advanced_Lookup_Table_Reference>
        
    </xsl:template>
    
    
</xsl:stylesheet>
