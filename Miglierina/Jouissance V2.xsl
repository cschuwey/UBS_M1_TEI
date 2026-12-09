<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">
    
    
    <xsl:template match="tei:TEI"> <!-- hors contexte -->
        
        <html> <!-- en contexte -->
            
            <head></head>
            
            <body>
                
                <xsl:apply-templates select="//tei:text/tei:body"/> <!-- ou et quoi -->
                
            </body>
            
        </html>
        
    </xsl:template>
    
    <xsl:template match="tei:head"> <!-- remplacé par ci-dessous -->
        <h1 align="center"><span style="color:red"><xsl:apply-templates/></span></h1> <!-- comment -->
        <hr/>
    </xsl:template>
    
    <xsl:template match="tei:lg"> <!-- remplacé par ci-dessous -->
        <div>
            <span style="color:red"><i><xsl:apply-templates select="@type"/></i> type - <!-- comment -->
                
                <i><xsl:apply-templates select="@rhyme"/></i> : </span> <br/>  <!-- comment -->
            
            <xsl:apply-templates/><br/> <!-- comment -->
        </div>
    </xsl:template>
    
    <xsl:template match="tei:l"> <!-- remplacé par ci-dessous -->
        <xsl:apply-templates/> <!-- comment -->
        <br/>
    </xsl:template>

    <xsl:template match="tei:rhyme [@label='a']"> <!-- remplacé par ci-dessous -->
        <strong><span style="color:orange"><xsl:apply-templates/></span></strong> <!-- comment -->
    </xsl:template>

    <xsl:template match="tei:rhyme [@label='b']"> <!-- remplacé par ci-dessous -->
        <strong><span style="color:brown"><xsl:apply-templates/></span></strong> <!-- comment -->
    </xsl:template>
    
    <xsl:template match="tei:rhyme [@label='c']"> <!-- remplacé par ci-dessous -->
        <strong><span style="color:green"><xsl:apply-templates/></span></strong> <!-- comment -->
    </xsl:template>
    
    <xsl:template match="tei:rhyme [@label='d']"> <!-- remplacé par ci-dessous -->
        <strong><span style="color:purple"><xsl:apply-templates/></span></strong> <!-- comment -->
    </xsl:template>
    
    <xsl:template match="tei:rhyme [@label='e']"> <!-- remplacé par ci-dessous -->
        <strong><span style="color:blue"><xsl:apply-templates/></span></strong> <!-- comment -->
    </xsl:template>
    
    <xsl:template match="tei:name"> <!-- remplacé par ci-dessous -->
        <strong><xsl:apply-templates/></strong> <!-- comment -->
    </xsl:template>
    
</xsl:stylesheet>
