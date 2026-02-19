<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc">
	<xsl:template match="/">
		<row>
		  <type><xsl:value-of select="wd:Reference_ID/wd:Reference_ID_Data/wd:Reference_ID_Type"/></type>
		  <name><xsl:value-of select="wd:Reference_ID/wd:Reference_ID_Data/wd:Referenced_Object_Descriptor"/></name>
		  <ref_id><xsl:value-of select="wd:Reference_ID/wd:Reference_ID_Data/wd:ID"/></ref_id>
		</row>
	</xsl:template>
</xsl:stylesheet>