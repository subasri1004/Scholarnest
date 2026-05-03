<?php
$host = "localhost";  // Change if necessary
$user = "root";       // Change if necessary
$pass = "";           // Change if necessary
$dbname = "register"; // Change to your actual database name

$conn = new mysqli($host, $user, $pass, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Get user input
$name = $_POST['name'];
$email = $_POST['email'];
$message = $_POST['message'];

// SQL Query
$sql = "INSERT INTO feedback (name, email, message) VALUES ('$name', '$email', '$message')";

if ($conn->query($sql) === TRUE) {
    echo "<script>alert('Feedback submitted successfully!'); window.location.href='feedback.html';</script>";
} else {
    echo "<script>alert('Error submitting feedback: " . $conn->error . "'); window.location.href='feedback.html';</script>";
}

$conn->close();
?>
