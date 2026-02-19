<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:output indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
    <xsl:template match="/">
        <root>
            <xsl:apply-templates/>
        </root>
    </xsl:template>
    
    <xsl:template match="wd:Domain_Security_Policy_Data">
        <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Domain_Security_Policy_Data" mode="in-memory">
        <row>
            <name><xsl:value-of select="wd:Domain_Name"/></name>
            <permission/>
            <group/>
           <!-- <subdomain/>
            <permission/>
            <group/>-->
        </row>
        <xsl:for-each select="wd:Security_Policy_Permission_Data">
            <row>
                <name/>
                <permission><xsl:value-of select="wd:Security_Operation_Reference/@wd:Descriptor"/></permission>
                <group/>
              <!--  <subdomain/>
                <permission/>
                <group/>-->
            </row>
            <xsl:for-each select="wd:Security_Group_Reference">
                <row>
                    <name></name>
                    <permission/>
                    <group><xsl:value-of select="@wd:Descriptor"/></group>
                 <!--   <subdomain/>
                    <permission/>
                    <group/>-->
                </row>
            </xsl:for-each>
        </xsl:for-each>
        <xsl:for-each select="wd:Security_Subpolicy_Data[wd:Security_Subpolicy_Permission_Data]">
            <row>
           
                <name><xsl:value-of select="wd:Domain_Name"/></name>
                <permission/>
                <group/>
            </row>
            <xsl:for-each select="wd:Security_Subpolicy_Permission_Data">
                <row>
                    <name/>
                    <permission><xsl:value-of select="wd:Security_Operation_Reference/@wd:Descriptor"/></permission>
                    <group/>
                </row>
                <xsl:for-each select="wd:Security_Group_Reference">
                    <row>
                        <name></name>
                        <permission/>
                        <group><xsl:value-of select="@wd:Descriptor"/></group>
                    </row>
                </xsl:for-each>
            </xsl:for-each>
          
        </xsl:for-each>
    </xsl:template>
    
  
    
</xsl:stylesheet>