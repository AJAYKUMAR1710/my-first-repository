<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Data Retrieval</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7fa;
            margin: 0;
            padding: 20px;
        }
        .container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 60%;
            margin: auto;
        }
        h2 {
            color: #333;
        }
        .no-data {
            color: red;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Retrieved Data</h2>

    <%
    // Retrieve the ResultSet object that was set as an attribute
    ResultSet rs = (ResultSet) request.getAttribute("result");

    if (rs != null) {
        boolean dataFound = false;
        // Loop through the ResultSet
        while (rs.next()) {
            dataFound = true;
            String data = rs.getString(1); // Assuming the first column contains the data
    %>
            <p><%= data %></p> <!-- Display data from ResultSet -->
    <%
        }

        if (!dataFound) {
    %>
            <p class="no-data">No data found for the given query!</p>
    <%
        }

    } else {
    %>
        <p class="no-data">Result set is null!</p>
    <%
    }
    %>
</div>

</body>
</html>
