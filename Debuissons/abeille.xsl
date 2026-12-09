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
                <xsl:apply-templates select="//tei:text/tei:body"/>
            </body>
        </html>
    </xsl:template>

     <!-- Mot Abeille -->
    <xsl:template match="tei:orth">
    <span style="font-weight: bold;text-transform: uppercase; background-color: yellow; font-size: 16pt">
        <xsl:value-of select="text()[1]"/>
    </span>
    <xsl:apply-templates select="tei:app"/>
</xsl:template>

  <!-- Nombre : singulier -->
    <xsl:template match="tei:number">
        <span style="font-weight: bold; font-style: italic; font-size: 12pt;">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

   <!-- Genre : féminin -->
    <xsl:template match="tei:gen">
        <span style="font-weight: bold; font-style: italic; font-size: 12pt;">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

       <!-- Domaine d'usage -->
    <xsl:template match="tei:usg">
        <span style="font-weight: bold; font-size: 12pt;">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

<!-- Note critique -->
    <xsl:template match="tei:note">
        <div style="display:block; font-size:12pt; font-weight:normal; color: grey; margin-bottom: 20px">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

<!-- Mot en italique -->
    <xsl:template match="tei:emph">
      <span style="font-weight: bold; font-style: italic">
        <xsl:apply-templates/>
      </span>
    </xsl:template>

<!-- Mot avec hyperlien -->
    <xsl:template match="tei:xr">
      <span style="color : red">
        <xsl:apply-templates/>
      </span>
    </xsl:template>

    <xsl:template match="tei:ref">
      <span style="color : black; text-decoration: underline">
        <xsl:apply-templates/>
      </span>
    </xsl:template>

<!-- Paragraphe -->
    <xsl:template match="tei:div">
      <div style="margin-bottom: 20px;">
        <xsl:apply-templates/>
      </div>
    </xsl:template>

</xsl:stylesheet>
