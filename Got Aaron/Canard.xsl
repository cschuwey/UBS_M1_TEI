<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs" version="2.0">
    <xsl:template match="tei:TEI">
        <html>
            <head> </head>
            <body> 
              <xsl:apply-templates select="//tei:header"/>
              <xsl:apply-templates select="//tei:gramGrp"/>
              <xsl:apply-templates select="//tei:form"/>
                <xsl:apply-templates select="//tei:bibl [@n='1']"/>
                <xsl:apply-templates select="//tei:lem"/>
                <xsl:apply-templates select="//tei:bibl [@n='2']"/>
                <xsl:apply-templates select="//tei:rdg"/>                      
            </body>
        </html>  
    </xsl:template>
    <xsl:template match="tei:gramGrp">
        <span style="font-size:14pt" ><i><xsl:apply-templates/></i></span>
    </xsl:template>

<xsl:template match="tei:bibl [@n='1']">
        <span style="color:red;font-size:18pt" ><i><xsl:apply-templates/></i></span>
    </xsl:template>

    <xsl:template match="tei:bibl [@n='2']">
        <span style="color:red;font-size:18pt"><i><xsl:apply-templates/></i></span>
    </xsl:template>

<xsl:template match="tei:foreign">
        <span><i><xsl:apply-templates/></i></span>
    </xsl:template>

    <xsl:template match="tei:form">
        <p><strong><xsl:apply-templates/></strong></p>
    </xsl:template>

    <xsl:template match="tei:lem">
      <p style="color:green;text-align:center;font-size:20pt"><xsl:apply-templates/></p>
      </xsl:template>

       <xsl:template match="tei:rdg">
      <p style="color:green;text-align:center;font-size:20pt"><xsl:apply-templates/></p>
      </xsl:template>
    
    <xsl:template match="tei:def">
        <p style="font-size:14pt"><xsl:apply-templates/></p>
    </xsl:template>

    <xsl:template match="tei:header">
        <span style="color:red;font-size:18pt"><strong><xsl:apply-templates/></strong></span>
    </xsl:template>

    <xsl:template match="tei:xr">
        <span><i><xsl:apply-templates/></i></span>
    </xsl:template>

    <xsl:template match="tei:note">
        <span><i><xsl:apply-templates/></i></span>
    </xsl:template>
    
</xsl:stylesheet>
