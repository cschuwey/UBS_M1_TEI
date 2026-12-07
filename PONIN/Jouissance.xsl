<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    version="1.0">

    <xsl:template match="tei:TEI">
        <html>
            <head>
                <title>Jouissance</title>
            </head>

            <body>
                <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:head"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:lg"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:lg/tei:l"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:lg/tei:l/tei:caesura"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:lg/tei:l/tei:seg"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:lg/tei:l/tei:seg/tei:caesura/tei:name"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:lg/tei:l/tei:seg/tei:caesura/tei:name/tei:rhyme"/>
            </body>
        </html>
    </xsl:template>

<!--TITRE-->
    <hr style="border: none; border-top: 1px solid white; width: 50%; margin: 10px auto 15px auto;"/>
<xsl:template match="tei:head">
    <div style="font-size: 30px; font-family: Georgia, sans-serif; text-align: center;">
        <xsl:apply-templates/>
    </div>
    <hr style="border: none; border-top: 1px solid white; width: 50%; margin: 15px auto 20px auto;"/>
</xsl:template>

<!--STROPHE-->
<xsl:template match="tei:lg[@type='stanza' or @type='quatrain' or @type='tercet']">
    <div style="font-size: 14px; font-family: Arial, sans-serif; text-align: center;  margin-top: 5px; margin-bottom: 5px;">
        <xsl:apply-templates/>
        <hr style="border: none; border-top: 1px solid white; width: 50%; margin: 5px auto 10px auto;"/>
    </div>
</xsl:template>

<!--VERS-->
<xsl:template match="tei:l">
    <div style="font-size: 14px; font-family: Arial, sans-serif; text-align: center; margin-top: 0px; margin-bottom: 0px;">
        <xsl:apply-templates/>
    </div>
</xsl:template>

<!--CÉSURE-->
<xsl:template match="tei:caesura">
    <br/>
</xsl:template>

<!--SEGMENT-->
<xsl:template match="tei:seg[@type='hemistich' or @type='foot' or @type='syll']">
    <div style="display: inline;">
        <xsl:apply-templates/>
    </div>
</xsl:template>

    <!-- Noms de personnes -->
    <xsl:template match="tei:name">
        <span style="font-style: italic;">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- Rimes -->
    <xsl:template match="tei:rhyme">
        <span>
            <xsl:apply-templates/>
        </span>
    </xsl:template>
  
</xsl:stylesheet>
