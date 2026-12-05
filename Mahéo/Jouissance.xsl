<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
   xmlns:xs="http://www.w3.org/2001/XMLSchema" 
   xmlns:tei="http://www.tei-c.org/ns/1.0" 
   exclude-result-prefixes="xs" 
   version="2.0">

   <xsl:template match="tei:TEI">
         <html>
            <head>
               <title>Jouissance</title>
            </head>
            <body>
                <hi>Jouissance</hi>
                  <xsl:apply-templates select="tei:text/tei:body"/>

                  <xsl:template match="tei:l">
                      <p><xsl:apply-templates/></p>
                   </xsl:template>

                <!--Il n'y a pas de remarques dans cet exercice qu'on a fait, mais on va faire comme si-->
               <p><xsl:apply-templates select="tei:note"></p>
               
            </body>
          </html>
         </xsl:template>

         <!--Variente en rouge-->
         <xsl:template match="tei:rdg">
            <span style="color:red"><xsl:apply-templates/></span>
         </xsl:template>

</xsl:stylesheet>
