<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:jt="http://saxon.sf.net/java-type" xmlns:map="java:java.util.Map"
    xmlns:ctx="java:com.capeclear.mediation.MediationContext"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
    xmlns:tdf="urn:com.workday/tdf">

    <xsl:mode streamable="true"/>
    
    <xsl:param name="p.currency.map" as="jt:java.util.Map"/>
    
	<xsl:template match="tdf:Currencies">
	    <xsl:variable name="context" select="tube:getCurrentMediationContext()"/>
        <xsl:variable name="mappy" select="ctx:getProperty($context, 'p.currency.map')" as="jt:java.util.Map"/>
       <root>
       <xsl:for-each select="tdf:Currency">        
		     <xsl:variable name="cur">
		        <xsl:copy-of select="*"/>
		     </xsl:variable>
		     <entry>
			    <xsl:value-of select="map:put($mappy, string($cur/tdf:ISO3/text()), string($cur/tdf:Num/text()))"/> 
		   </entry>
		</xsl:for-each>
		</root>
	</xsl:template>	
</xsl:stylesheet>