<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
	xmlns:saxon="http://saxon.sf.net/"
	xmlns:wd="urn:com.workday/bsvc">

<xsl:param name="p.strip.xpath"/>

	<xsl:template match="/">
		<xsl:variable name="innerNodeWeCareAbout">
			<wd:root xmlns:wd="urn:com.workday/bsvc" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
				<xsl:copy-of select="saxon:evaluate($p.strip.xpath)"/>
			</wd:root>
		</xsl:variable>
		
		<xsl:apply-templates mode="stripWIDS" select="$innerNodeWeCareAbout"/>
		
	</xsl:template>

	<xsl:template mode='stripWIDS' match="node() | @*"  name="stripWIDs">
			<xsl:copy>
				<xsl:copy-of select="@*"/>
				<xsl:apply-templates mode='stripWIDS'/>
			</xsl:copy>
	</xsl:template>
	
	<xsl:template mode='stripWIDS' match="wd:ID[@wd:type='WID' and exists(following-sibling::wd:ID)]"/>
		

</xsl:stylesheet>