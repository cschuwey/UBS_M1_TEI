<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="xs"
    version="2.0">

<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="tei:TEI">
<html>
<head>
    <style>

        .app {
            display: flex;
            width: 100%;
            margin-bottom: 10px;
        }
body {text-align: center;}
        .lem, .rdg {
            width: 50%;
            padding: 10px;
        }

        .lem {
            border-right: 1px solid #ccc;
            opacity: 0.7;
        }

h1 { text-align: center; background-color:darkblue; color:white;

}

h2 {text-align:justify-left; color:darkblue;}
        .rdg {
            opacity: 0.6;
        }
        
    </style>
</head>

<body>
   
    <xsl:apply-templates select="tei:text"/>
   <xsl:apply-templates select="//tei:note"/>
  
   
</body>
</html>
</xsl:template>

<xsl:template match="tei:text">
<span style="align-items:center; justify-content:center;"><xsl:apply-templates/></span>
  </xsl:template>


<xsl:template match="//tei:front">
<div class="front">
<h1><xsl:apply-templates/></h1></div>
</xsl:template>

<xsl:template match="//tei:orth">
<h2><xsl:apply-templates/></h2>
</xsl:template>

<xsl:template match="tei:app">
    <div class="app">
        <div class="lem">
           ENCCRE<br/> <xsl:apply-templates select="tei:lem"/>
        </div>
        <div class="rdg">
         YVERDON<br/>   <xsl:apply-templates select="tei:rdg"/>
        </div>
    </div>
</xsl:template>

<xsl:template match="tei:rdg">
    <xsl:apply-templates/>
</xsl:template>

<xsl:template match="tei:lem">
    <xsl:apply-templates/>
</xsl:template>

<xsl:template match="tei:choice">
    <xsl:apply-templates select="tei:orig"/>
    <span style="opacity:0.6;">
        (<xsl:apply-templates select="tei:reg"/>)
    </span>
</xsl:template>

<xsl:template match="tei:note">
    <sup>
       <span style="color:blue"> <xsl:number level="any" count="tei:note"/></span></sup>
    <sup> <span style="color:blue"> <br/> <xsl:apply-templates/></span></sup>
    
</xsl:template>

</xsl:stylesheet>
