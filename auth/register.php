<?php

session_start();

require_once "../config/db.php";

if (isset($_SESSION["user_id"])) {
    header("Location: ../courses.php");
    exit;
}

$message = "";
$name = "";
$email = "";
$gender = "";
$selectedDepartment = "";

$departments = $conn->query(
    "SELECT id, department_code, department_name
     FROM departments
     ORDER BY department_name ASC"
);

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $name = trim($_POST["name"] ?? "");
    $email = trim($_POST["email"] ?? "");
    $gender = $_POST["gender"] ?? "";
    $password = $_POST["password"] ?? "";
    $confirmPassword = $_POST["confirm_password"] ?? "";
    $selectedDepartment = $_POST["department_id"] ?? "";

    if (
        $name === "" ||
        $email === "" ||
        $gender === "" ||
        $password === "" ||
        $confirmPassword === "" ||
        $selectedDepartment === ""
    ) {

        $message = "Please fill in all fields.";

    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {

        $message = "Please enter a valid email address.";

    } elseif (!in_array($gender, ["male", "female"], true)) {

        $message = "Please select your gender.";

    } elseif (strlen($password) < 8) {

        $message = "Password must be at least 8 characters.";

    } elseif ($password !== $confirmPassword) {

        $message = "Passwords do not match.";

    } elseif (
        !ctype_digit($selectedDepartment) ||
        (int)$selectedDepartment < 1
    ) {

        $message = "Please select a valid department.";

    } else {

        $departmentId = (int)$selectedDepartment;

        $deptCheck = $conn->prepare(
            "SELECT id FROM departments WHERE id = ?"
        );

        $deptCheck->bind_param("i", $departmentId);
        $deptCheck->execute();
        $deptCheck->store_result();

        if ($deptCheck->num_rows === 0) {

            $message = "Selected department does not exist.";

        } else {

            $check = $conn->prepare(
                "SELECT id FROM users WHERE email = ?"
            );

            $check->bind_param("s", $email);
            $check->execute();
            $check->store_result();

            if ($check->num_rows > 0) {

                $message = "This email is already registered.";

            } else {

                $hashedPassword = password_hash(
                    $password,
                    PASSWORD_DEFAULT
                );

                $role = "student";

                $stmt = $conn->prepare(
                    "INSERT INTO users
                    (name, email, gender, department_id, password, role)
                    VALUES (?, ?, ?, ?, ?, ?)"
                );

                $stmt->bind_param(
                    "sssiss",
                    $name,
                    $email,
                    $gender,
                    $departmentId,
                    $hashedPassword,
                    $role
                );

                $stmt->execute();

                $newUserId = $conn->insert_id;

                session_regenerate_id(true);

                $_SESSION["user_id"] = $newUserId;
                $_SESSION["user_name"] = $name;
                $_SESSION["user_role"] = $role;
                $_SESSION["department_id"] = $departmentId;
                $_SESSION["user_gender"] = $gender;

                $stmt->close();
                $check->close();
                $deptCheck->close();

                header("Location: ../courses.php");
                exit;
            }

            $check->close();
        }

        $deptCheck->close();
    }
}

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Account | Course Feedback Portal</title>

    <link rel="stylesheet" href="../assets/css/style.css?v=9">

</head>

<body class="auth-page">

    <main class="auth-container">

        <section class="auth-brand-panel">

            <div class="auth-brand">
                Course<span>Feedback</span>
            </div>

            <div class="auth-brand-content">

                <span class="auth-eyebrow">
                    JOIN OUR ACADEMIC COMMUNITY
                </span>

                <h1>
                    Be Part of
                    <br>
                    Better Education.
                </h1>

                <p>
                    Create your student account,
                    select your academic department
                    and share your experience
                    to make education better.
                </p>

                <div class="auth-visual">

                    <div class="auth-visual-card auth-visual-main">

                        <div class="visual-label">
                            YOUR ACADEMIC PROFILE
                        </div>

                        <div class="visual-course">
                            Student Account
                        </div>

                        <div class="visual-grade">
                            <span>A+</span>
                            <span>A</span>
                            <span>B+</span>
                        </div>

                    </div>

                    <div class="auth-visual-card auth-visual-rating">

                        <div class="visual-label">
                            YOUR FEEDBACK
                        </div>

                        <div class="visual-course">
                            Make an Impact.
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
                        GET STARTED
                    </span>

                    <h2>Create your account</h2>

                    <p>
                        Enter your information to join
                        the academic feedback community.
                    </p>

                </div>

                <?php if ($message !== ""): ?>

                    <div class="auth-error">
                        <?= htmlspecialchars($message) ?>
                    </div>

                <?php endif; ?>

                <form method="POST" class="auth-form">

                    <div class="form-group">

                        <label for="name">Full Name</label>

                        <input
                            type="text"
                            id="name"
                            name="name"
                            placeholder="Enter your full name"
                            value="<?= htmlspecialchars($name) ?>"
                            required
                        >

                    </div>

                    <div class="form-group">

                        <label for="email">Email Address</label>

                        <input
                            type="email"
                            id="email"
                            name="email"
                            placeholder="name@example.com"
                            value="<?= htmlspecialchars($email) ?>"
                            required
                        >

                    </div>

                    <div class="form-group">

                        <label for="gender">Gender</label>

                        <select id="gender" name="gender" required>

                            <option value="">Select your gender</option>

                            <option value="male"
                                <?= $gender === "male" ? "selected" : "" ?>>
                                Male
                            </option>

                            <option value="female"
                                <?= $gender === "female" ? "selected" : "" ?>>
                                Female
                            </option>

                        </select>

                    </div>

                    <div class="form-group">

                        <label for="department_id">
                            Academic Department
                        </label>

                        <select
                            id="department_id"
                            name="department_id"
                            required
                        >

                            <option value="">
                                Select your department
                            </option>

                            <?php while ($dept = $departments->fetch_assoc()): ?>

                                <option
                                    value="<?= (int)$dept["id"] ?>"
                                    <?= (string)$selectedDepartment ===
                                        (string)$dept["id"] ? "selected" : "" ?>
                                >

                                    <?= htmlspecialchars($dept["department_name"]) ?>
                                    (<?= htmlspecialchars($dept["department_code"]) ?>)

                                </option>

                            <?php endwhile; ?>

                        </select>

                    </div>

                    <div class="form-group">

                        <label for="password">Password</label>

                        <input
                            type="password"
                            id="password"
                            name="password"
                            placeholder="At least 8 characters"
                            required
                        >

                    </div>

                    <div class="form-group">

                        <label for="confirm_password">
                            Confirm Password
                        </label>

                        <input
                            type="password"
                            id="confirm_password"
                            name="confirm_password"
                            placeholder="Confirm your password"
                            required
                        >

                    </div>

                    <button type="submit" class="auth-submit">
                        Create Account
                    </button>

                </form>

                <div class="auth-divider">
                    <span>ALREADY HAVE AN ACCOUNT?</span>
                </div>

                <a href="login.php" class="auth-register">
                    Sign In to Your Account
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
