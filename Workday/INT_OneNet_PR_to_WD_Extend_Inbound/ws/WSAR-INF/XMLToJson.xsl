<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:j="http://www.w3.org/2005/xpath-functions"
	xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" 
	exclude-result-prefixes="xsl xs xsi j">

	<xsl:output method="text" encoding="utf-8" indent="no"/>
	
	<xsl:template match="/">
    		<xsl:copy>
            <xsl:apply-templates select="j:xml-to-json(.)"/>
        </xsl:copy>
    </xsl:template>
	
</xsl:stylesheet>