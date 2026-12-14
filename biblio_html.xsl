<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>
<xsl:template match="/">
<html>
<head><title>Bibliotheque - Rachid Ait Brahim</title></head>
<body>
<h1>Bibliotheque</h1>
<h2>Liste des Etudiants</h2>
<xsl:for-each select="biblio/etudiant">
  <ul>
    <li>Code : <xsl:value-of select="@code"/></li>
    <li>Nom : <xsl:value-of select="@nom"/></li>
    <li>Prénom : <xsl:value-of select="@prenom"/></li>
  </ul>
  <table border="1" cellpadding="5">
    <tr><th>ID</th><th>Titre</th><th>Date</th><th>Rendu</th></tr>
    <xsl:for-each select="livre">
      <tr>
        <td><xsl:value-of select="@id"/></td>
        <td><xsl:value-of select="@titre"/></td>
        <td><xsl:value-of select="@datePret"/></td>
        <td><xsl:value-of select="@rendu"/></td>
      </tr>
    </xsl:for-each>
    <tr><td colspan="3">Nombre de livres empruntés</td><td><xsl:value-of select="count(livre)"/></td></tr>
    <tr><td colspan="3">Nombre de livres rendus</td><td><xsl:value-of select="count(livre[@rendu='oui'])"/></td></tr>
    <tr><td colspan="3">Nombre de livres non rendus</td><td><xsl:value-of select="count(livre[@rendu='non'])"/></td></tr>
  </table>
  <br/>
</xsl:for-each>
<p><b>Réalisé par : Rachid Ait Brahim</b></p>
</body>
</html>
</xsl:template>
</xsl:stylesheet>