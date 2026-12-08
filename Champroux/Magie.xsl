<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:template match="tei:TEI">
        <html>
            <head></head>
            <body>
                <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:entry/tei:form/tei:orth"/>
                <xsl:apply-templates select="//tei:def"/>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="tei:def">
        <p><xsl:apply-templates/></p>
        <font color="red"><xsl:apply-templates/></font>
    </xsl:template>
    
    <xsl:template match="tei:orth">
        <p><xsl:apply-templates/></p>
        <p stylesheet="font family: 'Fantasy'">
        <font color="blue"><xsl:apply-templates/></font>
        </p>
    
    </xsl:template>
</xsl:stylesheet> 
