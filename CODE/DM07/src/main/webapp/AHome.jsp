<!DOCTYPE html>
<%@page import="com.Database.Dbase"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Key Generation Requests</title>
    <style>
        /* Global Styles */
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f7fc;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
            overflow: hidden;
        }

        /* Header */
        h1 {
            color: #4CAF50;
            margin-bottom: 20px;
            font-size: 32px;
        }

        /* Table Styles */
        table {
            width: 80%;
            margin-top: 20px;
            border-collapse: collapse;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        table, th, td {
            border: 1px solid #ddd;
        }

        th, td {
            padding: 12px;
            text-align: center;
            font-size: 16px;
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

        /* Action Button Styles */
        .generate-btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.3s ease;
            font-size: 16px;
            text-decoration: none;
        }

        .generate-btn:hover {
            background-color: #45a049;
            transform: scale(1.05);
        }

        .generate-btn:active {
            transform: scale(0.98);
        }

        /* Logout Button */
        .logout-btn {
            margin-top: 30px;
            padding: 12px 24px;
            background-color: #ff4c4c;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease, transform 0.3s ease;
        }

        .logout-btn:hover {
            background-color: #e03e3e;
            transform: scale(1.05);
        }

        .logout-btn:active {
            transform: scale(0.98);
        }
    </style>
</head>
<body>

    <h1>Key Generation Requests</h1>

    <!-- Table for Key Generation Requests -->
    <table>
        <tr>
            <th>Id</th>
            <th>User</th>
            <th>File Name</th>
            <th>Action</th>
        </tr>
        <%
            // Fetching data from the database
            String sql = "SELECT * FROM request WHERE status='accepted' and Publickey='Aespublickey' and rsapkey='RsaPkey'";
            Connection connection = Dbase.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(sql);
            ResultSet resultSet = preparedStatement.executeQuery();
            while (resultSet.next()) {
        %>
            <tr>
                <td><%= resultSet.getInt("id") %></td>
                <td><%= resultSet.getString("user") %></td>
                <td><%= resultSet.getString("filename") %></td>
                <td>
                    <!-- Generate Keys Button -->
                    <a href="GenerateKeys?id=<%= resultSet.getInt("id") %>&fname=<%= resultSet.getString("filename") %>" class="generate-btn">Generate Keys</a>
                </td>
            </tr>
        <%
            }
        %>
    </table>

    <!-- Logout Button -->
    <button class="logout-btn" onclick="window.location.href='index.html'">Logout</button>

</body>
</html>
