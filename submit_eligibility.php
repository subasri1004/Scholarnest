<?php
$servername = "localhost";
$username = "root";  // Change this if needed
$password = "";  // Change if you have a MySQL password
$database = "register";

// Create connection
$conn = new mysqli($servername, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Retrieve form data
$community = $_POST['community'];
$income = $_POST['annualIncome'];
$govJob = $_POST['govJob'];
$eligibility = "";
$documents = "";

// Determine eligibility
if ($community == "SC" && $income <= 200000 && $govJob == "No") {
    $eligibility = "Eligible for SC Scholarship";
    $documents = "Community Certificate, Income Certificate, Bank Passbook";
} elseif ($community == "BC" && $income <= 350000) {
    $eligibility = "Eligible for BC Scholarship";
    $documents = "Community Certificate, Income Certificate, Bank Passbook, Domicile Certificate";
} elseif ($community == "MBC" && $income <= 300000) {
    $eligibility = "Eligible for MBC Scholarship";
    $documents = "Community Certificate, Income Certificate, Bank Passbook, School ID";
} else {
    $eligibility = "Not Eligible";
}

// Insert data into the database
$sql = "INSERT INTO eligibility (community, annual_income, gov_job, eligibility_status, required_documents)
        VALUES ('$community', '$income', '$govJob', '$eligibility', '$documents')";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success", "eligibility" => $eligibility, "documents" => $documents]);
} else {
    echo json_encode(["status" => "error", "message" => $conn->error]);
}

// Close connection
$conn->close();
?>
