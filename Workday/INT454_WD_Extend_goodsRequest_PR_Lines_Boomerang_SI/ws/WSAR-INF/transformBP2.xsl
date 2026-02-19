<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:mode streamable="yes"/>
    <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
    
    <xsl:template match="events">
        <Events>
            <xsl:iterate select="bp2/data/copy-of()">
                <event>
                    <bp>bp2</bp>
                    <eventWID><xsl:value-of select="id"/></eventWID>
                    <HeaderWID><xsl:value-of select="businessProcessTarget/id"/></HeaderWID>
                    <status><xsl:value-of select="status"/></status>
                    <requestNumber><xsl:value-of select="businessProcessTarget/goodsRequest/id"/></requestNumber>
                </event>
            </xsl:iterate>
        </Events>
    </xsl:template>
    
</xsl:stylesheet>