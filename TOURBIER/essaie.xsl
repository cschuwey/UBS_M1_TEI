<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="tei">

    <xsl:output method="html" encoding="UTF-8"/>

    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Sonnet</title>
                <style>
                    body {
                        font-family: Georgia, serif;
                        width: 500px;
                        margin: 40px auto; 
                    }
                    h1, h2 {
                        text-align: center; 
                    }
                    .strophe {
                        margin-bottom: 25px; 
                    }
                </style>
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