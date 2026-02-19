<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:meta="metadata"
    xmlns:is="java:com.workday.esb.intsys.xpath.ParsedIntegrationSystemFunctions"
    xmlns:tv="java:com.workday.esb.intsys.TypedValue" xmlns:this="urn:this"
    exclude-result-prefixes="xs this tv is wd meta" version="3.0">

    <xsl:output indent="yes"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory-copy" streamable="no" on-no-match="shallow-copy"/>

    <xsl:param name="ia.api.version"/>

    <xsl:template match="Agg">
        <Agg>
            <!-- Loop through xmls -->
            <xsl:iterate select="*">
                <xsl:param name="XRates" as="element()?"/>

                <xsl:choose>

                    <!-- Processing get worker response putting dependents into variable-->
                    <xsl:when test="self::XRates">
                        <xsl:next-iteration>
                            <xsl:with-param name="XRates">
                                <XRates>
                                    <xsl:apply-templates select="./copy-of()" mode="in-memory"/>
                                </XRates>
                            </xsl:with-param>
                        </xsl:next-iteration>
                    </xsl:when>

                    <!-- Processing Advanced Lookup -->
                    <xsl:when test="self::AdvLookup">

                        <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy">
                            <xsl:with-param name="XRates" select="$XRates"/>
                        </xsl:apply-templates>

                    </xsl:when>

                </xsl:choose>

            </xsl:iterate>
        </Agg>
    </xsl:template>

    <!-- Manage XRates into memory -->
    <xsl:template match="XRates" mode="in-memory">

        <!-- Structure tree structure such that all the rates are grouped together by a single effective timestamp -->
        <xsl:for-each-group select="wd:Currency_Conversion_Rate/wd:Currency_Conversion_Rate_Data"
            group-by="normalize-space(substring-before(wd:Effective_Timestamp, 'T'))">
            <RateTime>
                <DateTimeStampIndex>
                    <xsl:value-of
                        select="translate(normalize-space(substring-before(wd:Effective_Timestamp, 'T')),'-','')"/>
                </DateTimeStampIndex>
                <TimeStamp>
                    <xsl:value-of
                        select="normalize-space(substring-before(wd:Effective_Timestamp, 'T'))"/>
                </TimeStamp>
                <xsl:for-each select="current-group()">
                    <Rate>
                        <TargetCurCode>
                            <xsl:value-of
                                select="wd:Target_Currency_Reference/wd:ID[@wd:type = 'Currency_Numeric_Code']"
                            />
                        </TargetCurCode>
                        <XRate>
                            <xsl:value-of select="wd:Currency_Rate"/>
                        </XRate>
                    </Rate>
                </xsl:for-each>
            </RateTime>
        </xsl:for-each-group>

    </xsl:template>


    <!-- Response Data for XRates (filtered by mode) -->
    <xsl:template match="wd:Response_Data" mode="in-memory-copy">
        <xsl:param name="XRates"/>

        <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy">
            <xsl:with-param name="XRates" select="$XRates"/>
        </xsl:apply-templates>
    </xsl:template>

    <!-- Copy the get into a put -->
    <xsl:template match="wd:Advanced_Lookup_Table" mode="in-memory-copy">
        <xsl:param name="XRates"/>
        <xsl:param name="MaxDateIndex" select="max(wd:Advanced_Lookup_Table_Data/wd:Snapshot_Data/wd:NumberEffDate)"/>

        <!-- Create payload only if there is a currency rate greater than that of the snapshot -->
        
        <xsl:if test="max($XRates/XRates/RateTime/DateTimeStampIndex) &gt; $MaxDateIndex">
            <wd:Put_Advanced_Lookup_Table_Request wd:version="{$ia.api.version}">
                <!--<xsl:copy-of select="$XRates"/>-->
                <!--<MaxXRateIndex>
                    <xsl:value-of select="max($XRates/XRates/RateTime/DateTimeStampIndex)"/>
                </MaxXRateIndex>
                <MaxDateIndex>
                    <xsl:value-of select="$MaxDateIndex"/>
                </MaxDateIndex>-->
                <xsl:apply-templates select="*/copy-of()" mode="in-memory-copy">
                    <xsl:with-param name="XRates" select="$XRates"/>
                    <xsl:with-param name="MaxDateIndex" select="$MaxDateIndex"/>
                </xsl:apply-templates>
            </wd:Put_Advanced_Lookup_Table_Request>
        </xsl:if>
        
    </xsl:template>

    <!-- Process the Snapshots -->
    <xsl:template match="wd:Snapshot_Data" mode="in-memory-copy">
        <xsl:param name="XRates"/>
        <xsl:param name="MaxDateIndex"/>
        <xsl:param name="SnapShotDateNum" select="number(translate(wd:Effective_Date, '-', ''))"/>
        <xsl:param name="SnapShotDate" select="wd:Effective_Date"/>

        <!-- If it's the highest Index add the new snapshots first -->
        <xsl:if test="wd:NumberEffDate = $MaxDateIndex">
            <xsl:for-each select="$XRates/XRates/RateTime[number(translate(TimeStamp, '-', '')) &gt; $MaxDateIndex]">
                
                <wd:Snapshot_Data>
                    <!--<MaxDateIndex>
                        <xsl:value-of select="$MaxDateIndex"/>
                    </MaxDateIndex>
                    <CurrentTimeStamp>
                        <xsl:value-of select="number(translate(TimeStamp, '-', ''))"/>
                    </CurrentTimeStamp>-->
                    
                    <!--<xsl:copy-of select="."/>-->
                    <wd:Effective_Date>
                        <xsl:value-of select="TimeStamp"/>
                    </wd:Effective_Date>
                    
                    <xsl:for-each select="Rate">
                        <wd:Row_Data>
                            <wd:Numeric_Search_Value>
                                <xsl:value-of select="TargetCurCode"/>
                            </wd:Numeric_Search_Value>
                            <wd:Default>0</wd:Default>
                            <wd:Lookup_Return_Amount_a>
                                <xsl:value-of select="XRate"/>
                            </wd:Lookup_Return_Amount_a>
                        </wd:Row_Data>
                    </xsl:for-each>
                    
                </wd:Snapshot_Data>
            </xsl:for-each>
            
        </xsl:if>

        <!-- Copy the current snapshot -->
        <wd:Snapshot_Data>
            <xsl:copy-of select="*[local-name()!='NumberEffDate']"/>
        </wd:Snapshot_Data>
        
    </xsl:template>

</xsl:stylesheet>
