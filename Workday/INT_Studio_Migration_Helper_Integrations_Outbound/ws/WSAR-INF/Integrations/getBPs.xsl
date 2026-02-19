<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="in-memory" on-no-match="deep-skip"/>
    
    <xsl:variable name="already.called" select="document('mctx:vars/int.sys')"/>
    <xsl:variable name="already.called.x">
        <AlreadyCalled>
            <wd:Integration_System_Reference xmlns:wd="urn:com.workday/bsvc">
                <wd:ID wd:type="WID">37d994614f57012b08d5731cda124e1e</wd:ID>
            </wd:Integration_System_Reference>
        </AlreadyCalled>
    </xsl:variable>
    
    <xsl:template match="/">
    <root>
        <xsl:apply-templates/>
    </root>
   <!--
        <wd:Get_Business_Process_Definitions_Request>
            <wd:Request_Criteria>
                   <xsl:apply-templates/>
            </wd:Request_Criteria>
            <wd:Response_Group>
                <wd:Include_Reference>1</wd:Include_Reference>
                <wd:Include_Business_Process_Definition_Data>1</wd:Include_Business_Process_Definition_Data>
            </wd:Response_Group>
        </wd:Get_Business_Process_Definitions_Request>
 -->
    </xsl:template>
    
      
    <xsl:template match="wd:Integration_Background_Process_Data/wd:Integration_System_Reference">
        <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_Reference" mode="in-memory">
    <xsl:variable name="ref.id" select="wd:ID[@wd:type='Integration_System_ID']"/>
    <xsl:if test="$ref.id and not($already.called/wd:Request_Criteria/wd:Integration_System_Reference[wd:ID[@wd:type='Integration_System_ID']=$ref.id])">
        <wd:Get_Business_Process_Definitions_Request>
            <wd:Request_Criteria>
        <wd:Integration_System_Reference>
            <wd:ID wd:type="Integration_System_ID"><xsl:value-of select="wd:ID[@wd:type='Integration_System_ID']"/></wd:ID>
        </wd:Integration_System_Reference>
            </wd:Request_Criteria>
            <wd:Response_Group>
                <wd:Include_Reference>1</wd:Include_Reference>
                <wd:Include_Business_Process_Definition_Data>1</wd:Include_Business_Process_Definition_Data>
            </wd:Response_Group>
        </wd:Get_Business_Process_Definitions_Request>
        </xsl:if>
    </xsl:template>
    
</xsl:stylesheet>