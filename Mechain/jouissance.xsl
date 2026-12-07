<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs math"
    version="3.0">
    
    <xsl:template match="tei:TEI">
        <html>
            <head></head>
            <body>
                <xsl:apply-templates select="//tei:front/tei:head"/>
                <xsl:apply-templates select="//tei:lg"/>
                <xsl:apply-templates select="//tei:lg/tei:l"/>
            </body>
        </html>
    </xsl:template>
    
    
    
    <xsl:template match="tei:front/tei:head">
        <p><font style="bold ; text-align:center" font-size="20"><xsl:apply-templates/></font></p>
        <br/>
    </xsl:template>
    
    
    <xsl:template match="tei:lg">
        <font style="italic"><xsl:apply-templates/></font>
        <br/>
    </xsl:template>
    
    <xsl:template match="tei:l">
        <p><font style="italic"><xsl:apply-templates/></font></p>
    </xsl:template>
    
    <!--
    <font style="bold" font-size="20">
    -->
    
    <!--
    <xsl:template match="tei:orth">
        <font style="bold" color="red"><xsl:apply-templates/></font>
        <br/>
    </xsl:template>
    
    <xsl:template match="tei:lem">
        <p><xsl:apply-templates/></p>
    </xsl:template>
    
    <xsl:template match="tei:rdg">
        <p><xsl:apply-templates/></p>
    </xsl:template>
    
    <xsl:template match="tei:app">
        <xsl:apply-templates select="tei:rdg[@source='#Yverdon']"/>
    </xsl:template>
    -->
    
</xsl:stylesheet>
