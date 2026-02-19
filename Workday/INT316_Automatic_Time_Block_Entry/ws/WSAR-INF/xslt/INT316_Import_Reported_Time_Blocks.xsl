<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:wd="urn:com.workday/bsvc"
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"	
	exclude-result-prefixes="wd xs xsl xsd" version="3.0">
	<xsl:mode streamable="no" on-no-match="shallow-skip"/>
	<xsl:param name="p.start.date"/>	
	<xsl:param name="p.end.date"/>
	<xsl:param name="p.all.skip.data"/>	
	<xsl:param name="p.eeid"/>
	<xsl:param name="p.sun.yn"/>
	<!--  <xsl:param name="p.days"/>-->
	<xsl:param name="p.pos.id"/>
	<xsl:param name="p.Time_Code"/>
	<xsl:param name="p.contract.type"/>
	<xsl:param name="p.week.start"/>
	
	<xsl:param name="p.ee_type_skip_weekend"/>
	<xsl:param name="p.ee_type1"/>
	<xsl:param name="p.ee_type2"/>
	
	
	
	<xsl:template match="wd:Report_Data">
		<env:Envelope
    		xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    		xmlns:xsd="http://www.w3.org/2001/XMLSchema">
    	<env:Body>
        <wd:Import_Reported_Time_Blocks_Request
            xmlns:wd="urn:com.workday/bsvc"
            wd:version="v41.0">
           <xsl:variable name="p.days"><xsl:value-of select="xs:integer(substring-before(substring-after(xs:string(xs:date(substring($p.end.date,1,10)) - xs:date(substring($p.start.date,1,10)) + xs:dayTimeDuration('P1D')),'P'),'D'))"/></xsl:variable> 
           <xsl:for-each select="1 to $p.days"> 
             <xsl:choose>
                <xsl:when test="contains($p.all.skip.data, substring(xs:string(xs:date(substring($p.start.date,1,10)) + xs:dayTimeDuration('P' || position()-1 || 'D') ),1,10))">
                </xsl:when>
                <!-- Translator 
                Monday to Friday => Weekends are Saturday and Sunday
				Sunday to Thursday => Weekends are Friday and Saturday-->
                <!--  Start Date = Mon -->
                <xsl:when test="$p.contract.type = $p.ee_type_skip_weekend and $p.sun.yn != '1' and wd:day-of-week(xs:date(substring($p.start.date,1,10)) + xs:dayTimeDuration('P' || position()-1 || 'D') ) = 6">
                </xsl:when>
                <xsl:when test="$p.contract.type = $p.ee_type_skip_weekend and $p.sun.yn != '1' and wd:day-of-week(xs:date(substring($p.start.date,1,10)) + xs:dayTimeDuration('P' || position()-1 || 'D') ) = 0">
                </xsl:when>
                 <!--  Start Date = Sun -->
                <xsl:when test="$p.contract.type = $p.ee_type_skip_weekend and $p.sun.yn = '1' and wd:day-of-week(xs:date(substring($p.start.date,1,10)) + xs:dayTimeDuration('P' || position()-1 || 'D') ) = 5">
                </xsl:when>
                <xsl:when test="$p.contract.type = $p.ee_type_skip_weekend and $p.sun.yn = '1' and wd:day-of-week(xs:date(substring($p.start.date,1,10)) + xs:dayTimeDuration('P' || position()-1 || 'D') ) = 6">
                </xsl:when>
                <!--  Only for selected contract type -->
                <xsl:when test="$p.contract.type !=$p.ee_type1 and $p.contract.type !=$p.ee_type2 and $p.contract.type !=$p.ee_type_skip_weekend">
                </xsl:when>
                <xsl:otherwise>
            	 <wd:Reported_Time_Block_Data>
                		<wd:Worker_Reference>
                    			<wd:ID wd:type="WID"><xsl:value-of select = "$p.eeid"></xsl:value-of></wd:ID>
                		</wd:Worker_Reference>
                		<wd:Delete_Time_Block>false</wd:Delete_Time_Block>
                		<wd:Time_Entry_Code_Reference>
                    		<wd:ID wd:type="Time_Code_Reference_ID"><xsl:value-of select = "$p.Time_Code"></xsl:value-of></wd:ID>
                		</wd:Time_Entry_Code_Reference>
                		<wd:Date><xsl:value-of select="xs:date(substring($p.start.date,1,10)) + xs:dayTimeDuration('P' || position()-1 || 'D')"></xsl:value-of></wd:Date>
                		<wd:Quantity>1</wd:Quantity>
                		<wd:Position_Reference>
                    		<wd:ID wd:type="WID"><xsl:value-of select = "$p.pos.id"></xsl:value-of></wd:ID>
                		</wd:Position_Reference>
                		<wd:Comment><xsl:value-of select = "$p.all.skip.data"></xsl:value-of>|Sunday:<xsl:value-of select = "$p.sun.yn"></xsl:value-of>|Day of the week: <xsl:value-of select = "wd:day-of-week(xs:date(substring($p.start.date,1,10)) + xs:dayTimeDuration('P' || position()-1 || 'D') )"></xsl:value-of> |<xsl:value-of select="xs:date(substring($p.start.date,1,10)) + xs:dayTimeDuration('P' || position()-1 || 'D')"></xsl:value-of>
                		</wd:Comment>
            	  </wd:Reported_Time_Block_Data>
            	 </xsl:otherwise>
            	</xsl:choose>
              </xsl:for-each>
       		 </wd:Import_Reported_Time_Blocks_Request>
    		</env:Body>
		</env:Envelope>

	</xsl:template>
	
	<xsl:function name="wd:day-of-week" as="xs:integer?"
        xmlns:functx="http://www.functx.com">
        <xsl:param name="date" as="xs:anyAtomicType?"/>
        
        <xsl:sequence select="
            if (empty($date))
            then ()
            else xs:integer((xs:date($date) - xs:date('1901-01-06'))
            div xs:dayTimeDuration('P1D')) mod 7
            "/>        
    </xsl:function>

</xsl:stylesheet>


	
