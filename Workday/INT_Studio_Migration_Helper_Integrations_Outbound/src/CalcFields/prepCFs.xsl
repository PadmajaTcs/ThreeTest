<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" 
	xmlns:map="http://www.w3.org/2005/xpath-functions/map"
xmlns:wd="urn:com.workday/bsvc" 
xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs map " version="3.0">

	<xsl:output method="xml" indent="yes"/>
	

	<xsl:variable name="already.called" select="document('mctx:vars/saved.cfs')"/>
	
	<xsl:variable name="already.called.x">
<AlreadyCalled>
			<wd:Request_References xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
				<wd:Calculated_Field_Reference>
					<wd:ID wd:type="WID">65dea578b6e901ac907d553010056a07</wd:ID>
					<wd:ID wd:type="Calculated_Field_ID">Role Assignment - CF DART CP-0015 TF Role Assignment Has Role Assigned To  Exceed Threshold</wd:ID>
				</wd:Calculated_Field_Reference>
				<wd:Calculated_Field_Reference>
					<wd:ID wd:type="WID">65dea578b6e901d47e804a6610056d07</wd:ID>
					<wd:ID wd:type="Calculated_Field_ID">DAX_TF_Field_Name_Contains_Do_Not_Use</wd:ID>
				</wd:Calculated_Field_Reference>
			
			</wd:Request_References>
</AlreadyCalled>
	</xsl:variable>
	
	<xsl:accumulator name="calc.fields"  as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
		<xsl:accumulator-rule match="wd:Calculated_Field_Reference_ID/text() | wd:ID[@wd:type='Calculated_Field_ID']/text() ">
			<xsl:variable name="ref.id" select="string(.)"/>
			<xsl:choose>
				<xsl:when test="$ref.id and not($already.called/AlreadyCalled/wd:Request_References/wd:Calculated_Field_Reference[wd:ID[@wd:type='Calculated_Field_ID']=$ref.id])">
					<xsl:sequence select="map:put($value,$ref.id,'')"/>
				</xsl:when>
			<xsl:otherwise>
				<xsl:sequence select="$value"/>
			</xsl:otherwise>
			</xsl:choose>
			
		</xsl:accumulator-rule>
		
	
		
	</xsl:accumulator>
	
	<xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
<xsl:mode name="calc-ref" streamable="yes"/>

<xsl:template match="/">
	<xsl:apply-templates/>
	<env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/" xmlns:wd="urn:com.workday/bsvc">
		<env:Header/>
		<env:Body>
			<wd:Get_Calculated_Fields_Request>
				
				
				<wd:Request_References>
					
					<xsl:variable name="map" select="accumulator-after('calc.fields')"/>
					<xsl:for-each select="map:keys($map)">
						<wd:Calculated_Field_Reference>
							<wd:ID wd:type="Calculated_Field_ID"><xsl:value-of select="."/></wd:ID>
						</wd:Calculated_Field_Reference>
					</xsl:for-each>
					
					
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
		</env:Body>
	</env:Envelope>
		
	
</xsl:template>


	
	
</xsl:stylesheet>
