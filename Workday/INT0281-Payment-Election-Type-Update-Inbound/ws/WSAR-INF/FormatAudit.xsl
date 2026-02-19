<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this-stylesheet"
    xmlns:xs="http://www.w3.org/2001/XMLSchema">
    
    <xsl:output omit-xml-declaration="yes" method="text"/>
    
    <xsl:variable name="delimiter" select="','"/>
    <xsl:variable name="linefeed" select="'&#xD;&#xA;'"/>
    <xsl:variable name="quote" select="'&quot;'"/>
    
    <xsl:template match="AuditFile">
        <xsl:call-template name="Header"/>
        <xsl:for-each select="Audit">
            <xsl:sort select="Record/eeid" order="ascending"/>
            <xsl:call-template name="Record"/>
        </xsl:for-each>
    </xsl:template>
    
    <xsl:template name="Header">
        <xsl:text>Employee ID,Employee Name,Bank Account,Reason Code,Reason Description,Status,Error Message,Payment Election,Election Rule,Payment Order,Payment Type,Account Nick Name,Account Name,Bank Account Number,Roll Number,Account Type,Bank Name,IBAN,Bank ID,BIC,Branch Name,Branch ID,Check Digit,Distribution Balance,Distribution Amount,Distribution Percent</xsl:text>
        <xsl:value-of select="$linefeed"/>       
    </xsl:template>    
    
    <xsl:template name="Record">
        <xsl:value-of select="Record/eeid"/>
        <xsl:value-of select="$delimiter"/>  
        <xsl:value-of select="this:commahandler(Record/eename)"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="Record/account"/>
        <xsl:value-of select="$delimiter"/>  
        <xsl:value-of select="Record/reasoncode"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="this:commahandler(Record/reason)"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="Record/status"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="Record/error"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="$delimiter"/>            
        <xsl:value-of select="$delimiter"/>        
        <xsl:value-of select="$delimiter"/>       
        <xsl:value-of select="$delimiter"/>        
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="$delimiter"/>
        <xsl:value-of select="$delimiter"/> 
        <xsl:value-of select="$delimiter"/> 
        <xsl:value-of select="$delimiter"/> 
        <xsl:value-of select="$delimiter"/> 
        <xsl:value-of select="$delimiter"/> 
        <xsl:value-of select="$delimiter"/> 
        <xsl:value-of select="$linefeed"/>   
        <xsl:for-each select="Before">
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>  
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="'Before'"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="electionrule"/>
            <xsl:value-of select="$delimiter"/>   
            <xsl:value-of select="paymentorder"/>
            <xsl:value-of select="$delimiter"/>    
            <xsl:value-of select="paymenttype"/>
            <xsl:value-of select="$delimiter"/>    
            <xsl:value-of select="this:commahandler(nickname)"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="this:commahandler(accountname)"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="accountnumber"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="rollnumber"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="accounttype"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="this:commahandler(bankname)"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="IBAN"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="bankid"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="BIC"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="this:commahandler(branchname)"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="branchid"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="checkdigit"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="dbalance"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="damount"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="dpercnet"/>
            <xsl:value-of select="$linefeed"/>  
        </xsl:for-each>
        <xsl:for-each select="After">
            <xsl:value-of select="$delimiter"/>  
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="'After'"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="electionrule"/>
            <xsl:value-of select="$delimiter"/>   
            <xsl:value-of select="paymentorder"/>
            <xsl:value-of select="$delimiter"/>    
            <xsl:value-of select="paymenttype"/>
            <xsl:value-of select="$delimiter"/>    
            <xsl:value-of select="this:commahandler(nickname)"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="this:commahandler(accountname)"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="accountnumber"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="rollnumber"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="accounttype"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="this:commahandler(bankname)"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="IBAN"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="bankid"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="BIC"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="this:commahandler(branchname)"/>
            <xsl:value-of select="$delimiter"/>
            <xsl:value-of select="branchid"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="checkdigit"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="dbalance"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="damount"/>
            <xsl:value-of select="$delimiter"/> 
            <xsl:value-of select="dpercnet"/>
            <xsl:value-of select="$linefeed"/> 
        </xsl:for-each>
    </xsl:template>    

    <xsl:function name="this:commahandler">
        <xsl:param name="field" as="xs:string?"/>
        <xsl:choose>
            <xsl:when test="contains($field,',') or contains($field,'&quot;') or contains($field,'&#xA;')">
                <xsl:value-of select="$quote"/>
                <xsl:value-of select="replace($field,'&quot;','')"/>
                <xsl:value-of select="$quote"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$field"/>
            </xsl:otherwise>
        </xsl:choose>  
    </xsl:function>
</xsl:stylesheet>