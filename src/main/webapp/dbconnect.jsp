<%@ page import="java.sql.*" %>
<%
String url="jdbc:mysql://localhost:3306/aimlb";
            String user="root";
            String password="Divy@nshi2601";
             Class.forName("com.mysql.cj.jdbc.Driver");
             Connection conn= DriverManager.getConnection(url,user,password);
%>