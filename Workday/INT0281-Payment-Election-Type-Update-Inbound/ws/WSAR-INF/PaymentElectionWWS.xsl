<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:output method = "xml" indent="no"/>
    
  <xsl:param name="ee.id"/>    
        <xsl:param name="rp.PaymentRule"/>
        <xsl:param name="f.payment.type"/>
        <xsl:param name="rp.PaymentOrder"/>
         <xsl:param name="attr.ws.version"/>
        
        
      <xsl:template match="/">

        <env:Envelope xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
            xmlns:xs="http://www.w3.org/2001/XMLSchema"
            xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
            xmlns:wd="urn:com.workday/bsvc">

            <env:Body>
            
        <wd:Submit_Payment_Election_Enrollment_Request  
        			xmlns:wd="urn:com.workday/bsvc"
                    wd:version="{$attr.ws.version}">>
            <wd:Business_Process_Parameters>
                <wd:Auto_Complete>false</wd:Auto_Complete>
            </wd:Business_Process_Parameters>
            <wd:Payment_Election_Enrollment_Data>
                <wd:Role_ID_Reference>
                    <wd:ID wd:type="Employee_ID">
                        <xsl:value-of select ="$ee.id"/>
                    </wd:ID>
                </wd:Role_ID_Reference>
               
                    <wd:Payment_Election_Rule_Group_Data>
                        <wd:Payment_Election_Rule_Reference>
                            <wd:ID wd:type="Payment_Election_Rule_ID">
                                <xsl:value-of select="$rp.PaymentRule"/>
                            </wd:ID>
                        </wd:Payment_Election_Rule_Reference>
                        <wd:Payment_Election_Data>
                            <wd:Order><xsl:value-of select="$rp.PaymentOrder"/></wd:Order>
                            
                            <wd:Payment_Election_Rule_Reference>
                                <wd:ID wd:type="Payment_Election_Rule_ID">
                                    <xsl:value-of select="$rp.PaymentRule"/>
                                </wd:ID>
                            </wd:Payment_Election_Rule_Reference>
                            
                            <wd:Payment_Type_Reference>
                                <wd:ID wd:type="Payment_Type_ID">
                                    <xsl:value-of select="$f.payment.type"/>
                                </wd:ID>
                            </wd:Payment_Type_Reference>
                           
                                                  
		                   </wd:Payment_Election_Data> 
                    </wd:Payment_Election_Rule_Group_Data>
            </wd:Payment_Election_Enrollment_Data>
        </wd:Submit_Payment_Election_Enrollment_Request>
</env:Body>
</env:Envelope>
</xsl:template>
</xsl:stylesheet>