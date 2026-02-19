<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:math="http://www.w3.org/2005/xpath-functions/math" xmlns:wd="urn:com.workday/bsvc" exclude-result-prefixes="xs math" version="3.0">

  <xsl:mode streamable="yes" on-no-match="shallow-skip"/>

  <xsl:template match="wd:Event_Documents">
    <root>
      <xsl:for-each-group select="wd:Repository_Document/wd:Repository_Document_Data/copy-of()" group-by="@wd:File_Name">
        <xsl:element name="{if (count(current-group()) gt 1) then 'files' else 'file'}">
          <Filename>
            <xsl:value-of select="@wd:File_Name"/>
          </Filename>
          <xsl:for-each select="current-group()/@wd:Document_ID">
            <EntryID>
              <xsl:value-of select="substring-after(., '/')"/>
            </EntryID>
          </xsl:for-each>
        </xsl:element>
      </xsl:for-each-group>
    </root>
  </xsl:template>

</xsl:stylesheet>
