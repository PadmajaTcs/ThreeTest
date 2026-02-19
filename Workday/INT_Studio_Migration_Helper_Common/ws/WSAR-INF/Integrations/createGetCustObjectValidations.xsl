<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="/">
        <root>
            <xsl:apply-templates/>
        </root>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Object_Data | wd:Custom_Object">
        <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Custom_Object_Data | wd:Custom_Object" mode="in-memory">
        <wd:Get_Custom_Object_Validations_for_OX_Request>
            <wd:Request_Criteria>
                <wd:Owning_Class_Reference>
                    <wd:ID wd:type="WID"><xsl:value-of select="wd:Owning_Instance_Reference/wd:ID"/></wd:ID>
                </wd:Owning_Class_Reference>
                <wd:Custom_Object_Alias><xsl:value-of select="wd:Custom_Object_Alias"/></wd:Custom_Object_Alias>
            </wd:Request_Criteria>
             
        </wd:Get_Custom_Object_Validations_for_OX_Request>
    </xsl:template>
    
</xsl:stylesheet>