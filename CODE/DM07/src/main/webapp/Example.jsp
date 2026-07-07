<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>User Registration</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Poppins', sans-serif;
      background: url('https://img.freepik.com/free-photo/cloud-computing-technology-internet_53876-124938.jpg') no-repeat center center fixed;
      background-size: cover;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .form-container {
      background: rgba(255, 255, 255, 0.95);
      padding: 40px;
      border-radius: 15px;
      box-shadow: 0 8px 30px rgba(0,0,0,0.2);
      width: 90%;
      max-width: 500px;
      animation: fadeIn 1.2s ease-in-out;
    }

    @keyframes fadeIn {
      from {
        opacity: 0;
        transform: translateY(30px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    h1 {
      text-align: center;
      font-size: 28px;
      color: #333;
      margin-bottom: 25px;
    }

    label {
      display: block;
      margin-top: 15px;
      font-weight: 600;
      color: #333;
    }

    input[type="text"],
    input[type="email"],
    input[type="password"],
    input[type="tel"] {
      width: 100%;
      padding: 12px;
      margin-top: 8px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 14px;
      box-sizing: border-box;
    }

    input[type="submit"],
    .login-button {
      width: 100%;
      padding: 14px;
      margin-top: 20px;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      color: white;
      background-color: #0077cc;
      transition: background-color 0.3s, transform 0.3s;
    }

    input[type="submit"]:hover,
    .login-button:hover {
      background-color: #005fa3;
      transform: translateY(-3px);
    }

    .button-container {
      display: flex;
      justify-content: space-between;
      gap: 10px;
      margin-bottom: 15px;
    }

    .module-button {
      flex: 1;
      padding: 12px;
      border: none;
      border-radius: 8px;
      background-color: #28a745;
      color: white;
      font-weight: 600;
      cursor: pointer;
      transition: background-color 0.3s ease, transform 0.2s ease;
    }

    .module-button:hover {
      background-color: #218838;
      transform: translateY(-3px);
    }

    @media (max-width: 600px) {
      .form-container {
        padding: 25px;
      }

      h1 {
        font-size: 22px;
      }
    }
  </style>
</head>
<body>
  <div class="form-container">
    <h1>User Registration</h1>
    <div class="button-container">
      <button class="module-button" onclick="document.getElementById('module').value='user'">User</button>
      <button class="module-button" onclick="document.getElementById('module').value='cloud'">Cloud</button>
      <button class="module-button" onclick="document.getElementById('module').value='admin'">Admin</button>
    </div>

    <form action="UserRegister" method="get">
      <input type="hidden" id="module" name="module" value="user" />

      <label for="name">Full Name</label>
      <input type="text" id="name" name="name" placeholder="Enter your full name" required />

      <label for="emailid">Email</label>
      <input type="email" id="emailid" name="emailid" placeholder="Enter your email" required />

      <label for="password">Password</label>
      <input type="password" id="password" name="password" placeholder="Enter password" required />

      <label for="gender">Gender</label>
      <input type="text" id="gender" name="gender" placeholder="Enter gender" required />

      <label for="mobileno">Mobile</label>
      <input type="tel" id="mobileno" name="mobileno" placeholder="Enter mobile number" required />

      <label for="address">Address</label>
      <input type="text" id="address" name="address" placeholder="Enter address" required />

      <input type="submit" value="Register" />
      <button type="button" class="login-button" onclick="window.location.href='ULogin.html'">Login</button>
    </form>
  </div>
</body>
</html>
