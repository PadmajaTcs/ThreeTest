<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet exclude-result-prefixes="xsl wd" version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wd="urn:com.workday/bsvc" xmlns:dv="urn:com.workday/dart/hcm/validation/msg">
	<xsl:output method="text" />	
	<xsl:param name="p.run.in.debug.mode" />
	
	<xsl:variable name="sep" select="','" />
	<xsl:variable name="crlf" select="'&#10;'" />
	<xsl:variable name="quote">
		<xsl:text>'</xsl:text>
	</xsl:variable>
	<xsl:variable name="doublequote">
		<xsl:text>"</xsl:text>
	</xsl:variable>

	<!--<xsl:variable name="tt.validation.messages" select="document('')//dv:Validation_Messages"/>-->
	<xsl:variable name="tt.validation.messages" select="document('mctx:vars/ValidationMessages')//Validation_Messages"/>

	<xsl:template match="/">
		<xsl:variable name="p.header">
			<xsl:choose>
				<xsl:when test="$p.run.in.debug.mode = true()">
					<xsl:text>Expenses Code,Category,Sub Category,Severity,Description,Details</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text>Category,Sub Category,Severity,Description,Details</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:value-of select="$p.header"/>
		<xsl:value-of select="$crlf" />
		<xsl:variable name="tt.evaluation.notes" select="root"/>
		
		<xsl:for-each select="$tt.validation.messages/node">
			<xsl:variable name="validation.code" select="code"/>
			<xsl:if test="not($tt.evaluation.notes/note/node[code = $validation.code])">
				<xsl:choose>
					<xsl:when test="$p.run.in.debug.mode = true()">
						<xsl:value-of select="concat(code, $sep, wd:doubleQuote(name), $sep, wd:doubleQuote(subcat), $sep, 'OK', $sep, wd:doubleQuote(message), $sep, wd:doubleQuote(details))"/>
					</xsl:when>
					<xsl:otherwise>
						<!--<xsl:value-of select="concat(wd:doubleQuote(name), $sep, wd:doubleQuote(name), $sep, wd:doubleQuote(subcat), $sep, severity, $sep, wd:doubleQuote(message), $sep, wd:doubleQuote(details))"/>-->
						<xsl:value-of select="concat(wd:doubleQuote(name), $sep, wd:doubleQuote(name), $sep, wd:doubleQuote(subcat), $sep, 'OK', $sep, wd:doubleQuote(message), $sep, wd:doubleQuote(details))"/>
					</xsl:otherwise>
				</xsl:choose>			
				<xsl:value-of select="$crlf" />
			</xsl:if>
		</xsl:for-each>		
		
	</xsl:template>
	
	<xsl:function name="wd:doubleQuote">
		<xsl:param name="input"/>
		
		<xsl:choose>
			<xsl:when test="contains($input, ',')">
				<xsl:value-of
					select="concat($doublequote, replace($input, $doublequote, $quote), $doublequote)"
				/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$input"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:function>
	
	<!-- <dv:Validation_Messages>
		<node>
			<code>BS-0004</code>
			<name>Bank Account</name>
			<subcat>Bank Branch</subcat>
			<severity>OK</severity>
			<message>Bank Branch ID missing</message>
			<details>Validated. Bank Accounts configured with a Bank Branch have Branch IDs.</details>
		</node>
		<node>
			<code>BS-0012</code>
			<name>Bank Account</name>
			<subcat>Checks</subcat>
			<severity>OK</severity>
			<message>Bank Account last check number needs to be updated</message>
			<details>Validated. Bank Account last check numbers exceed 100.</details>
		</node>
	</dv:Validation_Messages>  -->
	
</xsl:stylesheet>
