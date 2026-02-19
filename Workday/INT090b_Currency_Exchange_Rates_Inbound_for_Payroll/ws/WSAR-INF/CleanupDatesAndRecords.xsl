<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs map jt ctx tube tdf mappy"
    xmlns:bsvc="urn:com.workday/bsvc"    
    xmlns:jt="http://saxon.sf.net/java-type" xmlns:mappy="java:java.util.Map"
    xmlns:ctx="java:com.capeclear.mediation.MediationContext"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:tdf="urn:com.workday/tdf"
    version="3.0">
    
    <xsl:mode streamable="no" use-accumulators="#all"/>
    
    <xsl:param name="p.currency.map" as="jt:java.util.Map"/>
    
    <xsl:accumulator name="mappedCur" as="map(xs:string,xs:string)" initial-value="map{}" streamable="no">
        <xsl:accumulator-rule match="bsvc:Currency_Conversion_Rate_Data[bsvc:From_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID'] ='USD']" select="map:put($value,string(./bsvc:Target_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text()),substring-before(string(./bsvc:Effective_Timestamp/text()), 'T'))"/>
        <xsl:accumulator-rule match="bsvc:Currency_Conversion_Rate_Data[bsvc:From_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID'] ='USD']" select="map:put($value,string(./bsvc:Target_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text()),string(./bsvc:Effective_Timestamp/text()))"/>
    </xsl:accumulator>
    
    <xsl:template match="bsvc:Import_Currency_Conversion_Rates_Request">
        
        <MsgData>
            <xsl:variable name="context" select="tube:getCurrentMediationContext()"/>
            <xsl:variable name="mappy" select="ctx:getProperty($context, 'p.currency.map')" as="jt:java.util.Map"/>
            <xsl:for-each select="bsvc:Currency_Conversion_Rate_Data[bsvc:From_Currency_Reference/bsvc:ID[@bsvc:type = 'Currency_ID'] = 'USD']">
                
                <Transaction>
                    <FROM_CUR><xsl:value-of select="mappy:get($mappy,string(bsvc:From_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text()))"/></FROM_CUR>
                    <TO_CUR><xsl:value-of select="mappy:get($mappy,string(bsvc:Target_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text()))"/></TO_CUR>
                    <RATE><xsl:value-of select="bsvc:Currency_Rate"/></RATE>
                    <xsl:variable name="inDate">
                         <xsl:choose>
                           <xsl:when test="contains(bsvc:Effective_Timestamp/text(), 'T')">
                             <xsl:value-of select="substring-before(bsvc:Effective_Timestamp/text(), 'T')"/>
                          </xsl:when>
                          <xsl:otherwise>
                             <xsl:value-of select="bsvc:Effective_Timestamp/text()"/>
                          </xsl:otherwise>
                    </xsl:choose>
                    </xsl:variable>
                    <EFFDT><xsl:value-of select="$inDate"/></EFFDT>
                    <ROW><xsl:value-of select="concat(string(bsvc:Target_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text()),'_',$inDate)"/></ROW>
                </Transaction>
            </xsl:for-each>
            
            <xsl:for-each select="bsvc:Currency_Conversion_Rate_Data[bsvc:Target_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text() = 'USD']">
                <xsl:variable name="inDate">
                   <xsl:choose>
                      <xsl:when test="contains(bsvc:Effective_Timestamp/text(), 'T')">
                         <xsl:value-of select="substring-before(bsvc:Effective_Timestamp/text(), 'T')"/>
                      </xsl:when>
                      <xsl:otherwise>
                         <xsl:value-of select="bsvc:Effective_Timestamp/text()"/>
                      </xsl:otherwise>
                   </xsl:choose>
                </xsl:variable>
                <xsl:if test="not(accumulator-after('mappedCur')(bsvc:From_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text()) = $inDate)">
                    <Transaction>
                        <FROM_CUR><xsl:value-of select="mappy:get($mappy,string(bsvc:Target_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text()))"/></FROM_CUR>
                        <TO_CUR><xsl:value-of select="mappy:get($mappy,string(bsvc:From_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text()))"/></TO_CUR>
                        <RATE><xsl:value-of select="1 div bsvc:Currency_Rate"/></RATE>                        
                        <EFFDT><xsl:value-of select="$inDate"/></EFFDT>
                        <ROW><xsl:value-of select="concat(string(bsvc:From_Currency_Reference/bsvc:ID[@bsvc:type='Currency_ID']/text()),'_',$inDate)"/></ROW>
                    </Transaction>
                </xsl:if>
            </xsl:for-each>
        </MsgData>
    </xsl:template>
</xsl:stylesheet>