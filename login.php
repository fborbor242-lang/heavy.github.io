<?php
session_start();
require_once 'includes/db.php';

// Already logged in as staff/admin
if (isset($_SESSION['user_id'])) {
    $role = $_SESSION['role'];
    if ($role === 'admin' || $role === 'pastor' || $role === 'secretary') header('Location: pages/dashboard.php');
    elseif ($role === 'women')    header('Location: pages/women/dashboard.php');
    elseif ($role === 'men')      header('Location: pages/men/dashboard.php');
    elseif ($role === 'youth')    header('Location: pages/youth/dashboard.php');
    elseif ($role === 'children') header('Location: pages/children/dashboard.php');
    else header('Location: pages/dashboard.php');
    exit();
}

// Already logged in as member
if (isset($_SESSION['member_id'])) {
    header('Location: member_portal/dashboard.php'); exit();
}

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim($_POST['username']);
    $password = $_POST['password'];

    // Check staff/admin users table first
    $stmt = $conn->prepare("SELECT * FROM users WHERE username = ?");
    $stmt->bind_param("s", $username);
    $stmt->execute();
    $user = $stmt->get_result()->fetch_assoc();

    if ($user && password_verify($password, $user['password'])) {
        $_SESSION['user_id']  = $user['id'];
        $_SESSION['username'] = $user['username'];
        $_SESSION['role']     = $user['role'];
        $role = $user['role'];
        if ($role === 'admin' || $role === 'pastor' || $role === 'secretary') header('Location: pages/dashboard.php');
        elseif ($role === 'women')    header('Location: pages/women/dashboard.php');
        elseif ($role === 'men')      header('Location: pages/men/dashboard.php');
        elseif ($role === 'youth')    header('Location: pages/youth/dashboard.php');
        elseif ($role === 'children') header('Location: pages/children/dashboard.php');
        else header('Location: pages/dashboard.php');
        exit();
    }

    // Check member accounts table
    $stmt2 = $conn->prepare("SELECT ma.*, m.first_name, m.last_name, m.gender FROM member_accounts ma JOIN members m ON ma.member_id=m.id WHERE ma.username=? AND ma.status='active'");
    $stmt2->bind_param("s", $username);
    $stmt2->execute();
    $member = $stmt2->get_result()->fetch_assoc();

    if ($member && password_verify($password, $member['password'])) {
        $_SESSION['member_id']       = $member['member_id'];
        $_SESSION['member_username'] = $member['username'];
        $_SESSION['member_name']     = $member['first_name'].' '.$member['last_name'];
        $_SESSION['member_gender']   = $member['gender'];
        $conn->query("UPDATE member_accounts SET last_login=NOW() WHERE id=".$member['id']);
        header('Location: member_portal/dashboard.php');
        exit();
    }

    $error = 'Invalid username or password.';
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Love Baptist Church - Login</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<div class="login-page">
    <div class="login-box">
        <h2> Love Baptist Church</h2>
        <p>Sign in to your account</p>

        <?php if ($error): ?>
            <div class="alert alert-danger"><?= $error ?></div>
        <?php endif; ?>

        <form method="POST">
            <div class="form-group" style="margin-bottom:15px">
                <label>Username</label>
                <input type="text" name="username" placeholder="Enter username" required autofocus>
            </div>
            <div class="form-group" style="margin-bottom:20px">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter password" required>
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%;justify-content:center;padding:12px">Login</button>
        </form>

        <div style="margin-top:20px;border-top:1px solid #eee;padding-top:15px;text-align:center">
            <p style="font-size:13px;margin-bottom:8px">
                <a href="retrieve_account.php" style="color:#4a90d9">Forgot your account?</a>
            </p>
            <p style="font-size:13px">
                Don't have an account? <a href="member_portal/register.php" style="color:#27ae60">Register here</a>
            </p>
        </div>
    </div>
</div>
</body>
</html>

