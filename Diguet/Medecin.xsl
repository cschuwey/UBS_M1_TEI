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
                <body> 
                    <xsl:apply-templates select="//tei:orth"/>
                    <xsl:apply-templates select="//tei:number"/>
                    <xsl:apply-templates select="//tei:gen"/>
                    <xsl:apply-templates select="//tei:usg"/>
                    <xsl:apply-templates select="//tei:def"/>
                    
                </body>
        </html>
    </xsl:template>
    <xsl:template match="tei:def">
        <p><xsl:apply-templates/></p>
    </xsl:template>

    <xsl:template match="tei:orth">
        <span style="text-decoration:underline"><strong><xsl:apply-templates/></strong></span>
    </xsl:template>
    
    <xsl:template match="tei:ref">
        <i><xsl:apply-templates/></i>
    </xsl:template>
 
    <xsl:template match="tei:emph">
        <span style="color:red"><strong><xsl:apply-templates/></strong></span>
    </xsl:template>

    <xsl:template match="tei:etym">
        <p><xsl:apply-templates/></p>
    </xsl:template>

    <xsl:template match="tei:mentionned">
    <span style="color:blue"><i><xsl:apply-templates/></i></span>
    </xsl:template>

    <xsl:template match="tei:item">
    <p style="font-size: 11pt"><xsl:apply-templates/></p>
    </xsl:template>

    <xsl:template match="tei:author">
        <strong><xsl:apply-templates/></strong>
    </xsl:template>
  
   <xsl:template match="tei:ref[@type='title']">
        <span style="background-color:yellow"><i><xsl:apply-templates/></i></span>
    </xsl:template>

    <xsl:template match="tei:etym/tei:date">
        <strong><xsl:apply-templates/></strong>
    </xsl:template>
