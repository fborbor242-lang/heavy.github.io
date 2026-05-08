<?php
session_start();
require_once 'includes/db.php';

$result = null;
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $full_name = trim($_POST['full_name']);
    $parts = explode(' ', $full_name, 2);
    $first_name = $parts[0];
    $last_name = isset($parts[1]) ? $parts[1] : '';

    $stmt = $conn->prepare("
        SELECT m.first_name, m.last_name, m.email, m.phone, u.username, u.role, u.created_at
        FROM members m
        LEFT JOIN users u ON u.member_id = m.id
        WHERE LOWER(m.first_name) = LOWER(?) AND LOWER(m.last_name) = LOWER(?)
    ");
    $stmt->bind_param("ss", $first_name, $last_name);
    $stmt->execute();
    $result = $stmt->get_result()->fetch_assoc();

    if (!$result) {
        $error = 'No member found with that name.';
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Retrieve Account - Church MS</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<div class="login-page">
    <div class="login-box">
        <h2> Retrieve Account</h2>
        <p>Enter your full name to find your account</p>

        <?php if ($error): ?>
            <div class="alert alert-danger"><?= htmlspecialchars($error) ?></div>
        <?php endif; ?>

        <form method="POST">
            <div class="form-group" style="margin-bottom:20px">
                <label>Full Name</label>
                <input type="text" name="full_name" placeholder="e.g. John Doe" required value="<?= htmlspecialchars($_POST['full_name'] ?? '') ?>">
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%;justify-content:center;padding:12px">
                Search
            </button>
        </form>

        <?php if ($result): ?>
            <div style="margin-top:20px;padding:15px;background:#f8f9fa;border-radius:8px;border:1px solid #ddd">
                <h4 style="margin-bottom:10px;color:#333">Account Details</h4>
                <table style="width:100%;font-size:14px;border-collapse:collapse">
                    <tr><td style="padding:6px 0;color:#888;width:40%">Full Name</td><td><strong><?= htmlspecialchars($result['first_name'].' '.$result['last_name']) ?></strong></td></tr>
                    <tr><td style="padding:6px 0;color:#888">Email</td><td><?= htmlspecialchars($result['email'] ?? '-') ?></td></tr>
                    <tr><td style="padding:6px 0;color:#888">Phone</td><td><?= htmlspecialchars($result['phone'] ?? '-') ?></td></tr>
                    <tr><td style="padding:6px 0;color:#888">Username</td><td><?= $result['username'] ? '<strong>'.htmlspecialchars($result['username']).'</strong>' : '<span style="color:#aaa">No account assigned</span>' ?></td></tr>
                    <tr><td style="padding:6px 0;color:#888">Role</td><td><?= $result['role'] ? ucfirst(htmlspecialchars($result['role'])) : '-' ?></td></tr>
                    <tr><td style="padding:6px 0;color:#888">Account Created</td><td><?= $result['created_at'] ?? '-' ?></td></tr>
                </table>
            </div>
        <?php endif; ?>

        <p style="text-align:center;margin-top:15px;font-size:13px">
            <a href="login.php" style="color:#4a90d9"> Back to Login</a>
        </p>
    </div>
</div>
</body>
</html>

