<?php

session_start();

require_once "../config/db.php";

$message = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $email = trim($_POST["email"] ?? "");
    $password = $_POST["password"] ?? "";

    if ($email === "" || $password === "") {

        $message = "Please enter your email and password.";

    } else {

        $stmt = $conn->prepare(
            "SELECT id, name, email, password, role, department_id, gender
             FROM users
             WHERE email = ?"
        );

        $stmt->bind_param("s", $email);
        $stmt->execute();

        $result = $stmt->get_result();

        if ($result->num_rows === 1) {

            $user = $result->fetch_assoc();

            if (password_verify($password, $user["password"])) {

                if ($user["department_id"] === null) {

                    $message = "Your account has no assigned department.";

                } else {

                    session_regenerate_id(true);

                    $_SESSION["user_id"] = $user["id"];
                    $_SESSION["user_name"] = $user["name"];
                    $_SESSION["user_role"] = $user["role"];
                    $_SESSION["department_id"] = $user["department_id"];
                    $_SESSION["user_gender"] = $user["gender"];

                    header("Location: ../courses.php");
                    exit;
                }

            } else {

                $message = "Incorrect email or password.";

            }

        } else {

            $message = "Incorrect email or password.";

        }

        $stmt->close();
    }
}

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Sign In | Course Feedback Portal</title>

    <link rel="stylesheet" href="../assets/css/style.css?v=8">

</head>

<body class="auth-page">

    <main class="auth-container">

        <section class="auth-brand-panel">

            <div class="auth-brand">
                Course<span>Feedback</span>
            </div>

            <div class="auth-brand-content">

                <span class="auth-eyebrow">
                    STUDENT ACADEMIC PORTAL
                </span>

                <h1>
                    Your Voice.
                    <br>
                    Your Education.
                    <br>
                    Your Impact.
                </h1>

                <p>
                    Share your academic experience,
                    evaluate your courses and help
                    improve the quality of education.
                </p>

                <div class="auth-visual">

                    <div class="auth-visual-card auth-visual-main">

                        <div class="visual-label">
                            COURSE FEEDBACK
                        </div>

                        <div class="visual-course">
                            Software Engineering
                        </div>

                        <div class="visual-grade">
                            <span>A+</span>
                            <span>A</span>
                            <span>B+</span>
                        </div>

                    </div>

                    <div class="auth-visual-card auth-visual-rating">

                        <div class="visual-label">
                            STUDENT VOICE
                        </div>

                        <div class="visual-course">
                            Your opinion matters.
                        </div>

                        <div class="visual-label">
                            Better feedback. Better education.
                        </div>

                    </div>

                </div>

            </div>

            <div class="auth-brand-footer">
                Course Feedback Portal
            </div>

        </section>


        <section class="auth-form-panel">

            <div class="auth-form-wrapper">

                <div class="auth-mobile-brand">
                    Course<span>Feedback</span>
                </div>

                <div class="auth-heading">

                    <span class="auth-eyebrow">
                        WELCOME BACK
                    </span>

                    <h2>Sign in to your account</h2>

                    <p>
                        Enter your details to continue
                        to your academic portal.
                    </p>

                </div>

                <?php if ($message !== ""): ?>

                    <div class="auth-error">
                        <?= htmlspecialchars($message) ?>
                    </div>

                <?php endif; ?>

                <form method="POST" class="auth-form">

                    <div class="form-group">

                        <label for="email">
                            Email Address
                        </label>

                        <input
                            type="email"
                            id="email"
                            name="email"
                            placeholder="name@example.com"
                            value="<?= htmlspecialchars($_POST["email"] ?? "") ?>"
                            required
                        >

                    </div>

                    <div class="form-group">

                        <label for="password">
                            Password
                        </label>

                        <input
                            type="password"
                            id="password"
                            name="password"
                            placeholder="Enter your password"
                            required
                        >

                    </div>

                    <button type="submit" class="auth-submit">
                        Sign In
                    </button>

                </form>

                <div class="auth-divider">
                    <span>NEW TO THE PORTAL?</span>
                </div>

                <a href="register.php" class="auth-register">
                    Create a Student Account
                </a>

                <p class="auth-footer">
                    Course Feedback Portal
                    <span>Academic Course Management</span>
                </p>

            </div>

        </section>

    </main>

</body>
</html>
