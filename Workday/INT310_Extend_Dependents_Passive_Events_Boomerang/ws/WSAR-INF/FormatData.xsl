<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc" version="1.0">
	<xsl:output method="xml" indent="yes"/>
	<xsl:template match="@* | node()">
		<xsl:copy>
			<xsl:apply-templates select="@* | node()"/>
		</xsl:copy>
	</xsl:template>
	<xsl:template match="/wd:Report_Entry/wd:DEP">
		<xsl:copy>
			<xsl:apply-templates select="@* | node()"/>
			<xsl:apply-templates select="/wd:Report_Entry/wd:CPAG/wd:CPID"/>
		</xsl:copy>
	</xsl:template>
	<xsl:template match="/wd:Report_Entry/wd:CPAG"/>
</xsl:stylesheet>