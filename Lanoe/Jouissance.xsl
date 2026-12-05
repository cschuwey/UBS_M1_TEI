
<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">

<xsl:template match="tei:TEI">
 <html>

<head>
    <title>Les Caractères de Théophraste</title>
</head>
    
    <body>

     <h1>Les Caractères de Théophraste</h1>

     <!-- Affichage des remarques -->
    <xsl:apply-templates select="//tei:note"/>

    <xsl:apply-templates select="//tei:app/tei:rdg[1]"/>

</body>
</html>
</xsl:template>

   <!-- Remarques sous forme de paragraphes -->
    <xsl:template match="tei:note">
     <p>
        <xsl:apply-templates/>
    </p>
    </xsl:template>

    <!-- Variante affichée en rouge -->
    <xsl:template match="tei:rdg">
     <p style="color:red">
    <xsl:apply-templates/>
     </p>
    </xsl:template>

</xsl:stylesheet>
