<?xml version="1.0" encoding="UTF-8"?>
<!-- THIS FILE IS USED AS A PART OF THE UNIT TESTING FRAMEWORK -->
<!-- PLEASE DO NOT DELETE -->

<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:err="http://www.w3.org/2005/xqt-errors" 
    xmlns:wd="urn:com.workday.report/INT_CR_Basic_Demographics"
	xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
	xmlns:ctx="java:com.capeclear.mediation.MediationContext"
	xmlns:ssk="urn:com.workday.custom.ssk.common" 
    exclude-result-prefixes="xsd tube ctx ssk err"
    version="3.0">
    
    <xsl:param name="sskXsltLibFlexLogExtensions" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibFlexLogExtensions')" static="yes"/>
	<!--
		FOR DEVELOPMENT AND DEBUG PURPOSES USING THIRD-PARTY TOOLS (e.g. Oxygen XML Editor)
	
		Comment out the parameter definitions above for sskXsltLibMessage and then uncomment the one below.
		Update the file path to be accurate for your system and workspace.  The first one given below illustrates a Windows-based PC, and the second applies to MacOS.	

    <xsl:param name="sskXsltLibFlexLogExtensions" as="xsd:string" select="'file:/C:/Users/john.smail/workspace/ConfigCatalog/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Extensions.xsl'" static="yes"/>
    <xsl:param name="sskXsltLibFlexLogExtensions" as="xsd:string" select="'file:/Users/john.smail/workspace/ConfigCatalog/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk147/SSK147_FunctionLib_Extensions.xsl'" static="yes"/>
	-->

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:template match="/">
    	<wd:root>
    	<xsl:for-each select="wd:Report_Data/wd:Report_Entry/copy-of()">
    		<wd:Report_Entry>
	    		<xsl:apply-templates select="wd:Worker"/>
	
	   			<wd:DayAfterDOB>
	    		<xsl:try>
	    			<xsl:value-of select="xsd:date(wd:DOB) + xsd:dayTimeDuration('P1D')"/>
	    			
		    		<xsl:catch>
					    <!-- to match the aunit test scenario, the log being written to is named "log2" -->
					    <!-- because we're calling a function with no output but with "side-effects", xsl:value-of is the best choice to ensure it is executed.  If it were assigned to a variable, or instance, Saxon would realize the variable is never used and bypass initializing it, i.e. running our log function, entirely. -->
					    <!-- function arguments explanation:
					    	1 = name of flex log to be written with this entry
					    	2 = severity / log level
					    	3 = a set of strings to satisfy xsd:string*, so the strings are enclosed in parentheses to support passing a variable number of values the way flex logs support it
					     -->
				        <xsl:value-of select="ssk:flexLog('log2', 'warn', ($err:description, xsd:string($err:code), wd:Worker/wd:ID[@wd:type = 'Employee_ID']/xsd:string(.), xsd:string(static-base-uri())))"/>
		    		</xsl:catch>
	    		</xsl:try>
	   			</wd:DayAfterDOB>
			</wd:Report_Entry>
    	</xsl:for-each>
		</wd:root>
    </xsl:template>
    
    
    <!-- 
    	This is essential and do not remove the following line of code.  
    	
    	The XSLT library of message-logging functions is included based on the static param above.
    	The param contains the path to the library file, and it is evaluated before the stylesheet is compiled so it can be set dynamically.
    -->
    <xsl:include _href="{$sskXsltLibFlexLogExtensions}"/>

</xsl:stylesheet>
