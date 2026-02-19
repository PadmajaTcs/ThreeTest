<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:tdf="urn:com.workday/tdf">
	<xsl:output method="text"/>
	
	<xsl:template match="tdf:Dependents">
		<xsl:apply-templates select="tdf:allWorkdayDependents"/>
	</xsl:template>
	
	<xsl:template match="tdf:allWorkdayDependents">
	    {
	       "workdayDependent" : {"id" : "Dependent_ID=<xsl:value-of select="tdf:DependentID"/>"},
	       "worker" : {"id" : "Employee_ID=<xsl:value-of select="tdf:Worker/tdf:EmployeeID"/>"}
	    }	   
	</xsl:template>
	
</xsl:stylesheet>