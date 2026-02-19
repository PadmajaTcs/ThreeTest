<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wd="urn:com.workday/bsvc"
    exclude-result-prefixes="xs"
    version="3.0">
    
    <xsl:param name="getAllIntSys" select="false()"/>
    
    <xsl:output indent="yes"/>
    
    <xsl:variable name="already.called" select="document('mctx:vars/called.isus')"/>
    
    <xsl:variable name="already.called.x">
        <AlreadyCalled>
            <root>
                <wd:Response_Data xmlns:wd="urn:com.workday/bsvc"
                    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/">
                    <wd:Integration_System_User>
                        <wd:Integration_System_Reference>
                            <wd:ID wd:type="WID">a9cdd0a03267013fa734014266012b0b</wd:ID>
                            <wd:ID wd:type="Integration_System_ID"
                                >DIS_Studio_Process_Files_Collection/DIS_Studio_Process_Files/StartHere</wd:ID>
                        </wd:Integration_System_Reference>
                        <wd:Integration_System_User_Data>
                            <wd:Integration_System_Reference>
                                <wd:ID wd:type="WID">a9cdd0a03267013fa734014266012b0b</wd:ID>
                                <wd:ID wd:type="Integration_System_ID"
                                    >DIS_Studio_Process_Files_Collection/DIS_Studio_Process_Files/StartHere</wd:ID>
                            </wd:Integration_System_Reference>
                            <wd:User_Name>INT_DART_User</wd:User_Name>
                            <wd:Require_New_Password_At_Next_Sign_In>*</wd:Require_New_Password_At_Next_Sign_In>
                            <wd:Session_Timeout_Minutes>0</wd:Session_Timeout_Minutes>
                            <wd:Do_Not_Allow_UI_Sessions>0</wd:Do_Not_Allow_UI_Sessions>
                        </wd:Integration_System_User_Data>
                    </wd:Integration_System_User>
                </wd:Response_Data>
            </root>
        </AlreadyCalled>
    </xsl:variable>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
    
   
            <wd:Get_Integration_System_Users_Request xmlns:wd="urn:com.workday/bsvc">
            <xsl:if test="$getAllIntSys=false()">
                <wd:Integration_System_Request_Criteria>
                   <xsl:apply-templates/>
                    
                  
                </wd:Integration_System_Request_Criteria>
               </xsl:if>
            </wd:Get_Integration_System_Users_Request>
    </xsl:template>
    
    <xsl:template match="wd:ID[@wd:type='WorkdayUserName']">
        <xsl:variable name="ref.id" select="string(.)"/>
        <xsl:if test="$ref.id and not($already.called/AlreadyCalled/root/wd:Response_Data/wd:Integration_System_User/wd:Integration_System_User_Data[wd:User_Name=$ref.id])">
               
              <wd:System_User_Reference>
                  <wd:ID wd:type="WorkdayUserName"><xsl:value-of select="$ref.id"/></wd:ID>
              </wd:System_User_Reference>
        </xsl:if>
    </xsl:template>
    
</xsl:stylesheet>