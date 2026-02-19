<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet exclude-result-prefixes="xsl wd" version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc">
    <xsl:output method="text" />
    
    <xsl:variable name="delimiter" select = "','" />
    <xsl:variable name="line.end" select = "'&#10;'" />
    <xsl:variable name="cell.line.end.double" select = "'&lt;br&gt;&lt;br&gt;'"/> <!-- <br><br> -->
    <xsl:variable name="quote">
        <xsl:text>'</xsl:text>
    </xsl:variable>
    <xsl:variable name="doublequote">
        <xsl:text>"</xsl:text>
    </xsl:variable>
    
    <xsl:template match="/">
        <!--print the header -->
        <xsl:value-of select="'Attribute, Value'"/>
        <xsl:value-of select="$line.end" />        
        <xsl:for-each select="//wd:Integration_System/wd:Integration_System_Data/wd:Integration_Attributes_Data/wd:Integration_Attribute_Data">
            <xsl:value-of select="concat(wd:doubleQuote(wd:Integration_Attribute_Name), $delimiter)"/>
            <xsl:choose>
                <xsl:when test="wd:Integration_Attribute_Value_Data/wd:Boolean">
                    <xsl:value-of select="wd:boolean_to_text_yes-no(wd:Integration_Attribute_Value_Data/wd:Boolean)"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="wd:doubleQuote(wd:Integration_Attribute_Value_Data/wd:Text)"/>
                </xsl:otherwise>
            </xsl:choose>
            <xsl:value-of select="$line.end" />            
        </xsl:for-each>
    </xsl:template>    
    
    <xsl:function name="wd:boolean_to_text_yes-no">
        <xsl:param name="boolean.int"/>
        <xsl:choose>
            <xsl:when test="$boolean.int = '1'">
                <xsl:value-of select="'Yes'"/>
            </xsl:when>
            <!--<xsl:otherwise>
                <xsl:value-of select="'No'"/>
            </xsl:otherwise>-->
        </xsl:choose>  
    </xsl:function>
    
    <xsl:function name="wd:doubleQuote">
        <xsl:param name="input"/>        
        <xsl:choose>
            <xsl:when test="contains($input, ',')">
                <xsl:value-of select="concat($doublequote,replace($input,$doublequote,$quote),$doublequote)"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$input"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:function>
    
</xsl:stylesheet>