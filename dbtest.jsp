<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Database Connection Test</title>
</head>
<body>

<h2>MySQL Database Connection Test</h2>

<%
    String url = "jdbc:mysql://localhost:3306/nutch";
    String username = "root";
    String password = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(url, username, password);

        out.println("<h3 style='color:green;'>Database Connected Successfully!</h3>");

        con.close();

    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Database Connection Failed!</h3>");
        out.println("<pre>");
        out.println(e.toString());
        out.println("</pre>");
    }
%>

</body>
</html>