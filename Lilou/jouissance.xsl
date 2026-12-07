<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="tei:TEI">
        <html>
            <head>
                <title>Sonnet - Jouissance</title>
                <style>
                    body {
                        text-align: center;
                        font-family: Georgia, serif;
                        margin-top: 50px;
                    }

                    h1, h2 {
                        font-weight: bold;
                    }

                    .strophe {
                        margin-bottom: 25px;
                        padding-bottom: 20px;
                        border-bottom: 1px solid white;
                    }

                    .vers {
                        line-height: 1.8;
                    }
                </style>
            </head>

            <body>
                <xsl:apply-templates select="//tei:body"/>
            </body>
        </html>
    </xsl:template>


    <xsl:template match="tei:head">
        <h2>
 <xsl:apply-templates/>       
  </h2>
    </xsl:template>

    <xsl:template match="tei:lg">
        <div class="strophe">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

  <xsl:template match="tei:vers">
  <div class="vers"> 
    <xsl:apply-templates/>
  </div>
  </xsl:template> 


</xsl:stylesheet>
