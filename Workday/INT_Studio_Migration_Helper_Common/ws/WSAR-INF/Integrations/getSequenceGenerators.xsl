<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"  xmlns:wd="urn:com.workday/bsvc" version="3.0">

	<xsl:param name="p.web.service.version"/>
   <xsl:param name="getAllIntSys"/>
   
    <xsl:output method="xml" indent="no"/>


<xsl:mode streamable="yes" on-no-match="shallow-skip"/>

    <xsl:template match="/">
     
                <wd:Get_Sequence_Generators_Request>
       <!--         <xsl:if test="$getAllIntSys=false()">-->
                    <wd:Request_References>
                   
                        <xsl:apply-templates/>
                    </wd:Request_References>
         <!--            </xsl:if> -->
				
                </wd:Get_Sequence_Generators_Request>
      
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='Sequence_Generator_ID'] ">
        <wd:Sequence_Generator_Reference>
            <!--Zero or more repetitions:-->
            <wd:ID wd:type="Sequence_Generator_ID"><xsl:value-of select="."/></wd:ID>
        </wd:Sequence_Generator_Reference>
    </xsl:template>
</xsl:stylesheet>
