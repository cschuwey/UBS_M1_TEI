<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs" version="2.0">
    <xsl:template match="tei:TEI">
        <html>
            <head> </head>
            <body> 
               <h1>Encyclopédie</h1>
              <xsl:apply-templates select="//tei:form"/>
              <xsl:apply-templates select="//tei:lem [@wit='1']"/>
              <xsl:apply-templates select="//tei:lem [@wit='a']"/>
              <xsl:apply-templates select="//tei:rdg [@wit='2']"/>
              <xsl:apply-templates select="//tei:rdg [@wit='a']"/>                        
            </body>
        </html>

</xsl:template>
    <xsl:template match="tei:form">
        <strong><p><xsl:apply-templates/></p></strong>
    </xsl:template>

    <xsl:template match="tei:lem [@wit='1']">
        <i><p style="color:red"><xsl:apply-templates/></p></i>
    </xsl:template>

    <xsl:template match="tei:rdg [@wit='2']">
        <i><span style="color:red"><xsl:apply-templates/></span></i>
    </xsl:template>

     <xsl:template match="tei:def">
        <p style="font-size:14pt"><xsl:apply-templates/></p>
    </xsl:template>
    

</xsl:stylesheet>
