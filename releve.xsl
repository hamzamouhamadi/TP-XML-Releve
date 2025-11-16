<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="2.0">
    <xsl:template match="/releve">
        <html>
            <head>
                <title>Releve bancaire</title>
            </head>
            <body>
                <p>RIB: <xsl:value-of select="@RIB"/></p>
                <p>dateReleve :<xsl:value-of select="dateReleve"/></p>
                <p>solde :<xsl:value-of select="solde"/></p>
                <xsl:for-each select="operations">
                        <p>Date debut : <xsl:value-of select="@dateDebut"/></p>
                        <p>Date fin : <xsl:value-of select="@dateFin"/></p>
                    <table border="1" width="90%">
                        <thead>
                            <tr>
                                <th>Type</th>
                                <th>Date</th>
                                <th>Montant</th>
                                <th>Description</th>
                            </tr>
                        </thead>
                        <tbody>
                            <xsl:for-each select="operation">
                                <tr>
                                    <td><xsl:value-of select="@type"/></td>
                                    <td><xsl:value-of select="@date"/></td>
                                    <td><xsl:value-of select="@montant"/></td>
                                    <td><xsl:value-of select="@description"/></td>
                                </tr>
                            </xsl:for-each>
                            <tr>
                                <td>Total Credit</td>
                                <td colspan="3"><xsl:value-of select="count(operation[@type='CREDIT'])"/></td>
                            </tr>
                            <tr>
                                <td>Total Debit</td>
                                <td colspan="3"><xsl:value-of select="count(operation[@type='DEBIT'])"/></td>
                            </tr>
                        </tbody>
                    </table>
                </xsl:for-each>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>