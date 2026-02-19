<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs" version="2.0">

    <xsl:output indent="yes"/>
    
    <xsl:param name="EmployeeID" />

    <xsl:template match="/">

        <env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:xsd="http://www.w3.org/2001/XMLSchema">
            <env:Body>
		        <wd:Get_Workers_Request xmlns:wd="urn:com.workday/bsvc" wd:version="v39.2">
		            <wd:Request_References>
		                <wd:Worker_Reference>
		                    <wd:ID wd:type="Employee_ID">
		                       <xsl:value-of select="$EmployeeID"/>
		                    </wd:ID>
		                </wd:Worker_Reference>
		            </wd:Request_References>
		            <wd:Response_Filter>
		                <wd:Page>1</wd:Page>
		                <wd:Count>1</wd:Count>
		            </wd:Response_Filter>
		            <wd:Response_Group>
		                <wd:Include_Personal_Information>true</wd:Include_Personal_Information>
		                <wd:Include_Employment_Information>true</wd:Include_Employment_Information>
		                <wd:Include_Qualifications>true</wd:Include_Qualifications>
		            </wd:Response_Group>
		        </wd:Get_Workers_Request>
            </env:Body>
        </env:Envelope>

    </xsl:template>
</xsl:stylesheet>
