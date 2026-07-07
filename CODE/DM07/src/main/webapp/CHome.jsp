<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="com.Database.Dbase" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.io.IOException" %>
<%@ page import="javax.servlet.ServletException" %>
<%@ page import="javax.servlet.http.HttpServletRequest" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>File Requests</title>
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
        }

        /* Table Styling */
        table {
            width: 80%;
            border-collapse: collapse;
            margin-top: 50px;
            background-color: white;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }

        th {
            background-color: #4CAF50;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        /* Button Styling */
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 14px;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
            transform: scale(1.05);
        }

        input[type="submit"]:active {
            transform: scale(0.98);
        }

        /* Logout Button */
        .logout-btn {
            margin-top: 30px;
            padding: 12px 30px;
            background-color: #f44336;
            color: white;
            border: none;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: background-color 0.3s ease;
        }

        .logout-btn:hover {
            background-color: #e53935;
        }

        /* Centered Header */
        h1 {
            text-align: center;
            color: #333;
            font-size: 36px;
            margin-top: 20px;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            table {
                width: 100%;
            }

            input[type="submit"] {
                padding: 8px 18px;
                font-size: 12px;
            }

            .logout-btn {
                padding: 10px 25px;
            }
        }
    </style>
</head>
<body>

    <h1>File Requests</h1>

    <% 
        String action = request.getParameter("action");
        String id = request.getParameter("id");
        String fname = request.getParameter("fname");

        if (action != null && fname != null) {
            String newStatus = action.equals("Accept") ? "accepted" : "rejected";
            try {
                Connection connection = Dbase.getConnection();
                String sql = "UPDATE request SET status = ? WHERE id=? and filename=?";
                PreparedStatement preparedStatement = connection.prepareStatement(sql);
                preparedStatement.setString(1, newStatus);
                preparedStatement.setString(2, id);
                preparedStatement.setString(3, fname);
                preparedStatement.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    %>

    <table>
        <tr>
            <th>Id</th>
            <th>User</th>
            <th>File Name</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>

        <% 
            String sql = "SELECT * FROM request WHERE status='pending'";
            Connection connection = Dbase.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(sql);
            ResultSet resultSet = preparedStatement.executeQuery();
            while (resultSet.next()) {
        %>
            <tr>
                <td><%= resultSet.getInt("id") %></td>
                <td><%= resultSet.getString("user") %></td>
                <td><%= resultSet.getString("filename") %></td>
                <td><%= resultSet.getString("status") %></td>
                <td>
                    <!-- Accept and Reject Forms -->
                    <form action="CHome.jsp" method="get" style="display:inline;">
                        <input type="hidden" name="id" value="<%= resultSet.getInt("id") %>" />
                        <input type="hidden" name="fname" value="<%= resultSet.getString("filename") %>" />
                        <input type="hidden" name="action" value="Accept" />
                        <input type="submit" value="Accept" />
                    </form>
                    <form action="CHome.jsp" method="POST" style="display:inline;">
                        <input type="hidden" name="id" value="<%= resultSet.getInt("id") %>" />
                        <input type="hidden" name="fname" value="<%= resultSet.getString("filename") %>" />
                        <input type="hidden" name="action" value="Reject" />
                        <input type="submit" value="Reject" />
                    </form>
                </td>
            </tr>
        <% 
            }
        %>
    </table>

    <!-- Logout Button -->
    <a href="index.html" class="logout-btn">Logout</a>

</body>
</html>
