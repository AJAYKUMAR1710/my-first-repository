<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>UHome</title>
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
        min-height: 100vh;
    }

    /* Header Section */
    header {
        background-color: #4CAF50;
        color: white;
        width: 100%;
        text-align: center;
        padding: 15px 0;
        font-size: 24px;
        font-weight: bold;
        position: absolute;
        top: 0;
    }

    /* Welcome Message Section */
    .welcome-container {
        background: linear-gradient(135deg, #4CAF50, #45a049);
        padding: 20px;
        margin-top: 70px; /* To avoid overlap with the header */
        border-radius: 8px;
        color: white;
        font-size: 24px;
        text-align: center;
        width: 80%;
        max-width: 600px;
        opacity: 0;
        animation: fadeIn 2s forwards;
    }

    /* Animation for Welcome Message */
    @keyframes fadeIn {
        0% {
            opacity: 0;
            transform: translateY(-30px);
        }
        100% {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* Module Buttons */
    .module-buttons {
        display: flex;
        justify-content: center;
        gap: 20px;
        margin-top: 40px;
        flex-wrap: wrap;
    }

    .module-button {
        display: inline-block;
        padding: 20px;
        background-color: #4CAF50;
        color: white;
        font-size: 18px;
        text-align: center;
        border-radius: 8px;
        width: 200px;
        cursor: pointer;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        transition: transform 0.3s ease, background-color 0.3s ease;
        text-decoration: none;
    }

    .module-button:hover {
        background-color: #45a049;
        transform: scale(1.05);
    }

    /* Logout Button */
    .logout-button {
        display: inline-block;
        margin-top: 40px;
        padding: 12px 30px;
        background-color: #f44336;
        color: white;
        font-size: 18px;
        text-align: center;
        border-radius: 8px;
        cursor: pointer;
        text-decoration: none;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        transition: background-color 0.3s ease, transform 0.3s ease;
    }

    .logout-button:hover {
        background-color: #e53935;
        transform: scale(1.05);
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        header {
            font-size: 20px;
        }

        .welcome-container {
            font-size: 20px;
            width: 90%;
        }

        .module-button {
            width: 150px;
            font-size: 16px;
        }

        .logout-button {
            padding: 10px 20px;
            font-size: 16px;
        }
    }
</style>
</head>
<body>

<header>
    UHome
</header>

<div class="welcome-container">
    <% String uemail = (String) session.getAttribute("uemail"); %>
    <h2>Welcome, <%= uemail %>!</h2>
</div>

<!-- Modules Section -->
<div class="module-buttons">
    <a href="index.html" class="module-button">Home</a>
    <a href="FileUpload.html" class="module-button">File Upload</a>
    <a href="FileRequest.jsp" class="module-button">File Request</a>
    <a href="ViewKeys.jsp" class="module-button">View Keys</a>
</div>

<!-- Logout Button -->
<a href="index.html" class="logout-button">Logout</a>

</body>
</html>
