<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:xs="http://www.w3.org/2001/XMLSchema"
exclude-result-prefixes="xs"
version="3.0">

<xsl:mode streamable="yes"/>

<xsl:output method="xml" indent="yes"/>
    
    

    
<xsl:template match="/">


    <File>
        <xsl:for-each-group select="copy-of(Merged/event)"
            group-by="HeaderWID" >

        <Header>
            <key><xsl:value-of select="current-grouping-key()"/></key>
            
            <xsl:iterate select="current-group()">   
                <xsl:param name="deniedStatusOccured">0</xsl:param>
                <xsl:param name="requestNumberVar"></xsl:param>
                <xsl:on-completion>
                    <deniedStatusOccured>
                        <xsl:value-of select="$deniedStatusOccured"/>            
                    </deniedStatusOccured>
                    <requestNumber>
                        <xsl:value-of select="$requestNumberVar"/>
                    </requestNumber>
                </xsl:on-completion>
                <event>
                    <xsl:copy-of select="bp"/>
                    <xsl:copy-of select="eventWID"/>
                    <xsl:copy-of select="status"/>

                </event>
                <xsl:next-iteration>
                    <xsl:with-param name="deniedStatusOccured">
                        <xsl:choose>
                            <xsl:when  test="status = 'Denied'">1</xsl:when>
                            <xsl:otherwise><xsl:value-of select="$deniedStatusOccured"/></xsl:otherwise>
                        </xsl:choose>
                    </xsl:with-param>
                    <xsl:with-param name="requestNumberVar">
                        <xsl:choose>
                            <xsl:when  test="requestNumber != '' || exists(requestNumber)"><xsl:value-of select="requestNumber"/></xsl:when>
                            <xsl:otherwise><xsl:value-of select="$requestNumberVar"/></xsl:otherwise>
                        </xsl:choose>
                    </xsl:with-param>
                </xsl:next-iteration>
            </xsl:iterate>
        </Header>
    </xsl:for-each-group>
    </File>
</xsl:template>
   


</xsl:stylesheet>