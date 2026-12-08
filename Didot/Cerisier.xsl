<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="1.0">
    
    <xsl:template match="tei:TEI">
        <html>
            <head></head>
            <body style="font-family:Didot; font-size:12pt; background-color:#EDEDE9">
                <xsl:apply-templates select="//tei:dictScrap"></xsl:apply-templates>
                <xsl:apply-templates select="//tei:def"></xsl:apply-templates>
                <xsl:apply-templates select="//tei:sense"></xsl:apply-templates>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="tei:quote">
        <i>"<xsl:apply-templates/>"</i>
    </xsl:template>
    
    <xsl:template match="tei:dictScrap">
        <xsl:apply-templates/>
    </xsl:template>
    
    <xsl:template match="tei:orth">
        <strong><xsl:apply-templates></xsl:apply-templates></strong>
    </xsl:template>
    
    <xsl:template match="tei:rdg[@wit='#EDA']">
        <span align="left"><p><span style="text-decoration:underline">Encyclopédie de Diderot et d'Alembert : </span>
                <span style="color:darkred"><xsl:apply-templates/></span></p></span>
    </xsl:template>
    
    <xsl:template match="tei:rdg[@wit='#EY']">
        <span align="right"><p><span style="text-decoration:underline">Encyclopédie d'Yverdon : </span>
                <span style="color:darkblue"><xsl:apply-templates/></span></p></span>
    </xsl:template>
    
    <xsl:template match="tei:emph">
        <i><xsl:apply-templates/></i>
    </xsl:template>
    
    <xsl:template match="tei:note">
        <strong>Note <xsl:number format="1" level="any" count="//tei:note"/>: </strong>
            <xsl:apply-templates/>
    </xsl:template>
    
    <xsl:template match="tei:bibl">
        (<xsl:apply-templates/>)
    </xsl:template>
</xsl:stylesheet>
