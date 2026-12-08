<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="tei">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="fr">
            <head>
                <meta charset="UTF-8"/>
                <title>Jouissance</title>
            </head>

            <body style="text-align: center;
                         font-family: Georgia, serif;
                         margin: 40px;">

                <h1 style="font-size: 36px;
                           font-weight: bold;
                           color: #689D71;
                           margin-bottom: 35px;">
                    <xsl:value-of select="//tei:head[1]"/>
                </h1>

                <xsl:for-each select="//tei:lg">
                    <div style="margin-bottom: 30px;">

                        <xsl:for-each select="tei:l">
                            <p style="margin: 6px 0;
                                      line-height: 1.6;">
                                <xsl:apply-templates/>
                            </p>
                        </xsl:for-each>

                    </div>
                </xsl:for-each>

            </body>
        </html>
    </xsl:template>

    <xsl:template match="tei:name">
        <em>
            <xsl:apply-templates/>
        </em>
    </xsl:template>

</xsl:stylesheet>