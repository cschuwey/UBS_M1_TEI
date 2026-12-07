<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="tei"
    version="2.0">

    <xsl:output method="html"/>

    <xsl:template match="tei:TEI">
        <html>
            <head/>
            <body>
                <xsl:apply-templates select="tei:text/tei:body/tei:head"/>
                <xsl:apply-templates select="tei:text/tei:body/tei:lg[@type='sonnet']/tei:lg"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="tei:head">
        <h1 style="text-align: center; font-weight: bold; color: red;">
            <xsl:apply-templates/>
        </h1>
    </xsl:template>

    <xsl:template match="tei:lg">
        <xsl:apply-templates select="tei:l"/>
        <br/>
    </xsl:template>

    <xsl:template match="tei:l">
        <xsl:apply-templates/>
        <br/>
    </xsl:template>

</xsl:stylesheet>
