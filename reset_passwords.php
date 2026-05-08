<?php
require_once 'includes/db.php';

// Add men role if not exists
$conn->query("ALTER TABLE users MODIFY role ENUM('admin','pastor','secretary','women','youth','men') DEFAULT 'secretary'");

$admin_pass = password_hash('admin123', PASSWORD_DEFAULT);
$women_pass = password_hash('women123', PASSWORD_DEFAULT);
$youth_pass = password_hash('youth123', PASSWORD_DEFAULT);
$men_pass   = password_hash('men123',   PASSWORD_DEFAULT);

// Reset admin
$conn->query("UPDATE users SET password='$admin_pass' WHERE username='admin'");

// Women user
$check = $conn->query("SELECT id FROM users WHERE username='women'")->fetch_assoc();
if ($check) $conn->query("UPDATE users SET password='$women_pass', role='women' WHERE username='women'");
else $conn->query("INSERT INTO users (username,password,role) VALUES ('women','$women_pass','women')");

// Youth user
$check = $conn->query("SELECT id FROM users WHERE username='youth'")->fetch_assoc();
if ($check) $conn->query("UPDATE users SET password='$youth_pass', role='youth' WHERE username='youth'");
else $conn->query("INSERT INTO users (username,password,role) VALUES ('youth','$youth_pass','youth')");

// Men user
$check = $conn->query("SELECT id FROM users WHERE username='men'")->fetch_assoc();
if ($check) $conn->query("UPDATE users SET password='$men_pass', role='men' WHERE username='men'");
else $conn->query("INSERT INTO users (username,password,role) VALUES ('men','$men_pass','men')");

echo "<h3 style='color:green'>Done!</h3>";
echo "<p>✅ Admin: <b>admin / admin123</b></p>";
echo "<p>✅ Women: <b>women / women123</b></p>";
echo "<p>✅ Youth: <b>youth / youth123</b></p>";
echo "<p>✅ Men: <b>men / men123</b></p>";
echo "<br><a href='login.php' style='padding:10px 20px;background:#4f46e5;color:#fff;border-radius:6px;text-decoration:none'>Go to Login</a>";
?>

