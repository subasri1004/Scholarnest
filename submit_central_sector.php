<?php
$servername = "localhost";
$username = "root";  // Change if needed
$password = "";  // Change if using a MySQL password
$database = "register";

// Create connection
$conn = new mysqli($servername, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die(json_encode(["status" => "error", "message" => "Connection failed: " . $conn->connect_error]));
}

// Retrieve form data
$marks = $_POST['marks'];
$eligibility = "";
$documents = "";

// Determine eligibility
if ($marks >= 450) {
    $eligibility = "Eligible for Central Sector Scheme Scholarship";
    $documents = "Mark Sheet, Transfer Certificate, Bank Passbook, Income Certificate";
} else {
    $eligibility = "Not Eligible";
}

// Insert data into database
$sql = "INSERT INTO central_sector_eligibility (marks, eligibility_status, required_documents) 
        VALUES ('$marks', '$eligibility', '$documents')";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success", "eligibility" => $eligibility, "documents" => $documents]);
} else {
    echo json_encode(["status" => "error", "message" => $conn->error]);
}

// Close connection
$conn->close();
?>
