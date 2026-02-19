<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    xmlns:map="http://www.w3.org/2005/xpath-functions/map"
    exclude-result-prefixes="xs"
    version="3.0">
    
    
    <xsl:output indent="yes"/>
    
     <xsl:variable name="already.called" select="document('mctx:vars/saved.conditions')"/>
    
    <xsl:accumulator name="conditions"  as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
		<xsl:accumulator-rule match="wd:ID[@wd:type='Condition_Rule_ID']/text() | wd:Visibility_Rule_ID/text()">
			<xsl:variable name="ref.id" select="string(.)"/>
			<xsl:choose>
			    <xsl:when test="$ref.id and not($already.called/AlreadyCalled/wd:Request_References/wd:Condition_Rule_Reference[wd:ID[@wd:type='Condition_Rule_ID']=$ref.id])">
					<xsl:sequence select="map:put($value,$ref.id,'')"/>
				</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="$value"/>
			</xsl:otherwise>
			</xsl:choose>
			
		</xsl:accumulator-rule>
		
	
		
	</xsl:accumulator>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
    <xsl:mode streamable="no" name="in-memory"/>
    
   
    
    
    <xsl:template match="/">
         <wd:Get_Condition_Rules_Request>
            <wd:Request_References>
            <xsl:apply-templates/>
            
            <xsl:variable name="map" select="accumulator-after('conditions')"/>
					<xsl:for-each select="map:keys($map)">
						<wd:Condition_Rule_Reference>
							<wd:ID wd:type="Condition_Rule_ID"><xsl:value-of select="."/></wd:ID>
						</wd:Condition_Rule_Reference>
					</xsl:for-each>
            
            </wd:Request_References>
            </wd:Get_Condition_Rules_Request>          
    </xsl:template>
    
 
   <!--  
    <xsl:template match="wd:ID[@wd:type='Condition_Rule_ID']">
      
                <wd:Condition_Rule_Reference>
                    <xsl:copy-of select="."/>
                </wd:Condition_Rule_Reference>
           
    </xsl:template>
    -->
</xsl:stylesheet>