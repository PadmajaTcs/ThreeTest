<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:wd="urn:com.workday/bsvc"
	exclude-result-prefixes="xs" version="3.0">
	<xsl:mode streamable="no" />

	<xsl:param name="globalApiVersion"/>
	<xsl:param name="p.effective.date"/>	
	<xsl:param name="p.employee.id"/>
	
	<xsl:variable name="contingent.worker.id"><xsl:value-of select="'Contingent_Worker_ID'"/></xsl:variable>
	<xsl:variable name="employee.id"><xsl:value-of select="'Employee_ID'"/></xsl:variable>
	
	<xsl:template match="wd:Report_Entry/wd:Position_Group">	
		<xsl:variable name="worker.type" select="if (..//wd:Worker/wd:ID/@wd:type=$contingent.worker.id) then ($contingent.worker.id) else ($employee.id)"/>
			
		<env:Envelope xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
			xmlns:xsd="http://www.w3.org/2001/XMLSchema">
			<env:Body>
				<wd:Edit_Worker_Additional_Data_Request
					xmlns:wd="urn:com.workday/bsvc" 
					xmlns:ns="urn:com.workday/tenants/cdfh3/data/custom" 
					wd:version="{$globalApiVersion}">
		            <wd:Business_Process_Parameters>
		                <wd:Auto_Complete>true</wd:Auto_Complete>
		                <wd:Run_Now>true</wd:Run_Now>
		            </wd:Business_Process_Parameters>
		        	
					<wd:Worker_Custom_Object_Data>
						<wd:Effective_Date><xsl:value-of select = "$p.effective.date"></xsl:value-of></wd:Effective_Date>
						<wd:Worker_Reference>
							<wd:ID wd:type="{$worker.type}"><xsl:value-of select="$p.employee.id"/></wd:ID>
						</wd:Worker_Reference>
						<wd:Business_Object_Additional_Data>

							<ns:PreassignedDelegate>
								<ns:departmentTreeName><xsl:value-of select = "wd:Position_DT_Name"></xsl:value-of></ns:departmentTreeName>
								<ns:departmentTreeCode><xsl:value-of select = "wd:Position_DT_Code"></xsl:value-of></ns:departmentTreeCode>
							</ns:PreassignedDelegate>
							</wd:Business_Object_Additional_Data>           
					</wd:Worker_Custom_Object_Data>
				</wd:Edit_Worker_Additional_Data_Request>

		    </env:Body>
		</env:Envelope>
	</xsl:template>
</xsl:stylesheet>
