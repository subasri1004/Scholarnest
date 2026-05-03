<?php
$servername = "localhost"; // Change this if your database is hosted remotely
$username = "root"; // Default for XAMPP/WAMP
$password = ""; // Default for XAMPP/WAMP
$dbname = "register";

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Get form data
$gender = $_POST['gender'];
$schoolType = $_POST['schoolType'];
$eligibility = "Not Eligible";
$documents = "";

// Determine eligibility
if ($gender == "Female" && ($schoolType == "Government" || $schoolType == "Government Aided")) {
    $eligibility = "Eligible for Pudhumai Penn Scholarship";
    $documents = "Community Certificate, Transfer Certificate, Bank Passbook";
} elseif ($gender == "Male" && ($schoolType == "Government" || $schoolType == "Government Aided")) {
    $eligibility = "Eligible for Tamil Pudhalvan Scholarship";
    $documents = "Community Certificate, Transfer Certificate, Bank Passbook";
}

// Insert into database
$sql = "INSERT INTO pudhumai_scholarship (gender, school_type, eligibility_status, required_documents) VALUES ('$gender', '$schoolType', '$eligibility', '$documents')";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success", "eligibility" => $eligibility, "documents" => $documents]);
} else {
    echo json_encode(["status" => "error", "message" => $conn->error]);
}

$conn->close();
?>
