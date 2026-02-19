<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:this="urn:this" version="3.0">
    
    <xsl:output method="text"/>
    <xsl:strip-space elements="*"/>
    
    <xsl:param name="p.Parameter1"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-skip"/>
    
    <xsl:template match="CustomObject">
        <xsl:text>{&#10;</xsl:text>
        <xsl:apply-templates select="data/copy-of()" mode="in-memory"/>
        <xsl:text>  &#10;}</xsl:text>
    </xsl:template>
    
    <!-- 
        Get identifier first
    -->
    <xsl:template match="data/*[position() = 1]" mode="in-memory">
        <xsl:variable name="elementName" select="this:getElementName(local-name())"/>
        <xsl:text>"</xsl:text>
        <xsl:value-of select="$elementName"/>
        <xsl:text>":{"</xsl:text>
        <xsl:for-each select="id">
            <!--<xsl:text>id":"&#160;</xsl:text>-->
            <xsl:text>id":"</xsl:text>
            <xsl:value-of select="."/>
            <xsl:text>"},&#10;</xsl:text>
        </xsl:for-each>
    </xsl:template>
    
    <!-- 
        Get all but first line
    -->
    <xsl:template match="data/*[position() > 1 and not(*)]" mode="in-memory">
        
        <xsl:variable name="elementName" select="this:getElementName(local-name())"/>
        <xsl:text>"</xsl:text>
        <xsl:value-of select="$elementName"/>
        <xsl:text>":"</xsl:text>
        <xsl:value-of select="."/>
        
        <xsl:for-each select="*[id]">
            <xsl:apply-templates select="*" mode="in-memory"/>
        </xsl:for-each>
        
        <!-- 
            Close if it is last node
        -->
        <xsl:choose>
            <xsl:when test="position() = last()">
                <xsl:text>"</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>",&#10;</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    <xsl:template match="*[id and position() > 1]" mode="in-memory">
        <xsl:variable name="elementName" select="this:getElementName(local-name())"/>
        <xsl:text>"</xsl:text>
        <xsl:value-of select="$elementName"/>
        <xsl:text>": {"id":"</xsl:text>
        <xsl:value-of select="id"/>
        
        <xsl:choose>
            <xsl:when test="position() = last()">
                <xsl:text>"}</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>"},&#10;</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    
    
    <!-- 
        Function to return local name
    -->
    <xsl:function name="this:getElementName" as="xs:string">
        <xsl:param name="ElementName" as="xs:string"/>
        <xsl:sequence select="$ElementName"/>
    </xsl:function>
    
</xsl:stylesheet>
