<?php
$host = "localhost";  // Change if necessary
$user = "root";       // Change if necessary
$pass = "";           // Change if necessary
$dbname = "register"; // Change to your actual database name

$conn = new mysqli($host, $user, $pass, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "SELECT * FROM feedback ORDER BY submitted_at DESC";
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Feedback</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; margin: 20px; }
        table { width: 80%; margin: auto; border-collapse: collapse; }
        th, td { padding: 10px; border: 1px solid #ddd; text-align: left; }
        th { background-color: #f4f4f4; }
        a { text-decoration: none; padding: 10px 15px; background: blue; color: white; border-radius: 5px; }
    </style>
</head>
<body>

    <h2>Submitted Feedback</h2>
    
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Feedback</th>
            <th>Submitted At</th>
        </tr>
        <?php
        if ($result->num_rows > 0) {
            while ($row = $result->fetch_assoc()) {
                echo "<tr>
                        <td>{$row['id']}</td>
                        <td>{$row['name']}</td>
                        <td>{$row['email']}</td>
                        <td>{$row['message']}</td>
                        <td>{$row['submitted_at']}</td>
                      </tr>";
            }
        } else {
            echo "<tr><td colspan='5'>No feedback available.</td></tr>";
        }
        ?>
    </table>

    <br>
    <a href="feedback.html">Back to Feedback Form</a>

</body>
</html>

<?php
$conn->close();
?>
