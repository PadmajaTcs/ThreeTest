<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:jt="http://saxon.sf.net/java-type" 
    xmlns:map="java:java.util.Map"
    xmlns:xsMap = "http://www.w3.org/2005/xpath-functions/map"
    xmlns:ctx="java:com.capeclear.mediation.MediationContext"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:functx="urn:com.workday/local"
    exclude-result-prefixes="env map ctx tube xs xsMap jt functx">
    
    <xsl:mode streamable="yes"/>
    <xsl:mode name="copy" streamable="no" on-no-match="shallow-skip" />
        
    <xsl:function name="functx:is-value-in-sequence" as="xs:boolean">
        <xsl:param name="value" as="xs:string?"/>
        <xsl:param name="seq" as="xs:string*"/>
        <xsl:value-of select="contains(string-join($seq), $value)"/>
    </xsl:function>
    
    
    <xsl:template match="wd:Put_Advanced_Lookup_Table_Request">
        <wd:Put_Advanced_Lookup_Table_Request>
            <xsl:apply-templates/>
        </wd:Put_Advanced_Lookup_Table_Request>        
    </xsl:template>
    
    <xsl:template match="wd:Advanced_Lookup_Table_Reference">
        <wd:Advanced_Lookup_Table_Reference>
            <xsl:copy-of select="@*|node()"/>
        </wd:Advanced_Lookup_Table_Reference>
    </xsl:template>
    
    
    <xsl:template match="wd:Advanced_Lookup_Table_Data">
        <wd:Advanced_Lookup_Table_Data>
            <xsl:variable name="this">
                <xsl:copy-of select="*"/>
            </xsl:variable>
            
            <xsl:copy-of select="$this/wd:Advanced_Lookup_Table_ID"/>
            <xsl:copy-of select="$this/wd:Lookup_Table_Name"/>
            <xsl:copy-of select="$this/wd:Comment"/>
            <xsl:copy-of select="$this/wd:Lookup_Table_Category_Reference"/>
            <xsl:copy-of select="$this/wd:Numeric_Search_Criteria_ID_Reference"/>           
            <xsl:copy-of select="$this/wd:Country_Reference"/>
            <xsl:copy-of select="$this/wd:Column_Data"/>
            
            <xsl:variable name="inUseSnaps">
                <xsl:copy-of select="$this/wd:Snapshots_In_Use/wd:Snapshot_Data/*"/>
            </xsl:variable>  
            
            <xsl:for-each select="$this/wd:Snapshot_Data">           
                <xsl:variable name="snap">
                    <xsl:copy-of select="*"/>
                </xsl:variable>
                
                <xsl:variable name="effDt" select="$snap/wd:Effective_Date/text()"/>        
                
                <xsl:variable name="rowSeq">
                    <xsl:copy-of select="$snap/wd:Row_Data/concat(wd:Numeric_Search_Value,'_',$effDt)"/>
                </xsl:variable>
                
                <wd:Snapshot_Data>
                    <wd:Effective_Date><xsl:value-of select="$effDt"/></wd:Effective_Date>
                    <xsl:variable name="context" select="tube:getCurrentMediationContext()"/>
                    <xsl:variable name="mappy" select="ctx:getProperty($context, 'p.row.id.map')" as="jt:java.util.Map"/>        
                    
                    <xsl:for-each select="$snap/wd:Row_Data">
                        <xsl:variable name="row">
                            <xsl:copy-of select="*"/>
                        </xsl:variable>
                        <wd:Row_Data>
                            <xsl:choose>
                                <xsl:when test="map:containsKey($mappy, string(concat($row/wd:Numeric_Search_Value, '_', $effDt)))">      	         
                                    <wd:Lookup_Table_Row_Instance><xsl:value-of select="map:get($mappy, string(concat($row/wd:Numeric_Search_Value, '_', $effDt)))"/></wd:Lookup_Table_Row_Instance>
                                    <wd:Report_Field_Search_Value_Display_Name_-_Read_Only>Conversion Rate</wd:Report_Field_Search_Value_Display_Name_-_Read_Only>
                                    <wd:Numeric_Search_Value><xsl:value-of select="$row/wd:Numeric_Search_Value"/></wd:Numeric_Search_Value>
                                    <wd:Default>false</wd:Default>
                                    <wd:Lookup_Return_Amount_a><xsl:value-of select="$row/wd:Lookup_Return_Amount_a"/></wd:Lookup_Return_Amount_a>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:copy-of select="$row/*[local-name() != 'EffDt']"/>
                                </xsl:otherwise>     	      
                            </xsl:choose>      	    
                        </wd:Row_Data>          	      
                    </xsl:for-each>      	   
                    <xsl:for-each select="$inUseSnaps/wd:Row_Data[wd:EffDt = $effDt]">
                        <xsl:variable name="compValue" select="concat(wd:Numeric_Search_Value/text(),'_',wd:EffDt)"/>
                        <xsl:if test="not(functx:is-value-in-sequence($compValue,$rowSeq))">                                                
                            <wd:Row_Data> 
                                <xsl:copy-of select="*[local-name() != 'EffDt']"/>
                            </wd:Row_Data>   
                        </xsl:if>
                    </xsl:for-each>	  
                </wd:Snapshot_Data>
            </xsl:for-each>
        </wd:Advanced_Lookup_Table_Data>
    </xsl:template>
    
</xsl:stylesheet>