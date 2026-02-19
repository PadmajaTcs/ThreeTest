<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="#all" version="3.0">

    <xsl:param name="p.web.service.version"/>

 <xsl:mode streamable="yes" on-no-match="shallow-skip"/>

    <xsl:output method="xml" indent="no"/>

    <xsl:template match="/">
    
                
                 <wd:Get_Accruals_Request>
                
                    <wd:Request_References>
                       <!-- 
                              <xsl:for-each select="env:Envelope/env:Body/wd:Get_Time_Off_Plans_Response/wd:Response_Data/wd:Time_Off_Plan/wd:Time_Off_Plan_Data/wd:Adds_to_Time_Off_Plan/wd:Accrual">
                            <wd:Accrual_Reference>
                                <wd:ID wd:type="Accrual_Code"><xsl:value-of select="wd:Calculation_Reference_Data/@wd:ID"/></wd:ID>
                            </wd:Accrual_Reference>
                        </xsl:for-each>
                        -->
                        <xsl:apply-templates/>
                    </wd:Request_References>
                      <wd:Response_Filter>
                         <wd:As_Of_Effective_Date><xsl:value-of select="current-date()"/></wd:As_Of_Effective_Date>
                         <wd:As_Of_Entry_DateTime><xsl:value-of select="current-dateTime()"/></wd:As_Of_Entry_DateTime>
                         <wd:Page>1</wd:Page>
                         <wd:Count>100</wd:Count>
                      </wd:Response_Filter>
                </wd:Get_Accruals_Request>
         
    </xsl:template>
    
    <xsl:template match="wd:Accrual">
    <wd:Accrual_Reference>
      <wd:ID wd:type="Accrual_Code"><xsl:value-of select="wd:Calculation_Reference_Data/@wd:ID"/></wd:ID>
   </wd:Accrual_Reference>
    </xsl:template>
    
</xsl:stylesheet>
