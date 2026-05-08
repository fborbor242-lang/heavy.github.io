<?php
require_once 'includes/db.php';

// Insert default department passwords
$depts = ['women' => 'women123', 'men' => 'men123', 'youth' => 'youth123', 'children' => 'children123'];
foreach ($depts as $dept => $pass) {
    $hashed = password_hash($pass, PASSWORD_DEFAULT);
    $conn->query("INSERT INTO dept_passwords (department, password) VALUES ('$dept', '$hashed') ON DUPLICATE KEY UPDATE password='$hashed'");
}

// Update existing members approval_status to approved
$conn->query("UPDATE members SET approval_status='approved' WHERE approval_status IS NULL OR approval_status=''");

echo "<h3>Setup Complete!</h3>";
echo "<table border='1' cellpadding='8'>";
echo "<tr><th>Department</th><th>Password</th></tr>";
foreach ($depts as $dept => $pass) {
    echo "<tr><td>".ucfirst($dept)."</td><td>$pass</td></tr>";
}
echo "</table>";
echo "<br><a href='login.php'>Go to Login</a>";
?>

