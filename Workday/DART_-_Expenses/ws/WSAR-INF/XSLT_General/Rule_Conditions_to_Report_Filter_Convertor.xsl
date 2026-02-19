<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:list="java:java.util.List"
    xmlns:wd="urn:com.workday/bsvc" xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    version="2.0">
    <xsl:output method="xml"/>
    <xsl:param name="p.source.rule.name" select="'Active Employees in U.S. - Salaried'"/>    
    
    <xsl:template match="/ | @* | node()">
        <xsl:copy>
            <xsl:apply-templates select="@* | node()" />
        </xsl:copy>
    </xsl:template>    
    
    <xsl:template match="root">
        <xsl:variable name="source.rule" select="wd:Response_Data/wd:Benefit_Eligibility_Rule[wd:Benefit_Eligibility_Rule_Reference/@wd:Descriptor = $p.source.rule.name]"/>
        <wd:Tenanted_Report_Definition_Top_Level_Filter_Data>
            <wd:Tenanted_Report_Filter_Data>
                <xsl:apply-templates select="$source.rule/wd:Benefit_Eligibility_Rule_Data/wd:Condition_Rule_Data/wd:Condition_Item_Data"/>                            
            </wd:Tenanted_Report_Filter_Data>
        </wd:Tenanted_Report_Definition_Top_Level_Filter_Data>        
    </xsl:template>   
    
    <xsl:template match="wd:And_Or_Operator_Reference">
        <wd:And_Or_Reference>
            <xsl:apply-templates select="wd:ID[@wd:type = 'WID']"/>
            <wd:ID wd:type="And_Or_Operator_Name">
                <xsl:value-of select="wd:ID[@wd:type = 'And_Or_Operator_Name']"/>
            </wd:ID>
        </wd:And_Or_Reference>       
    </xsl:template>
    
    <xsl:template match="wd:Relational_Operator_Reference">
        <wd:Relational_Operator_Reference_Data>
            <wd:Operator_Name>
                <xsl:value-of select="wd:ID[@wd:type = 'Relational_Operator_Name']"/>
            </wd:Operator_Name>
        </wd:Relational_Operator_Reference_Data>       
    </xsl:template>
    
    <xsl:template match="wd:Condition_Entry_Option_Reference">
        <wd:Condition_Entry_Option_Reference_Data>
            <wd:Name>
                <xsl:value-of select="wd:ID[@wd:type = 'Condition_Entry_Option_Name']"/>
            </wd:Name>
        </wd:Condition_Entry_Option_Reference_Data>        
    </xsl:template>
    
    <xsl:template match="wd:Source_External_Field_Reference">
        <wd:Condition_Item_Source_External_Field>
            <wd:External_Field>
                <wd:Class_Report_Field_Reference>
                    <xsl:apply-templates select="wd:ID[@wd:type = 'WID']"/>
                </wd:Class_Report_Field_Reference>
            </wd:External_Field>
        </wd:Condition_Item_Source_External_Field>        
    </xsl:template>
    
    <xsl:template match="wd:Target_External_Field_Reference">
        <wd:Condition_Item_Target_External_Field>
            <wd:External_Field>
                <wd:Calculated_Field_Reference_ID><xsl:value-of select="wd:ID[@wd:type = 'Calculated_Field_ID']"/></wd:Calculated_Field_Reference_ID>                               
            </wd:External_Field>
        </wd:Condition_Item_Target_External_Field>        
    </xsl:template>
    
    <xsl:template match="wd:Order">
        <xsl:param name="rule.order"/>
        <wd:Order>
            <xsl:value-of select="concat($rule.order, .)"/>
        </wd:Order>        
    </xsl:template>
    
    <xsl:template match="wd:Condition_Item_Data">        
        <xsl:param name="rule.order"/>
        <xsl:choose>
            <xsl:when test="wd:Source_Condition_Rule_Reference">
                <xsl:apply-templates select="." mode="subrule">
                    <xsl:with-param name="rule.order" select="concat($rule.order, wd:Order)"/>
                    <xsl:with-param name="rule.start.parentheses" select="'('"/>
                    <xsl:with-param name="rule.end.parentheses" select="')'"/>
                </xsl:apply-templates>                                          
            </xsl:when>
            <xsl:otherwise>
                <wd:Condition_Item_Data>
                    <xsl:for-each select="node()">
                        <xsl:choose>
                            <xsl:when test="name() = 'wd:Order'">
                                <xsl:apply-templates select=".">
                                    <xsl:with-param name="rule.order" select="$rule.order"/>
                                </xsl:apply-templates>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:apply-templates select="."/>
                            </xsl:otherwise>
                        </xsl:choose>                        
                    </xsl:for-each>
                </wd:Condition_Item_Data>
            </xsl:otherwise>
        </xsl:choose>        
    </xsl:template>
    
    <xsl:template match="wd:Condition_Item_Data" mode="subrule">
        <xsl:param name="rule.end.parentheses"/>
        <xsl:param name="rule.start.parentheses"/>
        <xsl:param name="rule.order"/>
        <xsl:variable name="condition.rule.id" select="wd:Source_Condition_Rule_Reference/wd:ID[@wd:type = 'Condition_Rule_ID']"/>
        <xsl:variable name="sub.rule" select="/root/wd:Response_Data/wd:Benefit_Eligibility_Rule[wd:Benefit_Eligibility_Rule_Data/wd:Condition_Rule_Data/wd:Condition_Rule_ID = $condition.rule.id]"/>
        
        <xsl:for-each select="$sub.rule/wd:Benefit_Eligibility_Rule_Data/wd:Condition_Rule_Data/wd:Condition_Item_Data">                   
            <xsl:choose>
                <xsl:when test="wd:Source_Condition_Rule_Reference and last() = 1"> 
                    <xsl:apply-templates select="." mode="subrule">
                        <xsl:with-param name="rule.start.parentheses" select="concat($rule.start.parentheses, '(', wd:Open_Parentheses)"/>
                        <xsl:with-param name="rule.end.parentheses" select="concat(wd:Close_Parentheses, ')', $rule.end.parentheses)"/>
                        <xsl:with-param name="rule.order" select="concat($rule.order, wd:Order)"/>
                    </xsl:apply-templates>                    
                </xsl:when>
                <xsl:when test="wd:Source_Condition_Rule_Reference and position() = 1"> <!-- at the beginning -->
                    <xsl:apply-templates select="." mode="subrule">
                        <xsl:with-param name="rule.start.parentheses" select="concat($rule.start.parentheses, '(', wd:Open_Parentheses)"/>
                        <xsl:with-param name="rule.end.parentheses" select="concat(wd:Close_Parentheses, ')')"/>
                        <xsl:with-param name="rule.order" select="concat($rule.order, wd:Order)"/>
                    </xsl:apply-templates>                    
                </xsl:when>
                <xsl:when test="wd:Source_Condition_Rule_Reference and position() = last()">  <!-- at the end -->
                    <xsl:apply-templates select="." mode="subrule">
                        <xsl:with-param name="rule.start.parentheses" select="concat('(', wd:Open_Parentheses)"/>
                        <xsl:with-param name="rule.end.parentheses" select="concat(wd:Close_Parentheses, ')', $rule.end.parentheses)"/>
                        <xsl:with-param name="rule.order" select="concat($rule.order, wd:Order)"/>
                    </xsl:apply-templates>                    
                </xsl:when>
                <xsl:when test="wd:Source_Condition_Rule_Reference">    <!-- in the middle -->
                    <xsl:apply-templates select="." mode="subrule">
                        <xsl:with-param name="rule.start.parentheses" select="concat('(', wd:Open_Parentheses)"/>
                        <xsl:with-param name="rule.end.parentheses" select="concat(wd:Close_Parentheses, ')')"/>
                        <xsl:with-param name="rule.order" select="concat($rule.order, wd:Order)"/>
                    </xsl:apply-templates>                    
                </xsl:when>
                <xsl:otherwise>
                    <wd:Condition_Item_Data>
                        <xsl:choose>
                            <xsl:when test="last() = 1">
                                <wd:Open_Parentheses><xsl:value-of select="concat($rule.start.parentheses, wd:Open_Parentheses)"/></wd:Open_Parentheses>
                                <wd:Close_Parentheses><xsl:value-of select="concat(wd:Close_Parentheses, $rule.end.parentheses)"/></wd:Close_Parentheses>
                            </xsl:when>
                            <xsl:when test="position() = 1">
                                <wd:Open_Parentheses><xsl:value-of select="concat($rule.start.parentheses, wd:Open_Parentheses)"/></wd:Open_Parentheses>                                                    
                            </xsl:when>
                            <xsl:when test="position() = last()">
                                <wd:Close_Parentheses><xsl:value-of select="concat(wd:Close_Parentheses, $rule.end.parentheses)"/></wd:Close_Parentheses>
                            </xsl:when>                            
                        </xsl:choose>
                        <xsl:for-each select="node()">
                            <xsl:choose>
                                <xsl:when test="name() = 'wd:Order'">
                                    <xsl:apply-templates select=".">
                                        <xsl:with-param name="rule.order" select="$rule.order"/>
                                    </xsl:apply-templates>
                                </xsl:when>
                                <xsl:when test="name() != ('wd:Open_Parentheses', 'wd:Open_Parentheses')">
                                    <xsl:apply-templates select="."/>
                                </xsl:when>
                            </xsl:choose>                        
                        </xsl:for-each>
                    </wd:Condition_Item_Data>
                </xsl:otherwise>
            </xsl:choose>                        
        </xsl:for-each>        
    </xsl:template>
    
    <xsl:template match="wd:Target_Instance_Reference">
        <wd:Filter_Instances_Reference>
            <xsl:for-each select="node()">
                <xsl:apply-templates select="."/>
            </xsl:for-each>
        </wd:Filter_Instances_Reference>        
    </xsl:template>
    
</xsl:stylesheet>
