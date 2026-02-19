<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:wd="urn:com.workday.report/bsvc"
    exclude-result-prefixes="xs" version="2.0">
    <xsl:output method="xml" indent="yes"/>
    
    
    <!-- template for the document element -->
    <xsl:template match="wd:Report_Data">
        <wd:Report_Data xmlns:wd="urn:com.workday.report/bsvc">
            <wd:Report_Entry>
                <xsl:for-each select="wd:Report_Entry">
                    <xsl:copy-of select="node()" xmlns:wd="urn:com.workday.report/bsvc"></xsl:copy-of>  
                </xsl:for-each>
                <xsl:copy-of select="wd:Expense_detail/wd:Expense" xmlns:wd="urn:com.workday.report/bsvc"></xsl:copy-of>
                
                <xsl:copy-of select="wd:Spl_Expense_detail/wd:Expense_Spl" xmlns:wd="urn:com.workday.report/bsvc"></xsl:copy-of>
                <xsl:variable name ="test">    <xsl:value-of select="sum(//wd:Expense/wd:targetAmount)"/></xsl:variable>
                <!--<xsl:copy-of select="wd:Ceiling_Details/wd:Ceiling" xmlns:wd="urn:com.workday.report/bsvc"></xsl:copy-of>-->
                <xsl:for-each select="wd:Ceiling_Details/wd:Ceiling">
                    <wd:Ceiling>
                    <wd:rangeFrom><xsl:value-of select="wd:rangeFrom"/>
                    </wd:rangeFrom>
                        <wd:rangeTo><xsl:value-of select="wd:rangeTo"/>
                        </wd:rangeTo>
                        
                        <xsl:variable name="diff">
                            <xsl:value-of select="wd:rangeTo - wd:rangeFrom"/>
                        </xsl:variable>
                        <xsl:variable name="diff2">
                            <xsl:value-of select="$test - wd:rangeFrom"/>
                        </xsl:variable>
                      
                      
                    <wd:Admissable_Expense>
                       
                    <xsl:choose>
                        <xsl:when test="number(wd:rangeFrom) eq 0 and number($test) > wd:rangeTo">
                            <xsl:value-of select="number(wd:rangeTo)"/>
                        </xsl:when>
                        
                        <xsl:when test="number($diff2) >= number($diff)">
                            <xsl:value-of select="number($diff)"/>
                        </xsl:when>
                        <xsl:when test="number($diff) >= number($diff2) and number($diff2) > 0">
                            <xsl:value-of select="number($diff2)"/>
                        </xsl:when>
                        <xsl:otherwise>
                            
                            <xsl:value-of select="0"/>
                        </xsl:otherwise>
                    </xsl:choose>
                        
                        
                    </wd:Admissable_Expense>
                    
                   
                        
                    <wd:reimbursementPercentage><xsl:value-of select="wd:reimbursementPercentage"/>
                    </wd:reimbursementPercentage>
                    
                    <wd:requestType><xsl:value-of select="wd:requestType"/>
                    </wd:requestType>
                    
                    </wd:Ceiling>
                </xsl:for-each>
            
            	<xsl:copy-of select="wd:EG_Payments/wd:EG_Payment" xmlns:wd="urn:com.workday.report/bsvc"></xsl:copy-of>
               <xsl:copy-of select="wd:Payroll_Payments/wd:Payroll_Payment" xmlns:wd="urn:com.workday.report/bsvc"></xsl:copy-of>
             <xsl:copy-of select="wd:Payment_Elections/wd:Bank_Name/wd:PE[1]" xmlns:wd="urn:com.workday.report/bsvc"></xsl:copy-of>
            
            </wd:Report_Entry>
        </wd:Report_Data>
    </xsl:template>
</xsl:stylesheet>