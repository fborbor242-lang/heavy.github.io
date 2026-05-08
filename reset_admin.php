<?php
require_once 'includes/db.php';
$password = password_hash('admin123', PASSWORD_DEFAULT);
$conn->query("UPDATE users SET password='$password' WHERE username='admin'");
echo "Admin password reset successfully. Username: admin | Password: admin123";
?>

