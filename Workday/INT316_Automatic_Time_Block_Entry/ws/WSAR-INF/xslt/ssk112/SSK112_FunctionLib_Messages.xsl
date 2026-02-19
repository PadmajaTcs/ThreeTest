<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema"
	xmlns:wd="urn:com.workday/bsvc" 
	xmlns:ssk="urn:com.workday.custom.ssk.common" 
	exclude-result-prefixes="xsd ssk wd"
    version="3.0">
    
	<xsl:variable name="sskRegexAmpersand" as="xsd:string" select="'&amp;'"/>
	<xsl:variable name="sskRegexApostrophe" as="xsd:string">'</xsl:variable>
	<xsl:variable name="sskRegexQuotes" as="xsd:string" select="'&quot;'"/>
	<xsl:variable name="sskRegexGreaterThan" as="xsd:string" select="'&gt;'"/>
	<xsl:variable name="sskRegexLessThan" as="xsd:string" select="'&lt;'"/>
	
	<xsl:variable name="sskAmpersandDoubleEscape" as="xsd:string" select="'&amp;amp;'"/>
	<xsl:variable name="sskApostropheDoubleEscape" as="xsd:string" select="'&amp;apos;'"/>
	<xsl:variable name="sskQuotesDoubleEscape" as="xsd:string" select="'&amp;quot;'"/>
	<xsl:variable name="sskGreaterThanDoubleEscape" as="xsd:string" select="'&amp;gt;'"/>
	<xsl:variable name="sskLessThanDoubleEscape" as="xsd:string" select="'&amp;lt;'"/>
	
	<xsl:function name="ssk:cleanStringForXml" as="xsd:string?">
		<xsl:param name="v" as="xsd:string?"/>
		
    	<xsl:value-of select="if (empty($v)) then $v else replace(replace(replace(replace(replace($v, $sskRegexAmpersand, $sskAmpersandDoubleEscape), $sskRegexQuotes, $sskQuotesDoubleEscape), $sskRegexGreaterThan, $sskGreaterThanDoubleEscape), $sskRegexLessThan, $sskLessThanDoubleEscape), $sskRegexApostrophe, $sskApostropheDoubleEscape)"/>
    </xsl:function>
    
	<xsl:function name="ssk:getIdForMessageExcludeWID" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		
		<xsl:sequence select="ssk:getIdForMessageExcludeWID($referenceObject, '', '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdForMessageExcludeWID" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getIdForMessageExcludeWID($referenceObject, $defaultValue, '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdForMessageExcludeWID" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getIdForMessageExcludeWID($referenceObject, $defaultValue, $prependText, '')"/>
	</xsl:function>

	<xsl:function name="ssk:getIdForMessageExcludeWID" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		<xsl:param name="appendText" as="xsd:string?"/>
		
		<xsl:sequence select="let $id := $referenceObject/wd:ID[@wd:type!='WID'][last()] 
			return if (empty($id)) 
				then if (empty($defaultValue)) then '' else $defaultValue
				else concat($prependText, $id/@wd:type, ' = ', $id/xsd:string(.), $appendText)
		"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdsForMessageExcludeWID" as="xsd:string">
		<xsl:param name="referenceObjects" as="node()*"/>
		
		<xsl:sequence select="ssk:getIdsForMessageExcludeWID($referenceObjects, '', '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdsForMessageExcludeWID" as="xsd:string">
		<xsl:param name="referenceObjects" as="node()*"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getIdsForMessageExcludeWID($referenceObjects, $defaultValue, '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdsForMessageExcludeWID" as="xsd:string">
		<xsl:param name="referenceObjects" as="node()*"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getIdsForMessageExcludeWID($referenceObjects, $defaultValue, $prependText, '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdsForMessageExcludeWID" as="xsd:string">
		<xsl:param name="referenceObjects" as="node()*"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		<xsl:param name="appendText" as="xsd:string?"/>
		
		<xsl:sequence select="if (empty($referenceObjects)) 
			then if (empty($defaultValue)) then '' else $defaultValue
			else let $v := fold-right(
				$referenceObjects, 
				$appendText, 
				function($next, $accum){
					let $id := $next/wd:ID[@wd:type!='WID'][last()] 
					return concat(' ', $id/@wd:type, ' = ', $id/xsd:string(.), $accum)
				}
			) return concat($prependText, substring($v, 2))
		"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdForMessage" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		<xsl:param name="idType" as="xsd:string"/>
		
		<xsl:sequence select="ssk:getIdForMessage($referenceObject, $idType, '', '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdForMessage" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		<xsl:param name="idType" as="xsd:string"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getIdForMessage($referenceObject, $idType, $defaultValue, '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdForMessage" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		<xsl:param name="idType" as="xsd:string"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getIdForMessage($referenceObject, $idType, $defaultValue, $prependText, '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getIdForMessage" as="xsd:string">
		<xsl:param name="referenceObject" as="node()?"/>
		<xsl:param name="idType" as="xsd:string"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		<xsl:param name="appendText" as="xsd:string?"/>
		
		<xsl:sequence select="let $id := $referenceObject/wd:ID[@wd:type=$idType][last()] 
			return if (empty($id)) 
				then if (empty($defaultValue)) then '' else $defaultValue 
				else concat($prependText, $id/@wd:type, ' = ',$id/xsd:string(.), $appendText)
		"/>
	</xsl:function>
	
	<xsl:function name="ssk:getMessageText" as="xsd:string">
		<xsl:param name="data" as="node()?"/>
		
		<xsl:sequence select="ssk:getMessageText($data, '', '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getMessageText" as="xsd:string">
		<xsl:param name="data" as="node()?"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getMessageText($data, $defaultValue, '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getMessageText" as="xsd:string">
		<xsl:param name="data" as="node()?"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getMessageText($data, $defaultValue, $prependText, '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getMessageText" as="xsd:string">
		<xsl:param name="data" as="node()?"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		<xsl:param name="appendText" as="xsd:string?"/>
		
		<xsl:sequence select="if (empty($data)) 
			then if (empty($defaultValue)) then '' else $defaultValue
			else concat($prependText, $data/xsd:string(.), $appendText)
		"/>
	</xsl:function>
	
	<xsl:function name="ssk:getMessagesText" as="xsd:string">
		<xsl:param name="data" as="node()*"/>
		
		<xsl:sequence select="ssk:getMessagesText($data, '', '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getMessagesText" as="xsd:string">
		<xsl:param name="data" as="node()*"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getMessagesText($data, $defaultValue, '', '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getMessagesText" as="xsd:string">
		<xsl:param name="data" as="node()*"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		
		<xsl:sequence select="ssk:getMessagesText($data, $defaultValue, $prependText, '')"/>
	</xsl:function>
	
	<xsl:function name="ssk:getMessagesText" as="xsd:string">
		<xsl:param name="data" as="node()*"/>
		<xsl:param name="defaultValue" as="xsd:string?"/>
		<xsl:param name="prependText" as="xsd:string?"/>
		<xsl:param name="appendText" as="xsd:string?"/>
		
		<xsl:sequence select="if (empty($data)) 
			then if (empty($defaultValue)) then '' else $defaultValue
			else let $v := fold-right(
				$data, 
				'', 
				function($next, $accum){
					let $s := $next/xsd:string(.) 
						return concat(' ', $prependText, $s, $appendText, $accum)
				}
			) return substring($v, 2)
			"/>
	</xsl:function>
	
	<xsl:function name="ssk:createMessage">
		<xsl:param name="message" as="xsd:string"/>
		
		<xsl:message>
			<xsl:value-of select="concat(
				'&lt;lm&gt;',
				'&lt;l&gt;info&lt;/l&gt;', 
				'&lt;m&gt;', ssk:cleanStringForXml($message), '&lt;/m&gt;', 
				'&lt;/lm&gt;'
			)"/>
		</xsl:message>
    </xsl:function>
    
    <xsl:function name="ssk:createMessage">
		<xsl:param name="level" as="xsd:string"/>
		<xsl:param name="message" as="xsd:string"/>
		
		<xsl:message>
			<xsl:value-of select="concat(
				'&lt;lm&gt;',
				'&lt;l&gt;', lower-case($level), '&lt;/l&gt;', 
				'&lt;m&gt;', ssk:cleanStringForXml($message), '&lt;/m&gt;',
				'&lt;/lm&gt;'
			)"/>
		</xsl:message>
    </xsl:function>
    
    <xsl:function name="ssk:createMessage">
		<xsl:param name="level" as="xsd:string"/>
		<xsl:param name="message" as="xsd:string"/>
		<xsl:param name="details" as="xsd:string?"/>
		
		<xsl:message>
			<xsl:value-of select="concat(
				'&lt;lm&gt;',
				'&lt;l&gt;', lower-case($level), '&lt;/l&gt;', 
				'&lt;m&gt;', ssk:cleanStringForXml($message), '&lt;/m&gt;', 
				'&lt;d&gt;', ssk:cleanStringForXml($details), '&lt;/d&gt;',
				'&lt;/lm&gt;'
			)"/>
		</xsl:message>
    </xsl:function>
    
    <xsl:function name="ssk:createMessage">
		<xsl:param name="level" as="xsd:string"/>
		<xsl:param name="message" as="xsd:string"/>
		<xsl:param name="details" as="xsd:string?"/>
		<xsl:param name="referenceId" as="xsd:string"/>
		
		<xsl:message>
			<xsl:value-of select="concat(
				'&lt;lm&gt;',
				'&lt;l&gt;', lower-case($level), '&lt;/l&gt;', 
				'&lt;m&gt;', ssk:cleanStringForXml($message), '&lt;/m&gt;', 
				'&lt;d&gt;', ssk:cleanStringForXml($details), '&lt;/d&gt;', 
				'&lt;r&gt;', ssk:cleanStringForXml($referenceId), '&lt;/r&gt;',
				'&lt;/lm&gt;'
			)"/>
		</xsl:message>
    </xsl:function>
    
    <xsl:function name="ssk:createMessage">
		<xsl:param name="level" as="xsd:string"/>
		<xsl:param name="message" as="xsd:string"/>
		<xsl:param name="details" as="xsd:string?"/>
		<xsl:param name="referenceId" as="xsd:string"/>
		<xsl:param name="recordNumber" as="xsd:string"/>
		<xsl:param name="localIn" as="xsd:string"/>
		<xsl:param name="errorCode" as="xsd:string"/>
		<xsl:param name="supportData" as="xsd:string"/>
		
		<xsl:message>
			<xsl:value-of select="concat(
				'&lt;lm&gt;',
				'&lt;l&gt;', lower-case($level), '&lt;/l&gt;', 
				'&lt;m&gt;', ssk:cleanStringForXml($message), '&lt;/m&gt;', 
				'&lt;d&gt;', ssk:cleanStringForXml($details), '&lt;/d&gt;', 
				'&lt;r&gt;', ssk:cleanStringForXml($referenceId), '&lt;/r&gt;', 
				'&lt;n&gt;', ssk:cleanStringForXml($recordNumber),'&lt;/n&gt;', 
				'&lt;t&gt;', ssk:cleanStringForXml($localIn), '&lt;/t&gt;', 
				'&lt;c&gt;', ssk:cleanStringForXml($errorCode), '&lt;/c&gt;', 
				'&lt;a&gt;', ssk:cleanStringForXml($supportData), '&lt;/a&gt;',
				'&lt;/lm&gt;'
			)"/>
		</xsl:message>
    </xsl:function>
</xsl:stylesheet>
