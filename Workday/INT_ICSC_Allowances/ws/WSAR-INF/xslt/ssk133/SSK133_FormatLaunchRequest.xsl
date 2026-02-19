<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:ssk="urn:com.workday.custom.ssk.common" 
	xmlns:wd="urn:com.workday/bsvc"
	exclude-result-prefixes="xsd ssk"
	version="3.0">
	
	<xsl:mode streamable="yes" on-no-match="shallow-skip"/>
   <xsl:mode streamable="no" on-no-match="shallow-skip" name="intsys"/>
   <xsl:mode streamable="no" on-no-match="shallow-skip" name="eib"/>
   <xsl:mode streamable="no" on-no-match="shallow-copy" name="replicate"/>
	
	<xsl:output method="xml" indent="no" encoding="UTF-8"/>
   
   <xsl:param name="inApiVersion" as="xsd:string"/>
   <xsl:param name="inIntegrationSystem" as="xsd:string"/>
   <xsl:param name="inIsTargetEIB" as="xsd:boolean"/>
   <xsl:param name="inIsTargetSSK" as="xsd:boolean"/>
   <xsl:param name="inValidateOnly" as="xsd:boolean"/>
   <xsl:param name="inDebugMode" as="xsd:boolean"/>
   <xsl:param name="inLogChainEvent" as="xsd:string?"/>
   
	<xsl:template match="/ssk:Parameters">
	   <soapenv:Envelope xmlns:wd="urn:com.workday/bsvc" xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/">
	      <soapenv:Header>
	         <wd:Workday_Common_Header>
	            <wd:Include_Reference_Descriptors_In_Response>true</wd:Include_Reference_Descriptors_In_Response>
	         </wd:Workday_Common_Header>
	      </soapenv:Header>
	      <soapenv:Body>
	         <xsl:element name="{if ($inIsTargetEIB) then 'wd:Launch_EIB_Request' else 'wd:Launch_Integration_Event_Request'}">
	            <xsl:attribute name="wd:version" select="$inApiVersion"/>
	            <wd:Integration_System_Reference>
	               <wd:ID wd:type="Integration_System_ID"><xsl:value-of select="$inIntegrationSystem"/></wd:ID>
	            </wd:Integration_System_Reference>
	            <xsl:choose>
	               <xsl:when test="$inIsTargetSSK">
   	               <xsl:call-template name="SSK"/>
	                  <xsl:apply-templates select="ssk:Parameter/copy-of()" mode="intsys"/>
	               </xsl:when>
	               <xsl:when test="$inIsTargetEIB">
	                  <xsl:apply-templates select="ssk:Parameter/copy-of()" mode="eib"/>
	               </xsl:when>
	               <xsl:otherwise>
	                  <xsl:apply-templates select="ssk:Parameter/copy-of()" mode="intsys"/>
	               </xsl:otherwise>
	            </xsl:choose>
	         </xsl:element>
	      </soapenv:Body>
	   </soapenv:Envelope>
	</xsl:template>
   
   <xsl:template name="SSK">
      <xsl:context-item use="absent"/>
      
      <wd:Integration_Launch_Parameter_Data>
         <wd:Launch_Parameter_Reference>
            <wd:ID wd:type="Launch_Parameter_Name" wd:parent_id="{$inIntegrationSystem}" wd:parent_type="Integration_System_ID">Run in Validation Mode</wd:ID>
         </wd:Launch_Parameter_Reference>
         <wd:Launch_Parameter_Value_Data>
            <wd:Boolean><xsl:value-of select="$inValidateOnly"/></wd:Boolean>
         </wd:Launch_Parameter_Value_Data>
      </wd:Integration_Launch_Parameter_Data>
      <wd:Integration_Launch_Parameter_Data>
         <wd:Launch_Parameter_Reference>
            <wd:ID wd:type="Launch_Parameter_Name" wd:parent_id="{$inIntegrationSystem}" wd:parent_type="Integration_System_ID">Run with Debug Logging</wd:ID>
         </wd:Launch_Parameter_Reference>
         <wd:Launch_Parameter_Value_Data>
            <wd:Boolean><xsl:value-of select="$inDebugMode"/></wd:Boolean>
         </wd:Launch_Parameter_Value_Data>
      </wd:Integration_Launch_Parameter_Data>
      <xsl:if test="not(empty($inLogChainEvent))">
         <wd:Integration_Launch_Parameter_Data>
            <wd:Launch_Parameter_Reference>
               <wd:ID wd:type="Launch_Parameter_Name" wd:parent_id="{$inIntegrationSystem}" wd:parent_type="Integration_System_ID">Log Aggregation Chain Event</wd:ID>
            </wd:Launch_Parameter_Reference>
            <wd:Launch_Parameter_Value_Data>
               <wd:Instance_Reference>
                  <wd:ID wd:type="WID"><xsl:value-of select="$inLogChainEvent"/></wd:ID>
               </wd:Instance_Reference>
            </wd:Launch_Parameter_Value_Data>
         </wd:Integration_Launch_Parameter_Data>
      </xsl:if>
   </xsl:template>
   
   <xsl:template match="ssk:Parameter" mode="intsys">
      <wd:Integration_Launch_Parameter_Data>
         <wd:Launch_Parameter_Reference>
            <wd:ID wd:type="Launch_Parameter_Name" wd:parent_id="{$inIntegrationSystem}" wd:parent_type="Integration_System_ID"><xsl:value-of select="ssk:Name"/></wd:ID>
         </wd:Launch_Parameter_Reference>
         <wd:Launch_Parameter_Value_Data>
            <xsl:choose>
               <xsl:when test="ssk:Type/text()/lower-case(.) = 'boolean'">
                  <wd:Boolean><xsl:value-of select="ssk:Value"/></wd:Boolean>
               </xsl:when>
               <xsl:when test="ssk:Type/text()/lower-case(.) = 'numeric'">
                  <wd:Numeric><xsl:value-of select="ssk:Value"/></wd:Numeric>
               </xsl:when>
               <xsl:when test="ssk:Type/text()/lower-case(.) = 'datetime'">
                  <wd:DateTime><xsl:value-of select="ssk:Value"/></wd:DateTime>
               </xsl:when>
               <xsl:when test="ssk:Type/text()/lower-case(.) = 'date'">
                  <wd:Date><xsl:value-of select="ssk:Value"/></wd:Date>
               </xsl:when>
               <xsl:when test="ssk:Type/text()/lower-case(.) = 'instance'">
                  <xsl:for-each select="ssk:Value">
                     <wd:Instance_Reference>
                        <wd:ID wd:type="{@ssk:type}"><xsl:value-of select="text()"/></wd:ID>
                     </wd:Instance_Reference>
                  </xsl:for-each>
               </xsl:when>
               <xsl:when test="ssk:Type/text()/lower-case(.) = 'enum'">
                  <xsl:for-each select="ssk:Value">
                     <wd:Instance_Reference>
                        <wd:ID wd:parent_id="{@ssk:type}" wd:parent_type="Integration_Enumeration_Definition_ID" wd:type="Integration_Enumeration_ID"><xsl:value-of select="text()"/></wd:ID>
                     </wd:Instance_Reference>
                  </xsl:for-each>
               </xsl:when>
               <xsl:otherwise>
                  <wd:Text><xsl:value-of select="ssk:Value"/></wd:Text>
               </xsl:otherwise>
            </xsl:choose>
         </wd:Launch_Parameter_Value_Data>
      </wd:Integration_Launch_Parameter_Data>
   </xsl:template>
   
   <xsl:template match="ssk:Parameter" mode="eib">
      <wd:Service_Component_Data>
         <xsl:element name="{if (exists(@ssk:serviceComponent)) then concat('wd:', @ssk:serviceComponent) else 'wd:Data_Source'}">true</xsl:element>
         <wd:Field_Override_Data>
            <wd:Field_Name><xsl:value-of select="ssk:Name"/></wd:Field_Name>
            <wd:Specify_Value_Data>
               <xsl:choose>
                  <xsl:when test="ssk:Type/text()/lower-case(.) = 'boolean'">
                     <wd:Boolean><xsl:value-of select="ssk:Value"/></wd:Boolean>
                  </xsl:when>
                  <xsl:when test="ssk:Type/text()/lower-case(.) = 'numeric'">
                     <wd:Numeric><xsl:value-of select="ssk:Value"/></wd:Numeric>
                  </xsl:when>
                  <xsl:when test="ssk:Type/text()/lower-case(.) = 'datetime'">
                     <wd:DateTime><xsl:value-of select="ssk:Value"/></wd:DateTime>
                  </xsl:when>
                  <xsl:when test="ssk:Type/text()/lower-case(.) = 'date'">
                     <wd:Date><xsl:value-of select="ssk:Value"/></wd:Date>
                  </xsl:when>
                  <xsl:when test="ssk:Type/text()/lower-case(.) = 'instance'">
                     <xsl:for-each select="ssk:Value">
                        <wd:Instance_Reference>
                           <wd:ID wd:type="{@ssk:type}"><xsl:value-of select="text()"/></wd:ID>
                        </wd:Instance_Reference>
                     </xsl:for-each>
                  </xsl:when>
                  <xsl:otherwise>
                     <wd:Text><xsl:value-of select="ssk:Value"/></wd:Text>
                  </xsl:otherwise>
               </xsl:choose>
            </wd:Specify_Value_Data>
         </wd:Field_Override_Data>
      </wd:Service_Component_Data>
   </xsl:template>
</xsl:stylesheet>
