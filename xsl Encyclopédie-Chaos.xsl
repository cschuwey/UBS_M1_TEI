<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tei="http://www.tei-c.org/ns/1.0" exclude-result-prefixes="xs" version="2.0">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>


<xsl:template match="tei:TEI">
<html>
<head></head>
<body>
<xsl:apply-templates select="tei:text"/></body>
</html>
</xsl:template>


<xsl:template match="tei:rdg">
<span style="font-size:0.80em; opacity:0.6;">
[<xsl:apply-templates/>]
</span>
</xsl:template>

<xsl:template match="tei:lem">
<span style="opacity:0.7;"><xsl:apply-templates/></span>
</xsl:template>

<xsl:template match="tei:choice">
<xsl:apply-templates select="tei:orig"/>
<span style="opacity:0.6;">

(<xsl:apply-templates select="tei:reg"/>)
</span>
</xsl:template>

<xsl:template match="tei:note">
  <sup>
    <xsl:number level="any" count="tei:note"/>
  </sup>
</xsl:template>

</xsl:stylesheet>
