<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs" version="2.0">
    <xsl:template match="tei:TEI">
        <html>
            <head> </head>
            <body> <xsl:apply-templates select="tei:text"/>
                <h1>Encyclopédie</h1>
                <xsl:apply-templates select="//rei:rdg[@source='#1']"/>
            </body>
        </html>
    </xsl:template>
    <xsl:template match="tei:header">
        <p style="color=green"><xsl:apply-templates/></p>
   
    </xsl:template>
    <xsl:template match="tei:def">
    <p style="font-size: 16pt">
    <xsl:apply-templates/></p>

</xsl:stylesheet>
