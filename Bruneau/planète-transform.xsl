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
              <h1 style="text-align:center"><xsl:apply-templates select="tei:teiHeader//tei:bibl[@xml:id='ENCCRE']/tei:title"></xsl:apply-templates></h1>
                <h2 style="font-family: Georgia ; color: darkblue ; text-align: center">ENCCRE</h2>
                <main style="background-color: darkblue"><xsl:apply-templates select="tei:text//tei:lem"></xsl:apply-templates></main>
                <h1 style="text-align:center"><xsl:apply-templates select="tei:teiHeader//tei:bibl[@xml:id='Yverdon']/tei:title"></xsl:apply-templates></h1>
                    <h2 style="font-family: Georgia ; color: purple ; text-align: center">Yverdon</h2>
                <main style="background-color: purple"><xsl:apply-templates select="tei:text//tei:rdg"></xsl:apply-templates></main>
                </body> 
        </html>
        
        
    </xsl:template>
    
    <xsl:template match="tei:form">
        <strong><center><span style="font-family: Georgia;"><span style="background-color: lightgrey;"><span style="color: black;"><xsl:apply-templates></xsl:apply-templates></span></span></span></center></strong>
    </xsl:template>
    <xsl:template match="tei:gramGrp">
        <em><center><xsl:apply-templates></xsl:apply-templates></center></em>
    </xsl:template>

    <xsl:template match="tei:note"></xsl:template>

    
    <xsl:template match="tei:usg">
        <center><xsl:apply-templates></xsl:apply-templates></center>
    </xsl:template>
    
    <xsl:template match="tei:lem">
        <span style="font-family: Tahoma;"><font color="white"><xsl:apply-templates></xsl:apply-templates>
        </font></span>
        
        
    </xsl:template>

    <xsl:template match="tei:language">(<xsl:apply-templates select="@ident"/>) <xsl:apply-templates/></xsl:template>
    
   <xsl:template match="tei:rdg">
       <span style="font-family: Tahoma;"><font color="white"><xsl:apply-templates></xsl:apply-templates></font></span>
   </xsl:template>
    
    <xsl:template match="tei:p">
        <p><xsl:apply-templates></xsl:apply-templates></p>
    </xsl:template>

    <xsl:template match="tei:persName">
      <span style="color: yellow"><xsl:apply-templates/></span>
    </xsl:template>

    <xsl:template match="tei:ref">
      <span style="text-decoration: underline"><xsl:apply-templates/></span>
    </xsl:template>
    
</xsl:stylesheet>
