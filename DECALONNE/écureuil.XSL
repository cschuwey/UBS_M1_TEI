<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0">

    <xsl:template match="tei:TEI">
        <html>
            <head>
            </head>
            <body>
                <xsl:apply-templates select="//tei:titleStmt/tei:title"/>
                <xsl:apply-templates select="//tei:lem | //tei:rdg"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="tei:titleStmt/tei:title">
        <h1 style="text-align: center; font-weight: bold;">
            <xsl:apply-templates/>
        </h1>
    </xsl:template>

    <xsl:template match="tei:lem">
        <p style="color: blue;">
            <xsl:apply-templates/>
        </p>
    </xsl:template>

    <xsl:template match="tei:rdg">
        <p style="color: black;">
            <xsl:apply-templates/>
        </p>
    </xsl:template>

</xsl:stylesheet>


<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0">
    
    <xsl:template match="tei:TEI">
        <html>
            <head>
            </head>
            <body>
             <xsl:apply-templates select="//tei:titleStmt/tei:title"/>                 
            <xsl:apply-templates select="//tei:body"/>
            </body>
        </html>
    </xsl:template>
    
    <xsl:template match="tei:titleStmt/tei:title">
        <h1 style="text-align: center; font-weight: bold; font-style: italic">
            <xsl:apply-templates/>
        </h1>
    </xsl:template>
    
    <xsl:template match="tei:lem">
        <p style="color: blue;">
            <xsl:apply-templates/>
        </p>
    </xsl:template>
    
    <xsl:template match="tei:rdg">
        <p style="color: purple;">
            <xsl:apply-templates/>
        </p>
    </xsl:template>

  <xsl:template match="tei:note">
        <span style="font-style:italic;">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

      <xsl:template match="tei:app [@class='définition']">
    </xsl:template>

    
</xsl:stylesheet>

