<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">
    
   
    <xsl:template match="tei:TEI">
        <html>
            <head>
                <!--Affiche "Poème Jouissance"-->
                <title>
                    <xsl:value-of select="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title"/>
                </title>
                <style >
                    
                    <!--centrer titre poème-->
                    body{
                        text-align:center;
                        font-family: georgia, serif;
                    }
                    
                    <!--Titre centré-->
                    h1 {
                        text-align:center;
                        font-weight: bold;
                   }
                    
                    <!--couleurs des rimes a et b-->
                    .rime-a {
                        color:#781105; 
                        font-weight:bold;
                    }
                    .rime-b {
                        color: #3605fa; 
                        font-weight:bold;
                    }
                    
                    <!--Style de la ligne séparatrice-->
                    hr {
                        width: 30%;
                        border: none;
                        border-top: 2px dashed #01010a;
                        margin: 20px auto;
                    }
                </style>
            </head>
            <body>
                <xsl:apply-templates select="tei:text/tei:body"/>
           </body>
      </html>
   </xsl:template>
    
    <!--titre Jouissance-->
   <xsl:template match="tei:head" >
           <h1>
               <xsl:apply-templates/>
           </h1>      
   </xsl:template>
    
   <!--groupe de vers (lg) > ligne séparatrice-->
   <xsl:template match="tei:lg">
       <p>
           <xsl:apply-templates/>
       </p>
       <hr/>
   </xsl:template>
    
    <!-- Retour à la ligne (br) après l-->
   <xsl:template match="tei:l">
       <xsl:apply-templates/>
       <br/>
   </xsl:template>
    
    <!--mise en évidence rimes (abba)-->
   <xsl:template match="tei:rhyme [@label='a']">
       <span class="rime-a">
           <xsl:apply-templates/>
       </span>
   </xsl:template>
    
    <xsl:template match="tei:rhyme [@label='b']">
        <span class="rime-b">
            <xsl:apply-templates/>
        </span>
    </xsl:template>
</xsl:stylesheet>
