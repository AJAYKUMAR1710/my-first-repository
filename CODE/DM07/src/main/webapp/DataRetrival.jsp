<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Data Retrieval</title>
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
            max-width: 600px;
            z-index: 2;
            margin-top: 100px;
        }

        h1 {
            text-align: center;
            color: #4CAF50;
            margin-bottom: 30px;
            font-size: 28px;
        }

        /* Input Styles */
        input[type="text"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 8px;
            border: 1px solid #ddd;
            font-size: 16px;
            background-color: #f9f9f9;
            box-sizing: border-box;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus {
            border: 1px solid #4CAF50;
            background-color: #f0f8e7;
        }

        /* Submit Button Styles */
        input[type="submit"] {
            width: 100%;
            padding: 14px;
            background-color: #4CAF50;
            border: none;
            color: white;
            border-radius: 8px;
            font-size: 18px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #388e3c;
            transform: scale(1.05);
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

<%
    String fname=request.getParameter("fname");
    String pubkey=request.getParameter("pubkey");
    String prikey=request.getParameter("prikey");
%>

<!-- Content Section -->
<div class="content-container">
    <h1>Data Access</h1>

    <!-- Data Retrieval Form -->
    <form action="DataRetrival" method="get">
        <input type="text" placeholder="Enter Filename" name="fname" value="<%=fname%>">
        <input type="text" placeholder="Enter Public Key" name="pubkey" value="<%=pubkey%>">
        <input type="text" placeholder="Enter Private Key" name="prikey" value="<%=prikey%>">
        <input type="submit" value="Retrieve Data">
    </form>
</div>



</body>
</html>
