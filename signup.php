<?php
session_start();

include("db.php");

if($_SERVER['REQUEST_METHOD']=="POST"){
    $firstname=$_POST['fname'];
    $lastname=$_POST['lname'];
    $email=$_POST['email'];
    $password=$_POST['pass'];

    if(!empty($email) && !empty($password) && !is_numeric($email)){
        $query="insert into form(fname,lname,email,pass) values('$firstname','$lastname','$email','$password')";

        mysqli_query($con,$query);

        echo"<script type='text/javascript'> alert('Successfully Register')</script>";
    }
    else{
        echo"<script type='text/javascript'> alert('Please enter some valid information')</script>";
    }
}

?>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="signup">
        <h1>Sign Up</h1>
        <form method="POST">
            <label>First Name</label>
            <input type="text" name="fname" required>
            <label>Last Name</label>
            <input type="text" name="lname" required>
            <label>Email</label>
            <input type="text" name="email" required>
            <label>Password</label>
            <input type="password" name="pass" required>
            <input type="submit" name="" value="Submit">
        </form>
        <p>Alread have an account? <a href="login.php">Login Here</a></p>
    </div>
</body>
</html>