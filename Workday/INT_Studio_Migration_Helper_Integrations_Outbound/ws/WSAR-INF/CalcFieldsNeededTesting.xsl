<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="1.0">
    <xsl:variable name="tenantCalcFields" select="document('file:///X:\incoming\Integrations\patrick\Sas\sas6_config\d.b-Calc_Fields_sas6\d.b-Calc_Fields_sas6.xml')"/>
    <xsl:variable name="calcFieldsNeeded">
        <wd:root xmlns:wd="urn:com.workday/bsvc" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Total Pay - Currency as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Pay Frequency - Payroll as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Active Status as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Employee Type as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Contingent Worker Type as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Performance Review - Current as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Exempt as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Scheduled Weekly Hours as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Pay Frequency - Payroll as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Compensation Pay Range Name as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Total-Base-Pay-Amount as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Work Shift as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Contingent Worker Type as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Worker Type as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Worker Subtype Organization Code as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Time Type as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Global Static External Fields - CFINT-IPD-Global-Format Date-Reported-datetime</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Active Status as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - &gt;CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Terminated as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Workers Compensation Code as of Transaction Effective Date</wd:ID>
            <wd:ID wd:type="Calculated_Field_ID">Worker Event - CF-INT016.9-Lookup Value As Of Date-Worker Business Process-Termination Date as of Transaction Effective Date</wd:ID>
        </wd:root>
    </xsl:variable>
    
    <xsl:template match="/">
        <wd:root xmlns:wd="urn:com.workday/bsvc" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
            <xsl:for-each select="$calcFieldsNeeded/wd:root/wd:ID">
                <!-- Find the calc field in the calc fields and then spit out dependencies. One level worth.-->
                <xsl:copy-of select="."/>
            </xsl:for-each>
        </wd:root>
    </xsl:template>
</xsl:stylesheet>