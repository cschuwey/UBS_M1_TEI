<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:template match="tei:TEI">
        <html>
            <head/>
            <body>
                <xsl:apply-templates select="tei:text/tei:body/tei:head"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:lg[@type='sonnet']"/>
                
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="tei:lg[@type='sonnet']">
        <div style="text-align:center;"> <xsl:apply-templates/> </div>
    </xsl:template>
    
    <xsl:template match="tei:head">
        <h1 style="text-align: center; text-decoration: underline; font-weight: bold; color: red;">
            <xsl:apply-templates/>
        </h1>
    </xsl:template>
    
    <xsl:template match="tei:lg[@type='quatrain']">
        <p> Quatrain : Rime <xsl:apply-templates select="@rhyme"/><br/> <span style="color:blue;"> <xsl:apply-templates/></span> </p> 
    </xsl:template>
    <xsl:template match="tei:lg[@type='tercet']">
        <p> Tercet : Rime <xsl:apply-templates select="@rhyme"/> <br/> <span style="color:green;"> <xsl:apply-templates/></span> </p> 
    </xsl:template>
    
    <xsl:template match="tei:l">
        <xsl:apply-templates/>
        <br/>
    </xsl:template>
    
    <xsl:template match="tei:rhyme">
        <span style="color:red;"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:caesura">
        <span style="color:red;">//</span>
    </xsl:template>
    
    <xsl:template match="tei:seg">
        <span style="font-weight:bold;"> <xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:name">
        <span style="text-transform:uppercase; color:pink;"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="tei:app">
        <xsl:apply-templates select="tei:rdg[@wit='1']"/> 
    </xsl:template>
</xsl:stylesheet>

