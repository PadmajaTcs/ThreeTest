<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs" version="3.0" expand-text="yes">
    
    <xsl:output indent="yes"/>
    <xsl:mode streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="AdvancedLookupTable" streamable="no" on-no-match="shallow-copy"/>
    <xsl:mode name="SnapshotData" streamable="no" on-no-match="shallow-copy"/>
    
    <xsl:variable name="Update" select="Results/Update"/>
    
    <xsl:template match="env:Envelope">
        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
                <wd:Put_Advanced_Lookup_Table_Request xmlns:wd="urn:com.workday/bsvc" wd:version="v42.0">
                    
                    <xsl:apply-templates/>
                    
                </wd:Put_Advanced_Lookup_Table_Request>
            </env:Body>
        </env:Envelope>
        
    </xsl:template>
    
    <xsl:template match="wd:Advanced_Lookup_Table">
        <xsl:variable name="EffectiveDateArray" select="wd:Advanced_Lookup_Table_Data/wd:Snapshot_Data[wd:Effective_Date le $Update/EffectiveDate]/wd:Effective_Date => sort()"/>
        
        <xsl:apply-templates mode="AdvancedLookupTable">
            <xsl:with-param name="LastEffectiveDate" select="$EffectiveDateArray[last()]" tunnel="yes"/>
        </xsl:apply-templates>
    </xsl:template>
    
    
    <xsl:template match="wd:Snapshot_Data" mode="AdvancedLookupTable">
        <xsl:param name="LastEffectiveDate" tunnel="yes"/>
        
        <xsl:choose>
            <!-- When Effective Date of the change is the same as Effective Date of Snapshot. -->
            <!-- Override the existing one. -->
            <xsl:when test="wd:Effective_Date eq $Update/EffectiveDate">
                
                <xsl:copy>
                    <xsl:apply-templates mode="SnapshotData"/>
                </xsl:copy>
                
            </xsl:when>
            <xsl:otherwise>
                
                <!-- After last effective date, add a new one based on it -->
                <xsl:if test="wd:Effective_Date eq $LastEffectiveDate">
                    <xsl:copy>
                        <xsl:apply-templates mode="SnapshotData">
                            <xsl:with-param name="RemoveRowInstance" select="true()" tunnel="yes"/>
                        </xsl:apply-templates>
                    </xsl:copy>
                </xsl:if>
                
                <!-- Copy the old one. -->
                <xsl:copy-of select="."/>
                
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <!-- ################### START SnapshotData Logic ################### -->
    
    <xsl:template match="wd:Effective_Date/text()" mode="SnapshotData">
        <xsl:text>{$Update/EffectiveDate}</xsl:text>
    </xsl:template>
    
    <xsl:template match="wd:Row_Data" mode="SnapshotData">
        <xsl:copy>
            <xsl:apply-templates mode="SnapshotData">
                <xsl:with-param name="IsDefault" select="wd:Default" tunnel="yes"/>
                <xsl:with-param name="SearchValue" select="wd:Text_Search_Value" tunnel="yes"/>
            </xsl:apply-templates>
        </xsl:copy>        
    </xsl:template>
    
    <xsl:template match="wd:Row_Data/wd:Lookup_Return_Amount_a/text()" mode="SnapshotData">
        <xsl:param name="IsDefault" tunnel="yes"/>
        <xsl:param name="SearchValue" tunnel="yes"/>
        
        <xsl:choose>
            <!-- If default value copy Default Amount -->
            <xsl:when test="$IsDefault eq '1'">
                <xsl:text>{$Update/Amounts/Default}</xsl:text>
            </xsl:when>
            <!-- If Node Name is inside of data to update -->
            <xsl:when test="$Update/Amounts/node()[local-name() = $SearchValue]">
                <xsl:text>{$Update/Amounts/node()[local-name() = $SearchValue]}</xsl:text>
            </xsl:when>
            <!-- No change -->
            <xsl:otherwise>
                <xsl:text>{.}</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        
    </xsl:template>
    
    <xsl:template match="wd:Row_Data/wd:Lookup_Table_Row_Instance" mode="SnapshotData">
        <xsl:param name="RemoveRowInstance" select="false()" tunnel="yes"/>
        
        <xsl:if test="$RemoveRowInstance eq false()"><xsl:copy-of select="."/></xsl:if>
    </xsl:template>
    
    <!-- ################### END SnapshotData Logic ################### -->
    
</xsl:stylesheet>