<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="tei">

    <xsl:output method="html" encoding="UTF-8"/>

    <xsl:template match="/">
        <html>
            <head>
            </head>
            <body>
                <xsl:apply-templates select="//tei:body"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="tei:head[@type='title']">
        <h1><xsl:apply-templates/></h1>
    </xsl:template>

    <xsl:template match="tei:head[@type='gender']">
        <h2><xsl:apply-templates/></h2>
    </xsl:template>

    <xsl:template match="tei:lg">
        <div class="strophe">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <xsl:template match="tei:l">
        <div><xsl:apply-templates/></div>
    </xsl:template>

</xsl:stylesheet>
