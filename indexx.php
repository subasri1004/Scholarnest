<?php
include('db.php');
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ScholarNest</title>
  <style>
    html, body {
      font-family: Arial, sans-serif;
      background-color: white;
      margin: 0;
      padding: 0;
      text-align: center;
      display: flex;
      flex-direction: column;
      align-items: center;
      height: 100vh;
      width: 100vw;
      overflow: hidden;
      font-size: 16px; /* Default font size */
    }

    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20px;
      background-color: #004080;
      color: white;
      width: 100%;
      box-sizing: border-box;
    }

    .logo {
      width: 170px;
      height: 120px;
    }

    .nav {
      background-color: #00264d;
      padding: 10px;
      width: 100%;
      box-sizing: border-box;
      display: flex;
      justify-content: center;
      align-items: center;
      position: relative;
      flex-wrap: wrap;
    }

    .nav a, .dropdown {
      color: white;
      text-decoration: none;
      padding: 15px;
      margin: 10px;
      display: flex;
      align-items: center;
      position: relative;
    }

    .nav a:hover, .dropdown:hover .dropbtn {
      background-color: #00509e;
    }

    .dropdown {
      position: relative;
      display: flex;
      align-items: center;
    }

    .dropdown-content {
      display: none;
      position: absolute;
      background-color: #00264d;
      min-width: 160px;
      box-shadow: 0px 8px 16px rgba(0,0,0,0.2);
      z-index: 1;
      top: 100%;
      left: 0;
    }

    .dropdown-content a {
      color: white;
      padding: 12px 16px;
      text-decoration: none;
      display: block;
      text-align: left;
    }

    .dropdown-content a:hover {
      background-color: #00509e;
    }

    .dropdown:hover .dropdown-content {
      display: block;
    }

    .main-content {
      flex-grow: 1;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      width: 100%;
      box-sizing: border-box;
    }

    .welcome {
      font-size: 24px;
      font-weight: bold;
      margin-bottom: 20px;
    }

    .container {
      display: flex;
      justify-content: center;
      gap: 20px;
      margin: 20px;
      width: 100%;
      box-sizing: border-box;
    }

    .box {
      width: 30%;
      padding: 20px;
      background-color: #f2f2f2;
      border-radius: 10px;
      box-shadow: 2px 2px 10px gray;
    }

    .logout {
      position: fixed;
      top: 10px;
      right: 20px;
      color: white;
      text-decoration: none;
      font-size: 1em;
      background: red;
      padding: 5px 15px;
      border-radius: 5px;
      box-shadow: red;
      z-index: 101;
    }

    /* Text Size Controls Styling */
    .text-size-controls {
      display: flex;
      align-items: center;
      justify-content: center;
      margin: 10px;
      background-color: #00264d;
      padding: 5px 15px;
      border-radius: 8px;
      color: white;
      gap: 10px;
      font-size: 16px;
    }

    .text-size-controls button {
      background: none;
      border: none;
      color: white;
      font-size: 18px;
      cursor: pointer;
      padding: 5px 8px;
      border-radius: 4px;
    }

    .text-size-controls button:hover {
      background-color: rgba(255, 255, 255, 0.2);
    }

    @media (max-width: 768px) {
      .container {
        flex-direction: column;
        align-items: center;
      }

      .box {
        width: 80%;
      }

      .nav {
        flex-direction: column;
      }
    }
  </style>
</head>
<body>
  <div class="header">
    <img src="images/glogo.jpg" alt="Logo" class="logo">
    <h1 style="text-align: center;">ScholarNest</h1>
    <div></div>
  </div>

  <a href="login.php" class="logout">Logout</a>

  <div class="nav">
    <a href="indexx.php">Home</a>
    <div class="dropdown">
      <a href="scholarsabout.html" class="dropbtn">Scholarships ▼</a>
      <div class="dropdown-content">
        <a href="community.html">Community Scholarships</a>
        <a href="pudhumaipenn.html">Pudhumaipenn/Tamil Pudhalvan</a>
        <a href="exserviceman.html">Ex-Serviceman Scholarship</a>
        <a href="centralsector.html">Central Sector Scheme</a>
      </div>
    </div>
    <a href="link.html">How to Apply</a>
    <a href="links.html">Links to Apply</a>
    <a href="feedback.html">Feedback</a>
  </div>

  <!-- ✅ Text Size Controls Bar -->
  <div class="text-size-controls">
    <span>Text Size</span>
    <button onclick="changeTextSize('small')">A−</button>
    <button onclick="changeTextSize('normal')">A</button>
    <button onclick="changeTextSize('large')">A+</button>
  </div>

  <div class="main-content">
    <div class="welcome"><h1>Welcome to ScholarNest!</h1></div>
    <div class="container">
      <div class="box">
        <h2>About the Website</h2>
        <p>This platform helps students apply for scholarships seamlessly.</p>
        <a href="about.html"><mark>Read more...</mark></a>
      </div>
      <div class="box">
        <h2>Mission</h2>
        <p>To provide equal opportunities for students in need of financial aid.</p>
      </div>
      <div class="box">
        <h2>Vision</h2>
        <p>Creating a world where education is accessible to everyone.</p>
      </div>
    </div>
  </div>

  <!-- ✅ Text Size Control Script -->
  <script>
    function changeTextSize(size) {
      const root = document.body;
      if (size === 'small') {
        root.style.fontSize = '14px';
      } else if (size === 'normal') {
        root.style.fontSize = '16px';
      } else if (size === 'large') {
        root.style.fontSize = '20px';
      }
    }
  </script>
</body>
</html>
