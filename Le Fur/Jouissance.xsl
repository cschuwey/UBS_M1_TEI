<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:template match="tei:TEI">
        
            <html>
                <head>
                </head>
                <body style="text-align: center;">
                    <xsl:apply-templates select="//tei:body"/>
                </body>
            </html>
        </xsl:template>
    
    <xsl:template match="tei:head">
        <b><xsl:apply-templates/></b>
    </xsl:template>
        
        <xsl:template match="tei:lg">
            <p><xsl:apply-templates select="tei:l"/></p>
            <hr width="320" color="white"/>
        </xsl:template>
        
        <xsl:template match="tei:l">
            <xsl:apply-templates/><br/>
        </xsl:template>
        
</xsl:stylesheet>