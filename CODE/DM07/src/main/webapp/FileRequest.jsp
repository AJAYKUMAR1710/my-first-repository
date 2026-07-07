<%@ page language="java" contentType="text/html; charset=ISO-8859-1" 
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>File Request</title>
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

        /* Form Container */
        .container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 500px;
            z-index: 2;
            margin-top: 120px; /* To avoid overlap with modules */
            text-align: center;
        }

        h1 {
            color: #4CAF50;
            font-size: 32px;
            margin-bottom: 30px;
        }

        /* Label Styles */
        label {
            font-size: 16px;
            color: #333;
            margin-bottom: 10px;
            display: block;
        }

        /* Input field styles */
        input[type="text"] {
            width: 100%;
            padding: 12px;
            margin: 15px 0;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
            outline: none;
            box-sizing: border-box;
        }

        input[type="text"]:focus {
            border-color: #4CAF50;
        }

        /* Submit button styles */
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        /* Responsive design */
        @media (max-width: 768px) {
            .container {
                width: 90%;
                padding: 30px;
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
    <a href="FileUpload.html" class="module-button">File Upload</a>
    <a href="ViewKeys.jsp" class="module-button">View Keys</a>
    <a href="ULogin.html" class="module-button">Logout</a>
</div>

<!-- Form Container -->
<div class="container">
    <h1>File Request</h1>
    <form action="FileRequest" method="POST">
        <label for="filename">Enter filename to request:</label>
        <input type="text" id="filename" name="filename" required />
        <input type="submit" value="Request File" />
    </form>
</div>

</body>
</html>
