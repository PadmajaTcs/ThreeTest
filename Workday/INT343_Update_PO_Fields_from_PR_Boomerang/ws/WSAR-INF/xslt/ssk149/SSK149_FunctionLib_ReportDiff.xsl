<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
    xmlns:diff="urn:com.workday/reportdiff"
	xmlns:ssk="urn:com.workday.custom.ssk.common" 
    exclude-result-prefixes="xsd ssk"
    version="3.0">
    
    <xsl:function name="ssk:isAdded" as="xsd:boolean">
        <xsl:param name="entry" as="node()?"/>
        
        <xsl:sequence select="if (exists($entry/@*:isAdded)) then true() else false()"/>
    </xsl:function>
    
    <xsl:function name="ssk:isChanged" as="xsd:boolean">
        <xsl:param name="entry" as="node()?"/>
        
        <!-- 
            Note the use of the // xpath operator in the logic that follows...
            This syntax is discouraged because of the potential for full document traversals which consume excessive amounts of memory.
            Further, it generally has potential to cause logic errors if the source document changes and new matches are unexpectedly
            introduced.

            However, in this limited and defined context, we understand the scope and bounding of the potential document traversal
            and can be assured of the operation's safety.  It can only search within a single Report_Entry node and no further.  Since
            the search tokens are known and expected attributes but introduced in variable locations, this is a strong indication for
            this xpath technique.
        -->
        <xsl:sequence select="
        if (exists($entry//@*:priorValue) or 
        	exists($entry//@*:priorDescriptor) or
        	exists($entry[not(exists(@*:isAdded))]//*/@*:isAdded) or 
        	exists($entry[not(exists(@*:isDeleted))]//*/@*:isDeleted) 
        	) 
        then true() 
        else false()"/>
    </xsl:function>
    
    <xsl:function name="ssk:isRemoved" as="xsd:boolean">
        <xsl:param name="entry" as="node()?"/>

        <xsl:sequence select="if (exists($entry/@*:isDeleted)) then true() else false()"/>
    </xsl:function>
</xsl:stylesheet>
