<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="tei">
    
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <xsl:template match="tei:TEI">
        <html>
            <head>
                <title>
                <xsl:apply-templates select="//tei:titleStmt/tei:title"/>
                </title>
            </head>
            
            <body>
                <xsl:apply-templates select="//tei:body"/>
            </body>
        </html>
        
    </xsl:template>
    
    <xsl:template match="//tei:head">
        <head style="font-size:16px; text-align:center; color:crimson">
            <xsl:apply-templates/>
        </head>
    </xsl:template>
    
    <xsl:template match="//tei:rdg[@wit='#v1']">
        <p style="text-align:center; font-size:12pt; font-family:'Verdana'; color:crimson">
            <xsl:apply-templates/>
        </p>
    </xsl:template>
    
    <xsl:template match="//tei:rdg[@wit='#v2']">
        <p style="text-align:center; font-size:12pt; font-family:'Verdana'; color:blue">
            <xsl:apply-templates/>
        </p>
        
    </xsl:template>
    
</xsl:stylesheet>
