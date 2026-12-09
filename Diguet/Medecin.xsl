<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:template match="tei:TEI"> <!--1ère chose: déclarer la TEI-->
        <html>
            <head>
            </head>
            <body> 
                <xsl:apply-templates select="//tei:body"/> <!--ici il faut seulement mettre body, qui reprend tout les éléments (enfants, petit-enfants...) -->
                
            </body>
        </html>
    </xsl:template>
    <xsl:template match="tei:def">
        <span style="text-align:justify"><p><xsl:apply-templates/></p></span>
    </xsl:template>
    
    <xsl:template match="tei:orth">
       <span style="text-decoration:underline"><strong><xsl:apply-templates/></strong></span>
    </xsl:template>
    
    <xsl:template match="tei:ref">
        <i><xsl:apply-templates/></i>
    </xsl:template>
    
    <xsl:template match="tei:emph">
        <span style="color:red"><span style="text-decoration:underline"><strong><xsl:apply-templates/></strong></span></span>
    </xsl:template>

    <xsl:template match="tei:mentionned">
        <span style="color:blue"><i><xsl:apply-templates/></i></span>
    </xsl:template>
    
    <xsl:template match="tei:item">
    <p><xsl:apply-templates/></p> 
    </xsl:template>
    
    <xsl:template match="tei:author">
        <strong><xsl:apply-templates/></strong>
    </xsl:template>
    
    <xsl:template match="tei:ref[@type='title']">
        <span style="background-color:yellow"><i><xsl:apply-templates/></i></span>
    </xsl:template>
    
   
    <xsl:template match="tei:item[@type='literal']/tei:ref">
        <i><strong><span style="color:green"><xsl:apply-templates/></span></strong></i>
    </xsl:template>

    <xsl:template match="tei:item[@type='figurative']/tei:ref">
    <i><strong><span style="color:orange"><xsl:apply-templates/></span></strong></i>
    </xsl:template>

    <xsl:template match="tei:item/tei:date">
      <span style="color:red"><span style="text-decoration:underline"><xsl:apply-templates/></span></span>
    </xsl:template>

  <xsl:template match="tei:etym">
      <span style="text-decoration:underline"><xsl:apply-templates/></span>
    </xsl:template>


</xsl:stylesheet>
