<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:param name="isu.password" select="''"/>

    
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode streamable="no" name="in-memory"/>
    <xsl:mode streamable="yes" on-no-match="shallow-copy" name="copy"/>
    
    <xsl:output indent="yes"/>
    
    <xsl:key name="existing.isus" match="ISU" use="Name"></xsl:key>
    
    <xsl:template match="root">
      
         <xsl:apply-templates>
            <xsl:with-param name="existing" as="node()" select="snapshot(Existing)" tunnel="yes"/>
        </xsl:apply-templates>
        
    </xsl:template>
    
    <xsl:template match="wd:root">
        <wd:root>
            <xsl:copy-of select="@*"/>
            <xsl:apply-templates/>
        </wd:root>
    </xsl:template>    
    
    <xsl:template match="wd:Integration_System_User_DataXX">
           <xsl:apply-templates select="copy-of()" mode="in-memory"/>
    </xsl:template>
    
    <xsl:template match="wd:Integration_System_User_Data">
        <xsl:param name="existing" as="node()" tunnel="yes"/>
        
        <xsl:variable name="lookup" select="key('existing.isus',wd:User_Name,$existing)"/>
        
    <!--    <XXX>
            <User><xsl:value-of select="wd:User_Name"/></User>
            <key><xsl:copy-of select="$lookup"/></key>
            <zz><xsl:copy-of select="$lookup/Name"/></zz>
        </XXX>-->
        
        <!--<xsl:copy-of select="copy-of()[$existing[ISU=wd:User_Name]]"/>-->
        <xsl:choose>
            <xsl:when test="$lookup/Name">
                <xsl:message select="concat($lookup/Name, ' already exists and has not been procesed.')"/>
            </xsl:when>
            <xsl:when test="wd:Integration_System_Reference/wd:ID='DUMMY'">
                <xsl:message select="concat('WARN Check that ',wd:User_Name,' exists. On the source target the ISU is not associated with an integration and cannot be automatically created.')"/>
            </xsl:when>
            <xsl:otherwise>
                <!--<xsl:copy-of select="."/> -->
                <wd:Integration_System_User_Data>
                <xsl:apply-templates mode="copy"/>
                </wd:Integration_System_User_Data>
            </xsl:otherwise>
        </xsl:choose>
       
        
    </xsl:template>
    
    <xsl:template match="wd:Password" mode="copy">
        <wd:Password>
        <xsl:value-of select="if (string-length($isu.password)>0) then $isu.password else ."/>
        </wd:Password>
    </xsl:template>
    
    
    <xsl:template match="wd:Web_Service_Security_Configuration_Data" mode="copy">
    <!-- Ignore this section as API seems to have an issue with importing the keys -->
    </xsl:template>
    
</xsl:stylesheet>