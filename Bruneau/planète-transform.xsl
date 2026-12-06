<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:template match="tei:TEI">
        <html>
            <head></head>
                <body><h1 style="font-family: Comic Sans MS ; color: blue">Encyclopédie ENCCRE</h1>
                    <xsl:apply-templates select="tei:text//tei:lem"></xsl:apply-templates>
                    <h1 style="font-family: Comic Sans MS ; color: darkred">Encyclopédie Yverdon</h1>
                    <xsl:apply-templates select="tei:text//tei:rdg"></xsl:apply-templates>
                </body> 
        </html>
        
        
    </xsl:template>
    
    <xsl:template match="tei:lem">
        <font color="darkblue"><xsl:apply-templates></xsl:apply-templates></font>
        
        
    </xsl:template>
    
   <xsl:template match="tei:rdg">
       <font color="red"><xsl:apply-templates></xsl:apply-templates></font>
   </xsl:template>
    
    <xsl:template match="tei:p">
        <p><xsl:apply-templates></xsl:apply-templates></p>
    </xsl:template>
    
</xsl:stylesheet>
