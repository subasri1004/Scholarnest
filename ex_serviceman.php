<?php
header("Content-Type: application/json"); // Ensure JSON response format

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "register";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    echo json_encode(["error" => "Database connection failed"]);
    exit();
}

$service_force = isset($_POST['force']) ? trim($_POST['force']) : '';

if (empty($service_force)) {
    echo json_encode(["error" => "Please select a force"]);
    exit();
}

// Check eligibility based on selected force
if ($service_force === "None") {
    $eligibility = "Not Eligible";
    $documents = "";
} else {
    $eligibility = "Eligible for Ex-Serviceman Scholarship";
    $documents = "Service Certificate, Discharge Book, Bank Passbook";
}

// Store the data in the database
$sql = "INSERT INTO ex_serviceman_scholarship (service_force, eligibility_status, required_documents) 
        VALUES ('$service_force', '$eligibility', '$documents')";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success", "eligibility" => $eligibility, "documents" => $documents]);
} else {
    echo json_encode(["error" => "Database error: " . $conn->error]);
}

$conn->close();
?>
