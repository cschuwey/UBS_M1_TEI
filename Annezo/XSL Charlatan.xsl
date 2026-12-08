<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:template match="tei:TEI">  
        <html>
            <head></head>
                <body>                    
                    <xsl:apply-templates select="//tei:div[@type='subarticle']"/>  
                    <xsl:apply-templates select="//tei:head"/>
                    <xsl:apply-templates select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title"/>
                   
                </body>
        </html>
        </xsl:template>
    
    
    <xsl:template match="tei:div[@type='subarticle']">
        <h1 style="font-size:36pt"><center><xsl:apply-templates/></center></h1>
        </xsl:template>
    <xsl:template match="tei:title">  
        <h1 style="font family:'Comic Sans MS'"><xsl:apply-templates/></h1>
        </xsl:template>
    <xsl:template match="tei:head">  
        <p><justifytext><xsl:apply-templates/></justifytext></p>
    </xsl:template>


    <!-- Monsieur, je sais que le travail est incomplet, cependant je n'arrive pas à appliquer les changements que j'effectue sur Oxygen. 
    J'ai demandée de l'aide à plusieurs étudiants qui n'ont pas réussi à m'aider. Puet importe ce que je fais, l'affichage reste inchangé.  --> 
    
    </xsl:stylesheet>
