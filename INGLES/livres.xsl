<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:tei="http://www.tei-c.org/ns/1.0"
  exclude-result-prefixes="tei">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="tei:TEI">
    <html>
      <head>
        <xsl:apply-templates select="//tei:titleStmt/tei:title"/>
        <title style="font-size:16pt; font-family:'Verdana'; color:#333"><xsl:apply-templates/></title>
      </head> 

      <body>
        <xsl:apply-templates select=".//tei:p[@witness='v1']"/>
      </body>
    </html>
  </xsl:template>

  <xsl:template match="tei:p[@witness='v1']">
    <p style="font-size:12pt; font-family:'Verdana'; color:#333">
        <xsl:apply-templates/>
    </p>
  </xsl:template>

  <xsl:template match="tei:p[@witness='v2']">
    <p style="font-size:12pt; font-family:'Verdana'; color:#aquamarine">
      <xsl:apply-templates/>
    </p>

  </xsl:template>

</xsl:stylesheet>
