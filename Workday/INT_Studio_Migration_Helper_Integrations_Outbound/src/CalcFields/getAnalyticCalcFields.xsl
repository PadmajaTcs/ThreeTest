<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="env" version="3.0">
    
    <xsl:output method="xml" indent="yes" />
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
  <!--  <xsl:template match="/">
        <xsl:variable name="nonDistinctList">
            <wd:temp_root>
                <xsl:for-each select="//wd:Analytic_Indicator[exists(//wd:ID[@wd:type='Calculated_Field_ID'])]">
                    
                    <xsl:for-each select="//wd:Analytic_Indicator_Data/wd:Display_Condition_Data/wd:External_Field_Reference[exists(wd:ID[@wd:type = 'Calculated_Field_ID'])]">
                        
                        <wd:Calculated_Field_Reference_ID>
                            <xsl:value-of select="wd:ID[@wd:type = 'Calculated_Field_ID']" />
                            
                        </wd:Calculated_Field_Reference_ID>
                        
                    </xsl:for-each>
                </xsl:for-each>
            </wd:temp_root>
        </xsl:variable>
        
        <!-\- limit the CF responses -\->
        <wd:temp_root>
            <xsl:for-each-group select="$nonDistinctList" group-by="wd:temp_root/wd:Calculated_Field_Reference_ID">
                
                <wd:Calculated_Field_Reference_ID>
                    <xsl:value-of select="current-grouping-key()" />
                </wd:Calculated_Field_Reference_ID>
                
            </xsl:for-each-group>
        </wd:temp_root>
    </xsl:template>-->
    
    <xsl:template match="/">
        
      
                <wd:Get_Calculated_Fields_Request>
                    
                    
                    <wd:Request_References>
                        <xsl:apply-templates/>
                        
                        
                    </wd:Request_References>
                    
                    <wd:Response_Filter>
                        <wd:Page>1</wd:Page>
                        <wd:Count>999</wd:Count>
                    </wd:Response_Filter>
                    <wd:Response_Group>
                        <wd:Include_Reference>1</wd:Include_Reference>
                        <wd:Include_Calculated_Field_Data>1</wd:Include_Calculated_Field_Data>
                    </wd:Response_Group>
                </wd:Get_Calculated_Fields_Request>
           
        <!-- 
			<xsl:for-each select="//wd:Calculated_Field_Data">
				<wd:Calculated_Field_Reference_ID>
					<xsl:value-of select="wd:Calculated_Field_Reference_ID"/>
				</wd:Calculated_Field_Reference_ID>
			</xsl:for-each>
-->
        
    </xsl:template>
    
    <xsl:template match="wd:Calculated_Field_Reference_ID">
        <wd:Calculated_Field_Reference_ID>
            <xsl:value-of select="." />
            
        </wd:Calculated_Field_Reference_ID>
    </xsl:template>
    
</xsl:stylesheet>
