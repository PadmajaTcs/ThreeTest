<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    exclude-result-prefixes="xs env"
    version="3.0">
    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip" name="in-memory"/>

    <xsl:output indent="yes"/>
    
    <xsl:template match="/">
        <root>
           <!-- <xsl:copy-of select="wd:Integration_System_Data[wd:Integration_Template_Reference/wd:ID[@wd:type='Integration_Template_Name']!='Enterprise Interface Builder']"/>
            <EIBS>
                <xsl:apply-templates select="wd:Integration_System_Data[wd:Integration_Template_Reference/wd:ID[@wd:type='Integration_Template_Name']='Enterprise Interface Builder']"/>
            </EIBS>-->
            <xsl:apply-templates/>
        </root>
    </xsl:template>
    
    <xsl:template match="root">
        <xsl:copy-of select="wd:Response_Data/wd:Integration_System/wd:Integration_System_Data[wd:Integration_Template_Reference/wd:ID[@wd:type='Integration_Template_Name']!='Enterprise Interface Builder']"/>
        <wd:Get_EIB_Definitions_Request xmlns:wd="urn:com.workday/bsvc">
            <wd:Request_References>
            <xsl:for-each select="wd:Response_Data/wd:Integration_System[wd:Integration_System_Data/wd:Integration_Template_Reference/wd:ID[@wd:type='Integration_Template_Name']='Enterprise Interface Builder']">
                <wd:Integration_System_Reference>
                    <wd:ID wd:type='Integration_System_ID'>
                        <xsl:value-of select="wd:Integration_System_Reference/wd:ID[@wd:type='Integration_System_ID']"/>
                    </wd:ID>
                    
                </wd:Integration_System_Reference>
            </xsl:for-each>
            </wd:Request_References>
        </wd:Get_EIB_Definitions_Request>
    </xsl:template>
  
    
    <xsl:template match="wd:Integration_System_DataXXX[wd:Integration_Template_Reference/wd:ID[@wd:type='Integration_Template_Name']!='Enterprise Interface Builder']" mode="in-memory">
        <xsl:copy-of select="."/>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_DataXX[wd:Integration_Template_Reference/wd:ID[@wd:type='Integration_Template_Name']='Enterprise Interface Builder']" mode="in-memory">
     <!--
                <wd:Get_EIB_Definitions_Request xmlns:wd="urn:com.workday/bsvc">
                    <wd:Request_References>
         -->          
<EIB>
                        <wd:Integration_System_Reference >
                            <wd:ID wd:type="WID"><xsl:value-of select="wd:Integration_System_ID"/></wd:ID>
                        </wd:Integration_System_Reference>
</EIB>
            <!--        </wd:Request_References>
                </wd:Get_EIB_Definitions_Request>
     -->
    </xsl:template>
    
</xsl:stylesheet>