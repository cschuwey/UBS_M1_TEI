<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
     xmlns:xs="http://www.w3.org/2001/XMLSchema"
     xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">
  
  
 <xsl:template match="tei:TEI">
        <html>
            <head>
                  <title> Notices sur l'eau </title>
            </head>
            <body>
                 <h1 style="text-align:center"> 
                     <xsl:apply-templates select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title"/>
                </h1>
                 <xsl:apply-templates select="tei:text/tei:body"/>  
            </body>
        </html>    
    </xsl:template>
     
   <xsl:template match="tei:p">
        <p>
             <xsl:apply-templates/>
        </p>
    </xsl:template>

    <xsl:template match="tei:lem">
        <span style="color:green">
             <xsl:apply-templates/>
        </span>
    </xsl:template>

      <xsl:template match="tei:rdg">
        <span style="color:purple">
             <xsl:apply-templates/>
        </span>
      </xsl:template>

      <xsl:template match="tei:note">
        <span style="color:orange">
             (<xsl:apply-templates/>)
        </span>
    </xsl:template>
    
</xsl:stylesheet>
