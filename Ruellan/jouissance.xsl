<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0">

    <xsl:output method="html" encoding="UTF-8"/>

    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Jouissance</title>

                <style>
                    @import url('https://fonts.googleapis.com/css2?family=Lora:wght@400;700&amp;family=Pinyon+Script&amp;display=swap');

                    body {
                        font-family: 'Lora', serif;
                        background-color: #f5b29e;
                        color: #1c297e;
                        text-align: center;
                        padding: 65px;
                    }

                    h1 {
                        font-family: 'Pinyon Script', cursive;
                        font-size: 55px;
                        font-weight: normal;
                        color: #cd5283;
                    }

                    .strophe {
                        margin: 35px auto;
                        line-height: 1.9;
                    }

                    .vers {
                        margin: 1px;
                        color: #59434B;
                        font-family: 'Lora', serif;
                    }

                    h2 {
                        font-family: 'Lora', serif;
                        font-size: 20px;
                    }

                    .personnage {
                        font-weight: bold;
                        color: #493653;
                    }
                </style>
            </head>
            <body>
                <h1>
                    <xsl:value-of select="//tei:title"/>
                </h1>
                <xsl:apply-templates select="//tei:body/tei:lg"/>
            </body>
        </html>
    </xsl:template>
    <xsl:template match="tei:lg">
        <div class="strophe">
            <xsl:if test="tei:head">
                <h2>
                    <xsl:value-of select="tei:head"/>
                </h2>
            </xsl:if>
            <xsl:apply-templates select="tei:l"/>
        </div>
    </xsl:template>
    <xsl:template match="tei:l">
        <p class="vers">
            <xsl:apply-templates/>
        </p>
    </xsl:template>
    <xsl:template match="tei:name">
        <span class="personnage">
            <xsl:apply-templates/>
        </span>
    </xsl:template>
</xsl:stylesheet>