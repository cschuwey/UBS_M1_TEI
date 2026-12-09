<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs" version="2.0">
    
    <xsl:template match="tei:teiHeader">
        <xsl:apply-templates></xsl:apply-templates>
    </xsl:template>
    
    <xsl:template match="tei:TEI">
        <html>
            <head>
            </head>
            <body>
                <xsl:apply-templates select="tei:teiHeader//tei:titleStmt"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:entry"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:p"/>
                <xsl:apply-templates select="tei:text/tei:body//tei:xr"/>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="tei:titleStmt/tei:title">
        <h1 style="text-align:center"><xsl:apply-templates/></h1>
    </xsl:template>
    
    <xsl:template match="tei:titleStmt/tei:author">
        <h2 style="text-align:center;font-style:italic"><xsl:apply-templates/></h2>
    </xsl:template>
    
    <xsl:template match="tei:entry">
        <h4>
            <strong>
                <xsl:apply-templates select="tei:form/tei:orth"/>
            </strong>
         </h4>
         <h5>
            <em>
                <xsl:apply-templates select="tei:sense/tei:def"/>
            </em>
        </h5>
    </xsl:template>
    
    <xsl:template match="tei:p">
        <p><xsl:apply-templates/></p>
        
    </xsl:template>
    
    <xsl:template match="tei:rdg[@source='#encyclopédie1770']">
        <span style="color:royalblue"> 
            <em>
                <xsl:text>Version 1770 : </xsl:text>
            </em>
            <xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:rdg[@source='#encyclopédie1751']">
        <span style="color:midnightblue"> 
            <em>
                <xsl:text>Version 1751 : </xsl:text>
            </em>
            <xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:note">
        <em style="slategray">
            (<xsl:apply-templates/>)
        </em>
    </xsl:template>
    
    
</xsl:stylesheet>
