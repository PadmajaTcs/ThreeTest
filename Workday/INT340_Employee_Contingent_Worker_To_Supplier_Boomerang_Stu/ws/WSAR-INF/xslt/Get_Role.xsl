<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"    
    xmlns:ssk="urn:com.workday.custom.ssk.common" 
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" exclude-result-prefixes="#all"
    version="3.0">
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:template match="env:Envelope/env:Body">
        <root>                        
            <xsl:variable name="effective.date" select="wd:Get_Role_Assignments_For_Role_Assigners_Response/wd:Response_Data/wd:Role_Assigner/wd:Role_Assigner_Data/@wd:Effective_Date"/>
            <xsl:variable name="manager.position.id" select="wd:Get_Role_Assignments_For_Role_Assigners_Response/wd:Response_Data/wd:Role_Assigner/wd:Role_Assigner_Data/wd:Role_Assignment_Data/wd:Role_Assignee_Reference/wd:ID[@wd:type='Position_ID']"/>
                        
            <effective.date><xsl:value-of select="$effective.date"/></effective.date>
            <manager.position.id><xsl:value-of select="$manager.position.id"/></manager.position.id>
        </root>
    </xsl:template>
</xsl:stylesheet>
