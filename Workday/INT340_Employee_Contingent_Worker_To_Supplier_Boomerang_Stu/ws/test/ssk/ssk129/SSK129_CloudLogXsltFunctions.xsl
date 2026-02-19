<?xml version="1.0" encoding="UTF-8"?>
<!-- THIS FILE IS USED AS A PART OF THE UNIT TESTING FRAMEWORK -->
<!-- PLEASE DO NOT DELETE -->

<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:err="http://www.w3.org/2005/xqt-errors" 
	xmlns:tube="java:com.capeclear.mediation.impl.cc.MediationTube"
	xmlns:ctx="java:com.capeclear.mediation.MediationContext"
	xmlns:ssk="urn:com.workday.custom.ssk.common" 
    xmlns:wd="urn:com.workday.report/INT_CR_Basic_Demographics"
    exclude-result-prefixes="xsd err"
    version="3.0">
    
    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="ctx:getProperty(tube:getCurrentMediationContext(),'sskXsltLibMessage')" static="yes"/>
    <!--
		FOR DEVELOPMENT AND DEBUG PURPOSES USING THIRD-PARTY TOOLS (e.g. Oxygen XML Editor)
	
		Comment out the parameter definitions above for sskXsltLibMessage and then uncomment the one below.
		Update the file path to be accurate for your system and workspace.  The one given illustrates a Windows-based PC.	
		
		file:/Users/john.smail/StudioProjects/Studio-StarterKit/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl
		file:/C:/Users/john.smail/workspace/ConfigCatalog/INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl

    <xsl:param name="sskXsltLibMessage" as="xsd:string" select="'file:/Users/john.smail/StudioProjects/Studio-StarterKit//INT340_Employee_Contingent_Worker_To_Supplier_Boomerang_Stu/ws/WSAR-INF/xslt/ssk112/SSK112_FunctionLib_Messages.xsl'" static="yes"/> 
	-->

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:output method="xml" indent="no" encoding="UTF-8"/>
    
    <xsl:variable name="emptyString" as="xsd:string?"/>
    
    <xsl:variable name="cleanSummary" as="xsd:string">Summary Characters</xsl:variable>
    <xsl:variable name="cleanDetails" as="xsd:string">Detail Characters</xsl:variable>
    <xsl:variable name="cleanReference" as="xsd:string">Reference Characters</xsl:variable>
    <xsl:variable name="cleanLocalIn" as="xsd:string">LocalIn Characters</xsl:variable>
    <xsl:variable name="cleanNumber" as="xsd:string">Number Characters</xsl:variable>
    <xsl:variable name="cleanCode" as="xsd:string">Code Characters</xsl:variable>
    <xsl:variable name="cleanSupport" as="xsd:string">Support Characters</xsl:variable>

    <xsl:variable name="specialSummary" as="xsd:string">Summary &amp; &lt; &gt; &quot; &apos; Characters</xsl:variable>
    <xsl:variable name="specialDetails" as="xsd:string">Detail &amp; &lt; &gt; &quot; &apos; Characters</xsl:variable>
    <xsl:variable name="specialReference" as="xsd:string">Reference &amp; &lt; &gt; &quot; &apos; Characters</xsl:variable>
    <xsl:variable name="specialLocalIn" as="xsd:string">LocalIn &amp; &lt; &gt; &quot; &apos; Characters</xsl:variable>
    <xsl:variable name="specialNumber" as="xsd:string">Number &amp; &lt; &gt; &quot; &apos; Characters</xsl:variable>
    <xsl:variable name="specialCode" as="xsd:string">Code &amp; &lt; &gt; &quot; &apos; Characters</xsl:variable>
    <xsl:variable name="specialSupport" as="xsd:string">Support &amp; &lt; &gt; &quot; &apos; Characters</xsl:variable>
    
    <xsl:variable name="encodedSummary" as="xsd:string">Summary &#x26; &#x3c; &#x3e; &#x22; &#x27; Characters</xsl:variable>
    <xsl:variable name="encodedDetails" as="xsd:string">Detail &#x26; &#x3c; &#x3e; &#x22; &#x27; Characters</xsl:variable>
    <xsl:variable name="encodedReference" as="xsd:string">Reference &#x26; &#x3c; &#x3e; &#x22; &#x27; Characters</xsl:variable>
    <xsl:variable name="encodedLocalIn" as="xsd:string">LocalIn &#x26; &#x3c; &#x3e; &#x22; &#x27; Characters</xsl:variable>
    <xsl:variable name="encodedNumber" as="xsd:string">Number &#x26; &#x3c; &#x3e; &#x22; &#x27; Characters</xsl:variable>
    <xsl:variable name="encodedCode" as="xsd:string">Code &#x26; &#x3c; &#x3e; &#x22; &#x27; Characters</xsl:variable>
    <xsl:variable name="encodedSupport" as="xsd:string">Support &#x26; &#x3c; &#x3e; &#x22; &#x27; Characters</xsl:variable>
    
    <xsl:variable name="mixedSummary" as="xsd:string">Summary &amp; &lt; &gt; &quot; &apos; &#x24; &#x26; &#x3c; &#x3e; &#x22; &#x27; &#x2e; Characters</xsl:variable>
    <xsl:variable name="mixedDetails" as="xsd:string">Detail &amp; &lt; &gt; &quot; &apos; &#x24; &#x26; &#x3c; &#x3e; &#x22; &#x27; &#x2e; Characters</xsl:variable>
    <xsl:variable name="mixedReference" as="xsd:string">Reference &amp; &lt; &gt; &quot; &apos; &#x24; &#x26; &#x3c; &#x3e; &#x22; &#x27; &#x2e; Characters</xsl:variable>
    <xsl:variable name="mixedLocalIn" as="xsd:string">LocalIn &amp; &lt; &gt; &quot; &apos; &#x24; &#x26; &#x3c; &#x3e; &#x22; &#x27; &#x2e; Characters</xsl:variable>
    <xsl:variable name="mixedNumber" as="xsd:string">Number &amp; &lt; &gt; &quot; &apos; &#x24; &#x26; &#x3c; &#x3e; &#x22; &#x27; &#x2e; Characters</xsl:variable>
    <xsl:variable name="mixedCode" as="xsd:string">Code &amp; &lt; &gt; &quot; &apos; &#x24; &#x26; &#x3c; &#x3e; &#x22; &#x27; &#x2e; Characters</xsl:variable>
    <xsl:variable name="mixedSupport" as="xsd:string">Support &amp; &lt; &gt; &quot; &apos; &#x24; &#x26; &#x3c; &#x3e; &#x22; &#x27; &#x2e; Characters</xsl:variable>
    
    <xsl:template match="/">
    	<wd:root>
    	    <!-- TEST 01: single argument clean  -->
    	    <xsl:message select="ssk:createMessage($cleanSummary)"/>
    	    <!-- TEST 02: single argument specials  -->
    	    <xsl:message select="ssk:createMessage($specialSummary)"/>
    	    <!-- TEST 03: single argument encoded  -->
    	    <xsl:message select="ssk:createMessage($encodedSummary)"/>
    	    <!-- TEST 04: single argument mixed  -->
    	    <xsl:message select="ssk:createMessage($mixedSummary)"/>
    	    <!-- TEST 05: dual argument clean  -->
    	    <xsl:message select="ssk:createMessage('debug', $cleanSummary)"/>
    	    <!-- TEST 06: dual argument specials  -->
    	    <xsl:message select="ssk:createMessage('debug', $specialSummary)"/>
    	    <!-- TEST 07: dual argument encoded  -->
    	    <xsl:message select="ssk:createMessage('debug', $encodedSummary)"/>
    	    <!-- TEST 08: dual argument mixed  -->
    	    <xsl:message select="ssk:createMessage('debug', $mixedSummary)"/>
    	    <!-- TEST 09: triple argument clean, empty  -->
    	    <xsl:message select="ssk:createMessage('warn', $cleanSummary, $emptyString)"/>
    	    <!-- TEST 10: triple argument specials, empty  -->
    	    <xsl:message select="ssk:createMessage('warn', $specialSummary, $emptyString)"/>
    	    <!-- TEST 11: triple argument encoded, empty  -->
    	    <xsl:message select="ssk:createMessage('warn', $encodedSummary, $emptyString)"/>
    	    <!-- TEST 12: triple argument mixed, empty  -->
    	    <xsl:message select="ssk:createMessage('warn', $mixedSummary, $emptyString)"/>
    	    <!-- TEST 13: triple argument clean, clean  -->
    	    <xsl:message select="ssk:createMessage('error', $cleanSummary, $cleanDetails)"/>
    	    <!-- TEST 14: triple argument specials, specials  -->
    	    <xsl:message select="ssk:createMessage('error', $specialSummary, $specialDetails)"/>
    	    <!-- TEST 15: triple argument encoded, encoded  -->
    	    <xsl:message select="ssk:createMessage('error', $encodedSummary, $encodedDetails)"/>
    	    <!-- TEST 16: triple argument mixed, mixed  -->
    	    <xsl:message select="ssk:createMessage('error', $mixedSummary, $mixedDetails)"/>
    	    <!-- TEST 17: four-argument clean, empty  -->
    	    <xsl:message select="ssk:createMessage('critical', $cleanSummary, $emptyString, $cleanReference)"/>
    	    <!-- TEST 18: four-argument specials, empty  -->
    	    <xsl:message select="ssk:createMessage('critical', $specialSummary, $emptyString, $specialReference)"/>
    	    <!-- TEST 19: four-argument encoded, empty  -->
    	    <xsl:message select="ssk:createMessage('critical', $encodedSummary, $emptyString, $encodedReference)"/>
    	    <!-- TEST 20: four-argument mixed, empty  -->
    	    <xsl:message select="ssk:createMessage('critical', $mixedSummary, $emptyString, $mixedReference)"/>
    	    <!-- TEST 21: four-argument clean, clean  -->
    	    <xsl:message select="ssk:createMessage('debug', $cleanSummary, $cleanDetails, $cleanReference)"/>
    	    <!-- TEST 22: four-argument specials, specials  -->
    	    <xsl:message select="ssk:createMessage('debug', $specialSummary, $specialDetails, $specialReference)"/>
    	    <!-- TEST 23: four-argument encoded, encoded  -->
    	    <xsl:message select="ssk:createMessage('debug', $encodedSummary, $encodedDetails, $encodedReference)"/>
    	    <!-- TEST 24: four-argument mixed, mixed  -->
    	    <xsl:message select="ssk:createMessage('debug', $mixedSummary, $mixedDetails, $mixedReference)"/>
    	    <!-- TEST 25: eight-argument clean, empty  -->
    	    <xsl:message select="ssk:createMessage('warn', $cleanSummary, $emptyString, $cleanReference, $cleanNumber, $cleanLocalIn, $cleanCode, $cleanSupport)"/>
    	    <!-- TEST 26: eight-argument specials, empty  -->
    	    <xsl:message select="ssk:createMessage('warn', $specialSummary, $emptyString, $specialReference, $specialNumber, $specialLocalIn, $specialCode, $specialSupport)"/>
    	    <!-- TEST 27: eight-argument encoded, empty  -->
    	    <xsl:message select="ssk:createMessage('warn', $encodedSummary, $emptyString, $encodedReference, $encodedNumber, $encodedLocalIn, $encodedCode, $encodedSupport)"/>
    	    <!-- TEST 28: eight-argument mixed, empty  -->
    	    <xsl:message select="ssk:createMessage('warn', $mixedSummary, $emptyString, $mixedReference, $mixedNumber, $mixedLocalIn, $mixedCode, $mixedSupport)"/>
    	    <!-- TEST 29: eight-argument clean, clean  -->
    	    <xsl:message select="ssk:createMessage('info', $cleanSummary, $cleanDetails, $cleanReference, $cleanNumber, $cleanLocalIn, $cleanCode, $cleanSupport)"/>
    	    <!-- TEST 30: eight-argument specials, specials  -->
    	    <xsl:message select="ssk:createMessage('info', $specialSummary, $specialDetails, $specialReference, $specialNumber, $specialLocalIn, $specialCode, $specialSupport)"/>
    	    <!-- TEST 31: eight-argument encoded, encoded  -->
    	    <xsl:message select="ssk:createMessage('info', $encodedSummary, $encodedDetails, $encodedReference, $encodedNumber, $encodedLocalIn, $encodedCode, $encodedSupport)"/>
    	    <!-- TEST 32: eight-argument mixed, mixed  -->
    	    <xsl:message select="ssk:createMessage('info', $mixedSummary, $mixedDetails, $mixedReference, $mixedNumber, $mixedLocalIn, $mixedCode, $mixedSupport)"/>
    	</wd:root>
    </xsl:template>
    
    <!-- 
    	This is essential and do not remove the following line of code.  
    	
    	The XSLT library of message-logging functions is included based on the static param above.
    	The param contains the path to the library file, and it is evaluated before the stylesheet is compiled so it can be set dynamically.
    -->
    <xsl:include _href="{$sskXsltLibMessage}"/>
</xsl:stylesheet>
