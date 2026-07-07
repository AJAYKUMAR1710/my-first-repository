<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.Database.Dbase"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Keys</title>
<style>
    /* Global Styles */
    body {
        font-family: 'Arial', sans-serif;
        background-color: #f4f7fc;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        position: relative;
        overflow: hidden;
    }

    /* Modules Section - Top, Full Width */
    .header-modules {
        position: absolute;
        top: 0;
        left: 0;
        display: flex;
        justify-content: space-evenly; /* Distribute modules evenly */
        align-items: center;
        width: 100%;
        background-color: #4CAF50;
        padding: 20px 0;
        z-index: 1;
    }

    .module-button {
        color: white;
        padding: 14px 30px;
        text-align: center;
        border-radius: 8px;
        font-size: 18px;
        text-decoration: none;
        transition: background-color 0.3s ease, transform 0.3s ease;
        width: 180px;
        height: 50px;
        display: flex;
        align-items: center;
        justify-content: center;
        background-color: #45a049;
        box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
    }

    .module-button:hover {
        background-color: #388e3c;
        transform: scale(1.05);
    }

    /* Content Section */
    .content-container {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 900px;
        z-index: 2;
        margin-top: 100px;
    }

    h1 {
        text-align: center;
        color: #4CAF50;
        margin-bottom: 30px;
        font-size: 28px;
    }

    /* Table Styles */
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    table, th, td {
        border: 1px solid #ddd;
    }

    th, td {
        padding: 12px;
        text-align: center;
    }

    th {
        background-color: #4CAF50;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    tr:hover {
        background-color: #ddd;
    }

    /* Link Styles */
    a {
        color: #4CAF50;
        text-decoration: none;
        font-weight: bold;
        padding: 6px 15px;
        border-radius: 5px;
        transition: background-color 0.3s ease;
    }

    a:hover {
        background-color: #45a049;
        color: white;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .content-container {
            padding: 30px;
            width: 90%;
        }

        h1 {
            font-size: 24px;
        }

        .module-button {
            width: 160px;
            font-size: 14px;
        }
    }

</style>
</head>
<body>

<!-- Modules Section (Top, Full Width) -->
<div class="header-modules">
    <a href="UHome.jsp" class="module-button">Home</a>
    <a href="FileRequest.jsp" class="module-button">File Request</a>
    <a href="FileUpload.html" class="module-button">File Upload</a>
    <a href="ULogin.html" class="module-button">Logout</a>
</div>

<!-- Content Section -->
<div class="content-container">
    <h1>View Keys</h1>

    <!-- Table for Displaying Keys -->
    <table>
        <tr>
            <th>Id</th>
            <th>File Name</th>
            <th>Public Key</th>
            <th>Private Key</th>
            <th>Action</th>
        </tr>

        <%
        String user=(String)session.getAttribute("uemail");
        String sql="select * from request where user=? and status='accepted'";
        Connection connection = Dbase.getConnection();
        PreparedStatement preparedStatement= connection.prepareStatement(sql);
        preparedStatement.setString(1, user);
        ResultSet resultSet= preparedStatement.executeQuery();
        while(resultSet.next()) {
        %>
        <tr>
            <td><%= resultSet.getString("id")%></td>
            <td><%= resultSet.getString("filename")%></td>
            <td><%= resultSet.getString("Publickey")%></td>
            <td><%= resultSet.getString("rsapkey")%></td>
            <td>
                <a href="DataRetrival.jsp?fname=<%=resultSet.getString("filename") %> &&pubkey=<%=resultSet.getString("Publickey") %> &&prikey=<%=resultSet.getString("rsapkey") %>">Download Data</a>
            </td>
        </tr>
        <% } %>
    </table>
</div>

</body>
</html>
