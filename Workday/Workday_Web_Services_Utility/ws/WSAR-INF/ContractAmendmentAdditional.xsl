<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:wd="urn:com.workday/bsvc"
    xmlns:this="urn:this" exclude-result-prefixes="xs map this" version="3.0">

    <xsl:mode streamable="yes" on-no-match="shallow-copy"/>
    <xsl:strip-space elements="*"/>
    <xsl:output method="xml" indent="yes"/>

    <xsl:param name="p.Parameter1"/>
    <xsl:param name="p.Parameter2"/>
    <xsl:param name="p.Parameter3"/>
    <xsl:param name="p.Parameter4"/>
    <xsl:param name="p.Version"/>
    <xsl:param name="p.WID"/>

    <xsl:template match="wd:Customer_Contract_Data">
        <wd:Customer_Contract_Amendment_Data>
            <wd:Customer_Contract_Reference>
                <wd:ID wd:type="WID">
                    <xsl:value-of select="$p.WID"/>
                </wd:ID>
            </wd:Customer_Contract_Reference>
            <!--<wd:Customer_Contract_Change_without_Amendment>?</wd:Customer_Contract_Change_without_Amendment>-->
            <!--<wd:Incremental_Update>?</wd:Incremental_Update>-->
            <wd:Active_Amendment_Type_Reference>
                <!--Zero or more repetitions:-->
                <wd:ID wd:type="WID">
                    <xsl:value-of select="$p.Parameter1"/>
                </wd:ID>
            </wd:Active_Amendment_Type_Reference>
            <wd:Amendment_Effective_Date>
                <xsl:value-of select="$p.Parameter2"/>
            </wd:Amendment_Effective_Date>
            
            <xsl:if test="$p.Parameter3 != ''">
                <wd:Amendment_Signed_Date>
                    <xsl:value-of select="$p.Parameter3"/>
                </wd:Amendment_Signed_Date>
            </xsl:if>
            
            <xsl:if test="$p.Parameter4 != ''">
                <wd:Amendment_Description>
                    <xsl:value-of select="$p.Parameter4"/>
                </wd:Amendment_Description>
            </xsl:if>
            <!--<wd:Schedules_Exist_on_Customer_Contract>?</wd:Schedules_Exist_on_Customer_Contract>-->
            
            <wd:Customer_Contract_Data>
                <xsl:apply-templates select="*"/>
            </wd:Customer_Contract_Data>
        </wd:Customer_Contract_Amendment_Data>
    </xsl:template>

</xsl:stylesheet>
