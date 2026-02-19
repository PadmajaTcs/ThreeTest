<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
    xmlns:ctx="java:com.capeclear.mediation.MediationContext"
    xmlns:ssk="urn:com.workday.custom.ssk.common" 
    exclude-result-prefixes="xsd tube ctx ssk"
    version="3.0">
    
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibFlexLogMessages')" static="yes"/>
    <!--
		FOR DEVELOPMENT AND DEBUG PURPOSES USING THIRD-PARTY TOOLS (e.g. Oxygen XML Editor)
	
		Comment out the parameter definitions above for sskXsltLibMessage and then uncomment the one below.
    <xsl:param name="sskXsltLibFlexLogMessages" as="xsd:string" select="'file:/Users/john.smail/StudioProjects/Studio-StarterKit/SSK_Example_FlexLog/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Messages.xsl'" static="yes"/>
	-->
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:template match="/root">
        <messages>
            <xsl:iterate select="*/copy-of()">
                <xsl:message select="ssk:flexLog(
                    'logByParameter',
                    'info',
                    (
                        ssk:getLogValue(s),
                        ssk:getLogValue(d),
                        ssk:getLogValue(v1),
                        ssk:getLogValue(v2),
                        ssk:getLogValue(v3),
                        ssk:getLogValue(v4),
                        ssk:getLogValue(v5),
                        ssk:getLogValue(v6),
                        ssk:getLogValue(v7)
                    ))"/>

                <xsl:message select="ssk:flexLog(
                    'logSkipEmpty',
                    'info',
                    (
                        ssk:getLogValue(s),
                        ssk:getLogValue(elementNotThere),
                        ssk:getLogValue(v1),
                        ssk:getLogValue(elementNotThere),
                        ssk:getLogValue(v3),
                        ssk:getLogValue(elementNotThere),
                        ssk:getLogValue(v5),
                        ssk:getLogValue(elementNotThere),
                        ssk:getLogValue(v7)
                    ))"/>
            </xsl:iterate>
        </messages>
    </xsl:template>
    
    
    <!-- 
    	This is essential and do not remove the following line of code.  
    	
    	The XSLT library of message-logging functions is included based on the static param above.
    	The param contains the path to the library file, and it is evaluated before the stylesheet is compiled so it can be set dynamically.
    -->
    <xsl:include _href="{$sskXsltLibFlexLogMessages}"/>
    
</xsl:stylesheet>
