<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xmlns:atom="http://www.w3.org/2005/Atom"
    exclude-result-prefixes="#all">

	<xsl:param name="cc.customer.id" as="xsd:string"/>
    <xsl:output method="xml" indent="no"/>

    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>

	<xsl:template match="/">
		<root>
			<xsl:apply-templates/>
		</root>
	</xsl:template>

	<xsl:template match="atom:content">
		<xsl:variable name="document" as="xsd:string" select="@src"/>
		<xsl:variable name="collection" as="xsd:string" select="substring-before(substring-after($document, concat($cc.customer.id, '/')), '/')"/>

		<collection><xsl:value-of select="$collection"/></collection>
		<entry><xsl:value-of select="substring-before(substring-after($document, concat($collection, '/')), '.atom')"/></entry>
	</xsl:template>
</xsl:stylesheet>
