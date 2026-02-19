<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
    xmlns:ws="urn:com.workday/workersync" xmlns:etv="urn:com.workday/etv"
    exclude-result-prefixes="xs xd ws etv" version="2.0">
    
    <xsl:output method="text"/>
    
    <xsl:param name="newline" select="'&#13;&#10;'"/>
    <xsl:param name="Emp_ID"/>
    
    <xsl:template match="ws:Worker">
        
        <xsl:variable name="errorList">
            <xsl:if test="ws:Personal/ws:Name_Data/ws:First_Name = '' or not(ws:Personal/ws:Name_Data/ws:First_Name)">
                <xsl:value-of select="'First Name'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if test="ws:Personal/ws:Name_Data/ws:Last_Name = '' or not(ws:Personal/ws:Name_Data/ws:Last_Name)">
                <xsl:value-of select="'Last Name'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if test="ws:Personal/ws:Gender = '' or not(ws:Personal/ws:Gender)">
                <xsl:value-of select="'Gender'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if test="ws:Personal/ws:Birth_Date = '' or not(ws:Personal/ws:Birth_Date)">
                <xsl:value-of select="'Birth Date'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if> 
            <xsl:if test="ws:Personal/ws:Marital_Status = '' or not(ws:Personal/ws:Marital_Status)">
                <xsl:value-of select="'Marital Status'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if> 
            <xsl:if test="ws:Personal/ws:Nationality = '' or not(ws:Personal/ws:Nationality)">
                <xsl:value-of select="'Nationality'"/>
                <xsl:value-of select="$newline"/>
            </xsl:if>
            <xsl:if test="count(ws:Related_Person) > 0">
                <xsl:for-each select="ws:Related_Person">
                    <xsl:if test="(ws:Name_Data/ws:First_Name = '' or not(ws:Name_Data/ws:First_Name)) and ws:Relationship/@ws:PriorValue =''">
                        <xsl:value-of select="concat('Related Person ',ws:Relationship,' First Name')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    <xsl:if test="(ws:Name_Data/ws:Last_Name = '' or not(ws:Name_Data/ws:Last_Name)) and ws:Relationship/@ws:PriorValue =''">
                        <xsl:value-of select="concat('Related Person ',ws:Relationship,' Last Name')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    <xsl:if test="(ws:Gender = '' or not(ws:Gender)) and ws:Relationship/@ws:PriorValue =''">
                        <xsl:value-of select="concat('Related Person ',ws:Relationship,' Gender')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    <xsl:if test="(ws:Birth_Date = '' or not(ws:Birth_Date)) and ws:Relationship/@ws:PriorValue =''">
                        <xsl:value-of select="concat('Related Person',ws:Relationship,' Birth Date')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    <!-- Relationship must be set  Peter Mburu - 04/25/2016-->
                    <xsl:if test="((ws:Relationship = '' or not(ws:Relationship))  and ws:Relationship/@ws:PriorValue ='')   or ws:Relationship='ex_spouse' or ws:Relationship='Trustee'">
                        <xsl:value-of select="concat('Related Person ',ws:Related_Person_ID, ' - ',ws:Relationship,' Relationship is missing or In-valid')"/>
                        <xsl:value-of select="$newline"/>
                    </xsl:if>
                    <!-- End  Peter Mburu - 04/25/2016- -->
                </xsl:for-each>
            </xsl:if>
        </xsl:variable>
        
        <xsl:if test="$errorList != ''">
            <xsl:value-of select="concat('Employee ',$Emp_ID,' - Required fields missing:',$newline)"/>
            <xsl:value-of select="$errorList"/>
        </xsl:if>
    </xsl:template>
    
</xsl:stylesheet>
