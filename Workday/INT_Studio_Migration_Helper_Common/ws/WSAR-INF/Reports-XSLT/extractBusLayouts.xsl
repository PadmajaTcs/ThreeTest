<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:wd="urn:com.workday/bsvc"
	xmlns:map="http://www.w3.org/2005/xpath-functions/map"
	xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
	
	<xsl:output indent="yes"/>
	
	<xsl:param name="p.web.service.version"/>
	
	<!--<xsl:accumulator name="rpt.name" as="xs:string" initial-value="''" streamable="yes">
		<xsl:accumulator-rule match="wd:Tenanted_Report_Definition_Data/wd:Name/text()" select="."/>
	</xsl:accumulator>-->
	
	<xsl:accumulator name="reports" as="map(xs:string,xs:string)" initial-value="map{}" streamable="yes">
		<xsl:accumulator-rule match="wd:Tenanted_Report_Definition_Reference/wd:ID[@wd:type='WID']/text()">

			<!--<xsl:variable name="rpt.id" select="concat(@wd:parent_id,'-',string(.))"/>-->
			<xsl:sequence select="map:put($value,string(.),'')"/>
		</xsl:accumulator-rule>
	</xsl:accumulator>
	
	<xsl:mode streamable="yes" on-no-match="shallow-skip" use-accumulators="#all"/>
	<xsl:mode name="in-memory" on-no-match="shallow-copy" streamable="no" use-accumulators="#all"/>
	
	
	<!--<xsl:template match="wd:root">
		<wd:root>
			<xsl:copy-of select="@wd:version"/>
		</wd:root>
	</xsl:template>-->
	
	<xsl:template match="/">
		<wd:root wd:version="{$p.web.service.version}">
			<xsl:apply-templates/>
		</wd:root>
	</xsl:template>
	
	<xsl:template match="wd:Custom_Business_Form_Layout_Data">
		<xsl:apply-templates select="copy-of()" mode="in-memory"/>
	</xsl:template>
	
	
	<!--<xsl:template match="wd:Default_Layout_for_Custom_Report_Reference | wd:Layout_for_Custom_Report_Reference">
		<xsl:apply-templates select="copy-of()" mode="in-memory"/>
	</xsl:template>-->
	
	<xsl:template match="wd:Default_Layout_for_Custom_Report_Reference | wd:Layout_for_Custom_Report_Reference" priority="2" mode="in-memory">
		
		<!--<xsl:variable name="rpt.key" select="concat(wd:ID[@wd:type='Custom_Report_ID']/@wd:parent_id,'-',wd:ID[@wd:type='Custom_Report_ID'])"/>-->
		<xsl:variable name="rpt.key" select="wd:ID[@wd:type='WID']"/>
		
	<!--	<TEST><xsl:value-of select="$rpt.key"/></TEST>
		<xsl:variable name="map" select="accumulator-after('reports')"/>
		<map>
		<xsl:for-each select="map:keys($map)">
			<key><xsl:value-of select="."/></key>
		</xsl:for-each>
		</map>-->
			<xsl:if test="map:contains(accumulator-after('reports'),$rpt.key)">
	
				<xsl:element name="{name()}">
					<xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
				</xsl:element>

		</xsl:if>
	</xsl:template>
	
	

	
	<xsl:template match="wd:Custom_Business_Form_Layout_Token_Data" priority="2" mode="in-memory">
		<wd:Custom_Business_Form_Layout_Token_Data>
			<xsl:copy-of select="wd:Token_Name"/>
			<xsl:copy-of select="wd:Token_Value"/>
		</wd:Custom_Business_Form_Layout_Token_Data>
	</xsl:template>
	
	
	<xsl:template match="node()[wd:ID]" priority="1" mode="in-memory">
		<xsl:element name="{name()}">
		
			<!--   If there is more than one child wd:ID, copy them all except the WID
            If there is only one child of WID, copy it-->
			
			
			<xsl:choose>
				<xsl:when test="count(child::*[name()='wd:ID']) > 1">
					<xsl:copy-of select="wd:ID[@wd:type!='WID']"/>
				</xsl:when>
				<xsl:when test="count(child::*[name()='wd:ID']) = 1">
					<xsl:copy-of select="wd:ID"/>
				</xsl:when>
				
			</xsl:choose>
			
			<xsl:copy-of select="child::*[name()!='wd:ID']"/>
		</xsl:element>
	</xsl:template>
	
</xsl:stylesheet>