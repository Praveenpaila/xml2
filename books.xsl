<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  
  <xsl:template match="/">
    <html>
      <head>
        <title>Books Table</title>
        <style>
          table {
          border-collapse: collapse;
          width: 80%;
          margin: 20px auto;
          }
          th, td {
          border: 1px solid black;
          padding: 8px;
          text-align: center;
          }
          th {
          background-color: #4CAF50;
          color: white;
          }
        </style>
      </head>
      
      <body>
        <h2 style="text-align:center;">Books List</h2>
        <table>
          <tr>
            <th>Title</th>
            <th>Author Name</th>
            <th>ISBN Number</th>
            <th>Publisher Name</th>
            <th>Edition</th>
            <th>Price</th>
          </tr>
          <xsl:for-each select="Books/Book">
            <tr>
              <td><xsl:value-of select="Title"/></td>
              <td><xsl:value-of select="AuthorName"/></td>
              <td><xsl:value-of select="ISBN_number"/></td>
              <td><xsl:value-of select="publisher_name"/></td>
              <td><xsl:value-of select="edition"/></td>
              <td><xsl:value-of select="price"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
    
  </xsl:template>
</xsl:stylesheet>