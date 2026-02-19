<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:jc="urn:com.workday/JournalConnector" xmlns:this="urn:this"
    exclude-result-prefixes="xs map this wd" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:mode name="in-memory" streamable="no" on-no-match="shallow-copy"/>

    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>

    <xsl:template match="jc:JournalEntryLineReplacementData">
        <jc:JournalEntryLineReplacementData>
            <xsl:apply-templates select="*/copy-of()" mode="in-memory"/>
        </jc:JournalEntryLineReplacementData>
    </xsl:template>

    <xsl:template
        match="jc:DebitAmount | jc:CreditAmount | jc:LedgerDebitAmount | jc:LedgerCreditAmount"
        mode="in-memory">

        <xsl:if test=". != '0'">
            <xsl:element name="jc:{local-name()}">
                <xsl:value-of select="."/>
            </xsl:element>
        </xsl:if>

    </xsl:template>

</xsl:stylesheet>
