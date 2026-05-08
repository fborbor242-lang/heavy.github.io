<?php
require_once 'includes/db.php';
$password = password_hash('member123', PASSWORD_DEFAULT);
$conn->query("UPDATE member_accounts SET password='$password' WHERE username='johndoe'");
echo "Test member created successfully!<br>";
echo "Username: johndoe<br>";
echo "Password: member123";
?>

