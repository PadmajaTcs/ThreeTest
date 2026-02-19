<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
	xmlns:bsvc="urn:com.workday/bsvc"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:lp="urn:com.workday.ps/launchparameters"
    xmlns:intsys="urn:com.workday.ps/integrationsystems"
    xmlns:wtag="urn:com.workday.ps/integrationworktags"
    xmlns:mdti="urn:com.workday/multiDocumentTransform/Input">
	
	<!--
		This utility XSLT can be used to handle the collection of launch parameter and integration system information.  These are passed through
		tunnelled template parameters named MdtLaunchParameters, LaunchParameters, IntegrationSystems and IntegrationWorktagMappings from which you can
		access the data
		-->
    
	<xsl:template match="mdti:Input">
		<xsl:iterate select="*">
			<xsl:param name="MdtLaunchParameters" as="item()?"/>
			<xsl:param name="IntegationEvents" as="item()?"/>
			<xsl:param name="IntegrationSystems" as="item()*"/>
			<xsl:param name="IntegrationWorktagMappings" as="item()*"/>
			
			<xsl:choose>
				<xsl:when test="self::mdti:MdtLaunchParameters">
					<xsl:next-iteration>
						<xsl:with-param name="MdtLaunchParameters" select="snapshot()"/>
					</xsl:next-iteration>
				</xsl:when>
				
				<xsl:when test="self::mdti:IntegationEvents">
					<xsl:next-iteration>
						<xsl:with-param name="MdtLaunchParameters" select="$MdtLaunchParameters"/>
						<xsl:with-param name="IntegationEvents" select="snapshot()"/>
					</xsl:next-iteration>
				</xsl:when>
				
				<xsl:when test="self::mdti:IntegrationSystems">
					<xsl:next-iteration>
						<xsl:with-param name="MdtLaunchParameters" select="$MdtLaunchParameters"/>
						<xsl:with-param name="IntegationEvents" select="$IntegationEvents"/>
						<xsl:with-param name="IntegrationSystems" select="snapshot()"/>
					</xsl:next-iteration>
				</xsl:when>
				
				<xsl:when test="self::mdti:WorktagMappings">
					<xsl:next-iteration>
						<xsl:with-param name="MdtLaunchParameters" select="$MdtLaunchParameters"/>
						<xsl:with-param name="IntegationEvents" select="$IntegationEvents"/>
						<xsl:with-param name="IntegrationSystems" select="$IntegrationSystems"/>
						<xsl:with-param name="IntegrationWorktagMappings" select="snapshot()"/>
					</xsl:next-iteration>
				</xsl:when>
				
				<!--
					Otherwise we must have reached the mdti:Files element which contains the information for all the input files.
				-->
				<xsl:otherwise>
					<xsl:apply-templates select=".">
						<xsl:with-param name="MdtLaunchParameters" select="$MdtLaunchParameters" tunnel="yes"/>
						<xsl:with-param name="IntegationEvents" select="$IntegationEvents" tunnel="yes"/>
						<xsl:with-param name="IntegrationSystems" select="$IntegrationSystems" tunnel="yes"/>
						<xsl:with-param name="IntegrationWorktagMappings" select="$IntegrationWorktagMappings" tunnel="yes"/>
					</xsl:apply-templates>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:iterate>
	</xsl:template>
	
	<!--
		Helper Functions for accessing launch parameters and associated information on the integration event
		-->
	
	<!--
        Get sequence generator value by name from any integration service.  An error will be generated if
        multiple sequence generators with the same name exist
        -->
	
	<xsl:function name="lp:getSequencedValue" as="xs:string?">
		<xsl:param name="lp" as="element()+"/>
		<xsl:param name="name" as="xs:string"/>
		<xsl:sequence select="lp:getValueForSequenceData($lp/bsvc:Integration_Service_Generated_Sequence_Data, $name)"/>
	</xsl:function>
	
	<!-- 
        Get sequence generator value by name from an integration service specified by name
    -->
	
	<xsl:function name="lp:getSequencedValue" as="xs:string?">
		<xsl:param name="lp" as="element()+"/>
		<xsl:param name="serviceName" as="xs:string"/>
		<xsl:param name="name" as="xs:string"/>
		<xsl:sequence select="lp:getValueForSequenceData($lp/bsvc:Integration_Service_Generated_Sequence_Data[bsvc:Integration_Service_Reference/bsvc:ID[@bsvc:type=('Workday_Integration_Service_Name','Integration_Service_Name')] = $serviceName], $name)"/>
	</xsl:function>
	
	<!--
        Retrieve the text value for a single-instance launch parameter with a given service name.
        
        An error will be reported if there is more than one matching parameter
        -->
	
	<xsl:function name="lp:getSimpleData" as="xs:string?">
		<xsl:param name="lp" as="element()+"/>
		<xsl:param name="label" as="xs:string?"/>
		<xsl:sequence select="lp:getParameterData($lp, $label)/*[self::bsvc:Text | self::bsvc:Boolean | self::bsvc:Date][1]/xs:string(.)"/>
	</xsl:function>
	
	<!--
        Retrieve the text value for a single-instance launch parameter for a parameter with given service name and label
        
        An error will be reported if there is more than one matching parameter
        -->
	
	<xsl:function name="lp:getSimpleData" as="xs:string?">
		<xsl:param name="lp" as="element()+"/>
		<xsl:param name="serviceName" as="xs:string"/>
		<xsl:param name="label" as="xs:string?"/>
		<xsl:sequence select="lp:getParameterData($lp, $serviceName, $label)/*[self::bsvc:Text | self::bsvc:Boolean | self::bsvc:Date][1]/xs:string(.)"/>
	</xsl:function>
	
	<!--
        Retrieve a sequence of Integration_Runtime_Parameter_Data elements for parameters with the specified label.
        -->
	
	<xsl:function name="lp:getParameterData" as="element()*">
		<xsl:param name="lp" as="element()+"/>
		<xsl:param name="label" as="xs:string"/>
		<xsl:sequence select="$lp/bsvc:Integration_Runtime_Parameter_Data[bsvc:Parameter_Name/@bsvc:Label=$label]"/>
	</xsl:function>
	
	<!--
        Retrieve a sequence of Integration_Runtime_Parameter_Data elements for parameters with the specified label in the given service
        -->
	
	<xsl:function name="lp:getParameterData" as="element()*">
		<xsl:param name="lp" as="element()+"/>
		<xsl:param name="serviceName" as="xs:string"/>
		<xsl:param name="label" as="xs:string"/>
		<xsl:sequence select="$lp/bsvc:Integration_Runtime_Parameter_Data[bsvc:Parameter_Name/@bsvc:Label=$label and bsvc:Launch_Configurable_Name = $serviceName]"/>
	</xsl:function>
	
	<!--
        Get a reference ID from a named launch parameter.  If multiple instances are available then the function returns a sequence of those values
        -->
	
	<xsl:function name="lp:getReferenceData" as="xs:string*">
		<xsl:param name="lp" as="element()+"/>
		<xsl:param name="label" as="xs:string"/>
		<xsl:param name="idtype" as="xs:string"/>
		
		<xsl:sequence select="lp:getParameterData($lp, $label)/bsvc:Instance_Set_Reference/bsvc:ID[@bsvc:type=$idtype]/xs:string(.)"/>
	</xsl:function>
	
	<xsl:function name="lp:getSentOn" as="xs:string*">
		<xsl:param name="lp" as="element()+"/>
		<xsl:sequence select="$lp/bsvc:Sent_On"/>
	</xsl:function>
	
	<!--
        Obtain the sequence value for a sequence generator given the Integration_Service_Generated_Sequence_Data element(s) from the launch event that potentially hold the
        named sequence generator
        -->
	<xsl:function name="lp:getValueForSequenceData" as="xs:string?">
		<xsl:param name="sequenceGenerator" as="element(bsvc:Integration_Service_Generated_Sequence_Data)*"/>
		<xsl:param name="name" as="xs:string"/>
		<xsl:sequence select="$sequenceGenerator/bsvc:Integration_Sequencer_Generated_Sequence_Data[bsvc:Integration_Sequencer_Reference/bsvc:ID[@bsvc:type=('Workday_Integration_Sequencer_Name','Integration_Sequencer_Name')]=$name]/xs:string(bsvc:Sequenced_Value)"/>
	</xsl:function>
	
	<xsl:function name="lp:getRuntimeParameters" as="element(bsvc:Integration_Runtime_Parameter_Data)*">
		<xsl:param name="label"/>
	</xsl:function>
	
	<!--
			Integration system functions.
			
			These functions are intended to perform a similar task to the intsys helper functions available in MVEL and XSLT extension functions.  They
			do so in a pure-XSLT fashion so that they can be used within external tools such as OxygenXML.
		-->
	
	<!--
    We declare keys so as to give the XPath engine the opportunity to build indexes to the attributes and maps which we are inspecting
    -->
	
	<xsl:key name="IntService" match="bsvc:Integration_System_Data/bsvc:Integration_Service_Data" use="xs:string(bsvc:Integration_Service_Reference/bsvc:ID[@bsvc:type='Integration_Service_Name'])"/>
	<xsl:key name="IntAttr" match="bsvc:Integration_System_Data/bsvc:Integration_Attributes_Data/bsvc:Integration_Attribute_Data" use="xs:string(bsvc:Integration_Attribute_Name)"/>
	<xsl:key name="IntMap" match="bsvc:Integration_System_Data/bsvc:Integration_Maps_Data/bsvc:Integration_Map_Data" use="xs:string(bsvc:Integration_Map_Name)"/>
	<xsl:key name="MapTextValues" match="bsvc:Integration_Map_Value_Data" use="xs:string(bsvc:Internal_Value_Data/bsvc:Text)"/>
	<xsl:key name="MapExtValues" match="bsvc:Integration_Map_Value_Data" use="xs:string(bsvc:External_Value_Data/bsvc:Text)"/>
	<!-- 
	  We can't set up a key on multiple lookup values but we can let it build an index on all ID values and then check the idtype when we return the values using the key function
	-->
	<xsl:key name="MapRefIds" match="bsvc:Integration_Map_Value_Data" use="bsvc:Internal_Value_Data/bsvc:Instance_Reference/bsvc:ID/xs:string(.)"/>
	
	<!--
	    All lookup functions work on a sequence of Integration_System elements.  In the normal case there will only be a single
	    Integration_System element but our functions will work across multiple integration systems in order to cope with the need
	    to perform lookups across all of them.
	    
	    If the service is present in multiple integrtion systems then the function will return true if it is enabled in at least
	    one of them
    -->
	
	<xsl:function name="intsys:isServiceEnabled" as="xs:boolean">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)+"/>
		<xsl:param name="service_name" as="xs:string"/>
		
		<xsl:sequence select="exists( for $is in $intsys return key('IntService', $service_name, $intsys)/bsvc:Enabled[xs:boolean(.)])"/>
	</xsl:function>
	
	<!--
    Returns the attribute value.  What is returned depends on whether the named attribute was found and the type of the data.
    If the attribute is not found or has no value then an empty sequence is returned
    If the attribute has an atomic type then that is returned
    If the attribute is a reference type then a sequence of the reference values are returned.
    If the attribute is present in multiple services then a sequence of the values held in those services are returned
    -->
	
	<xsl:function name="intsys:getAttribute" as="element(bsvc:Integration_Attribute_Value_Data)*">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)+"/>
		<xsl:param name="attr_name"/>
		
		<xsl:sequence select="for $is in $intsys return key('IntAttr', $attr_name, $intsys)/bsvc:Integration_Attribute_Value_Data"/>
	</xsl:function>
	
	<xsl:function name="intsys:getAttributeValue" as="xs:string*">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)+"/>
		<xsl:param name="attr_name"/>
		
		<xsl:sequence select="intsys:getAttribute($intsys,$attr_name)/bsvc:Text/xs:string(.)"/>
	</xsl:function>
	
	<!--
    Retrieve the integration attribute value as a boolean.  No value is returned for
    integration attributes which are not booleans.
    -->
	
	<xsl:function name="intsys:getAttributeValueAsBoolean" as="xs:boolean*">
		<xsl:param name="intsys" as="element()+"/>
		<xsl:param name="attr_name"/>
		
		<xsl:sequence select="intsys:getAttribute($intsys,$attr_name)/bsvc:Boolean/xs:boolean(.)"/>
	</xsl:function>
	
	<xsl:function name="intsys:getAttributeValueAsDate" as="xs:date*">
		<xsl:param name="intsys" as="element()+"/>
		<xsl:param name="attr_name"/>
		
		<xsl:sequence select="intsys:getAttribute($intsys,$attr_name)/bsvc:Date/xs:date(.)"/>        
	</xsl:function>
	
	<xsl:function name="intsys:getAttributeValueAsDateTime" as="xs:dateTime*">
		<xsl:param name="intsys" as="element()+"/>
		<xsl:param name="attr_name"/>
		
		<xsl:sequence select="intsys:getAttribute($intsys,$attr_name)/bsvc:DateTime/xs:dateTime(.)"/>        
	</xsl:function>
	
	<xsl:function name="intsys:getAttributeValueAsInstance" as="element(bsvc:Instance_Reference)*">
		<xsl:param name="intsys" as="element()+"/>
		<xsl:param name="attr_name"/>
		
		<xsl:sequence select="intsys:getAttribute($intsys,$attr_name)/bsvc:Instance_Reference"/>        
	</xsl:function>
	
	<xsl:function name="intsys:getAttributeValueAsID" as="xs:string*">
		<xsl:param name="intsys" as="element()+"/>
		<xsl:param name="attr_name" as="xs:string"/>
		<xsl:param name="idtype" as="xs:string"/>
		
		<xsl:sequence select="intsys:getAttribute($intsys,$attr_name)/bsvc:Instance_Reference/bsvc:ID[@bsvc:type=$idtype]/xs:string(.)"/>        
	</xsl:function>
	
	<!--
    	Get Attribute values for a specific service
    -->
	
	<xsl:function name="intsys:getAttribute" as="element(bsvc:Integration_Attribute_Value_Data)*">
		<xsl:param name="intsys" as="element()+"/>
		<xsl:param name="service_name" as="xs:string"/>
		<xsl:param name="attr_name" as="xs:string"/>
		
		<xsl:sequence select="for $is in $intsys return key('IntAttr', $attr_name, $is)[bsvc:Integration_Attribute_Reference/bsvc:ID[@bsvc:parent_type='Integration_Service_Name' and @bsvc:parent_id=$service_name]]/bsvc:Integration_Attribute_Value_Data"/>
	</xsl:function>
	
	<xsl:function name="intsys:AsBoolean" as="xs:boolean">
		<xsl:param name="elt" as="element()?"/>
		
		<xsl:sequence select="xs:boolean($elt/bsvc:Boolean)"/>
	</xsl:function>
	
	<xsl:function name="intsys:AsString" as="xs:string">
		<xsl:param name="elt" as="element()?"/>
		
		<xsl:sequence select="xs:string($elt/bsvc:Text)"/>
	</xsl:function>
	
	<xsl:function name="intsys:AsInstance" as="element()?">
		<xsl:param name="elt" as="element()?"/>
		
		<xsl:sequence select="$elt/bsvc:Instance_Reference"/>
	</xsl:function>
	
	<!--
	    Lookup an external integration map value based on the internal value.  Note that the behavior of this function differs slightly from the ParsedIntegrationSystem
	    approach in that the default value will not be returned if there is a matching internal value.
    -->
	
	<xsl:function name="intsys:mapLookup" as="element()*">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)*"/>
		<xsl:param name="mapName" as="xs:string"/>
		<xsl:param name="internalValue" as="xs:string"/>
		
		<xsl:sequence select="for $map in intsys:getMap($intsys, $mapName) return
			let $value := key('MapTextValues',$internalValue, $map) return
			if (exists($value)) then
				$value/bsvc:External_Value_Data
			else
				$map/bsvc:Default_Value_Data"/>
	</xsl:function>
	
	<xsl:function name="intsys:mapLookupAsString" as="xs:string?">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)*"/>
		<xsl:param name="mapName" as="xs:string"/>
		<xsl:param name="internalValue" as="xs:string"/>
		
		<xsl:sequence select="intsys:AsString(intsys:mapLookup($intsys, $mapName, $internalValue))"/>
	</xsl:function>
	
	<!--
		Returns a sequence of maps
		-->

	<xsl:function name="intsys:getMap" as="element()*">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)*"/>
		<xsl:param name="mapName" as="xs:string"/>
		<xsl:sequence select="for $is in $intsys return key('IntMap',$mapName, $is)"/>
	</xsl:function>
	
	<!--
    	Lookup and external integration map value based on an internal instance reference ID
    -->
	
	<xsl:function name="intsys:mapLookup" as="element()*">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)*"/>
		<xsl:param name="mapName" as="xs:string"/>
		<xsl:param name="idtype" as="xs:string"/>
		<xsl:param name="internalValue" as="xs:string"/>
		
		<xsl:sequence select="for $map in intsys:getMap($intsys,$mapName) return
				let $value := key('MapRefIds',$internalValue, $map)[bsvc:Internal_Value_Data/bsvc:Instance_Reference/bsvc:ID[@bsvc:type=$idtype and .=$internalValue]] return
				if (exists($value)) then
					$value/bsvc:External_Value_Data
				else
					$map/bsvc:Default_Value_Data"/>
	</xsl:function>
	
	<xsl:function name="intsys:mapLookupAsString" as="xs:string?">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)*"/>
		<xsl:param name="mapName" as="xs:string"/>
		<xsl:param name="idtype" as="xs:string"/>
		<xsl:param name="internalValue" as="xs:string"/>
		
		<xsl:sequence select="intsys:mapLookup($intsys, $mapName, $idtype, $internalValue)/xs:string(bsvc:Text)"/>
	</xsl:function>
	
	<xsl:function name="intsys:mapReverseLookup" as="element()*">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)+"/>
		<xsl:param name="mapName" as="xs:string"/>
		<xsl:param name="externalValue" as="xs:string"/>
		
		<xsl:sequence select="for $map in intsys:getMap($intsys,$mapName) return key('MapExtValues',$externalValue, $map)/bsvc:Internal_Value_Data"/>
		
	</xsl:function>
	
	<xsl:function name="intsys:mapReverseLookupAsString" as="xs:string*">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)+"/>
		<xsl:param name="mapName" as="xs:string"/>
		<xsl:param name="externalValue" as="xs:string"/>
		
		<xsl:sequence select="intsys:mapReverseLookup($intsys, $mapName, $externalValue)/bsvc:Text/xs:string(.)"/>
	</xsl:function>
	
	<xsl:function name="intsys:mapReverseLookupAsInstance" as="element()*">
		<xsl:param name="intsys" as="element(bsvc:Integration_System)+"/>
		<xsl:param name="mapName" as="xs:string"/>
		<xsl:param name="externalValue" as="xs:string"/>
		
		<xsl:sequence select="intsys:mapReverseLookup($intsys, $mapName, $externalValue)/bsvc:Instance_Reference"/>
	</xsl:function>
	
	<!--
		Helper functions for accessing integration worktag lookups
		-->
	
	<!--
		Key function definition for locating an integration worktag mapping given the reference ID of the worktag mapping
		-->
	<xsl:key name="WorktagMapping" match="bsvc:Integration_Worktag_Mapping" use="bsvc:Integration_Worktag_Mapping_Reference/bsvc:ID[@bsvc:type='Integration_Worktag_Mapping_ID']"/>

	<!--
		Key function definition for looking up an integration worktag reference from an external code
		-->
	
	<xsl:key name="WorktagFromExternal" match="bsvc:Integration_Worktag_Mapping_Data/bsvc:Mapping_Detail" use="bsvc:External_Code"/>
	
	<!--
		Key function definition for looking up an integration worktag external code given a WID
		-->
	
	<xsl:key name="WorktagExternalFromWID" match="bsvc:Integration_Worktag_Mapping_Data/bsvc:Mapping_Detail" use="bsvc:Worktag_Reference/bsvc:ID[@bsvc:type='WID']"/>
	
	<!--
		Retrieve the Integration_Worktag_Mapping given an integration worktag mapping ID
		
		The function will generate an error if no worktag mapping is found.  surround this call with try-catch if you do not wish to terminate the
		processing in this case
		
		-->
	
	<xsl:function name="wtag:GetIntegrationWorktagMapping" as="element()?">
		<xsl:param name="integration_worktag_mappings" as="element()*"/>
		<xsl:param name="name"/>
		<xsl:variable name="mapping" select="key('WorktagMapping',$name,$integration_worktag_mappings)"/>
		
		<xsl:if test="not(exists($mapping))">
			<xsl:message terminate="yes" error-code="wtag:Integration_Worktag_Map_Not_Found" select="'Integraton Worktag map' || $name || ' not found'"/>
		</xsl:if>
		
		<xsl:sequence select="$mapping"/>
		
	</xsl:function>
	
	<!--
		Generates a map to provide access to external codes based on the worktag reference ID
		-->
	
	<xsl:function name="wtag:GenerateExternalCodeMap" as="map(xs:string,xs:string)">
		<xsl:param name="integration_worktag_mapping" as="element(bsvc:Integration_Worktag_Mapping)?"/>
		<xsl:param name="idtype" as="xs:string"/>
		
		<xsl:variable name="external_code_map" as="map(xs:string,xs:string)">
			<xsl:map>
				<xsl:for-each select="$integration_worktag_mapping/bsvc:Integration_Worktag_Mapping_Data/bsvc:Mapping_Detail[bsvc:Worktag_Reference/bsvc:ID[@bsvc:type=$idtype]]">
					<xsl:map-entry key="xs:string(bsvc:Worktag_Reference/bsvc:ID[@bsvc:type=$idtype])" select="xs:string(bsvc:External_Code)"/>
				</xsl:for-each>
			</xsl:map>
		</xsl:variable>
		
		<xsl:sequence select="$external_code_map"/>
	</xsl:function>
	
	<!--
		Lookup a 
		-->
	
	<xsl:function name="wtag:LookupExternalCode" as="xs:string">
		<xsl:param name="integration_worktag_mapping" as="element(bsvc:Integration_Worktag_Mapping)"/>
		<xsl:param name="wid" as="xs:string?"/>
		
		<xsl:sequence select="key('WorktagExternalFromWID', $wid, $integration_worktag_mapping)/bsvc:External_Code/xs:string(.)"/>
	</xsl:function>
	
	<!--
		Lookup a Worktag_Reference based on a given External Code
		-->
	
	<xsl:function name="wtag:LookupReference" as="element()">
		<xsl:param name="integration_worktag_mapping" as="element(bsvc:Integration_Worktag_Mapping)"/>
		<xsl:param name="external_code" as="xs:string"/>
		<xsl:sequence select="key('WorktagFromExternal', $external_code, $integration_worktag_mapping)/bsvc:Worktag_Reference"/>
	</xsl:function>
</xsl:stylesheet>