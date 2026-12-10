<?php
session_start();

if (!isset($_SESSION["user_id"], $_SESSION["department_id"])) {
    header("Location: auth/login.php");
    exit;
}

require_once "config/db.php";

$userId = (int)$_SESSION["user_id"];
$departmentId = (int)$_SESSION["department_id"];
$userName = $_SESSION["user_name"];
$gender = $_SESSION["user_gender"] ?? null;
$avatar = $gender === "male" ? "👨‍🎓" : ($gender === "female" ? "👩‍🎓" : "🎓");

$deptStmt = $conn->prepare(
    "SELECT department_name, department_code FROM departments WHERE id = ?"
);
$deptStmt->bind_param("i", $departmentId);
$deptStmt->execute();
$department = $deptStmt->get_result()->fetch_assoc();

if (!$department) {
    exit("Department not found.");
}

$stmt = $conn->prepare(
    "SELECT c.id, c.course_code, c.course_name, c.description,
            c.study_level, c.credit_hours, c.prerequisites,
            c.course_type,
            (SELECT COUNT(*) FROM feedback f WHERE f.course_id = c.id) AS review_count,
            (SELECT AVG(f.rating) FROM feedback f WHERE f.course_id = c.id) AS average_rating
     FROM courses c
     WHERE c.department_id = ?
     ORDER BY c.study_level, c.course_code"
);

$stmt->bind_param("i", $departmentId);
$stmt->execute();
$result = $stmt->get_result();

$levels = [];
$totalCourses = 0;

while ($course = $result->fetch_assoc()) {
    $levels[$course["study_level"]][] = $course;
    $totalCourses++;
}

$totalLevels = count(array_filter(array_keys($levels), fn($level) => (int)$level > 0));

$types = [
    "required" => "Required Course",
    "department_elective" => "Department Elective",
    "free_elective" => "Free Elective"
];
?>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Courses | Course Feedback Portal</title>
<link rel="stylesheet" href="assets/css/style.css?v=12">
</head>
<body>

<div class="app-shell">

<aside class="sidebar">
    <div class="sidebar-brand">
        <div class="brand-icon">CF</div>
        <div class="brand-name">Course<span>Feedback</span></div>
    </div>

    <div class="sidebar-profile">
        <div class="profile-avatar profile-emoji"><?= $avatar ?></div>
        <div class="profile-info">
            <strong><?= htmlspecialchars($userName) ?></strong>
            <span>Student Account</span>
        </div>
    </div>

    <div class="sidebar-label">ACADEMIC MENU</div>

    <nav class="sidebar-nav">
        <a href="courses.php" class="sidebar-link active">
            <span class="nav-icon">▦</span><span>My Courses</span>
        </a>
        <a href="explore.php" class="sidebar-link">
            <span class="nav-icon">⌕</span><span>Explore Courses</span>
        </a>
        <a href="reviews.php" class="sidebar-link">
            <span class="nav-icon">▤</span><span>My Evaluations</span>
        </a>
    </nav>

    <div class="sidebar-bottom">
        <div class="sidebar-divider"></div>
        <a href="auth/logout.php" class="logout-button">
            <span class="nav-icon">↪</span><span>Sign Out</span>
        </a>
        <div class="sidebar-version">
            COURSE FEEDBACK PORTAL
            <span>Academic Platform</span>
        </div>
    </div>
</aside>

<main class="main-content">
<div class="container">

    <header class="header">
        <span class="auth-eyebrow">STUDENT ACADEMIC PORTAL</span>
        <h1>Welcome, <?= htmlspecialchars($userName) ?>!</h1>
        <h2><?= htmlspecialchars($department["department_name"]) ?></h2>
        <p>Department Code: <?= htmlspecialchars($department["department_code"]) ?></p>
        <p>Explore your courses and share your academic feedback.</p>
        <a href="explore.php" class="evaluate-course-button">Explore All Departments →</a>
    </header>

    <section class="stats-grid">
        <div class="stat-card">
            <span class="stat-label">Total Courses</span>
            <h2><?= $totalCourses ?></h2>
            <p>Available Courses</p>
        </div>
        <div class="stat-card">
            <span class="stat-label">Study Levels</span>
            <h2><?= $totalLevels ?></h2>
            <p>Academic Levels</p>
        </div>
        <div class="stat-card">
            <span class="stat-label">Department</span>
            <h2><?= htmlspecialchars($department["department_code"]) ?></h2>
            <p>Your Academic Department</p>
        </div>
    </section>

    <section class="courses-section">
        <div class="section-heading">
            <div>
                <span class="auth-eyebrow">YOUR ACADEMIC JOURNEY</span>
                <h2>My Courses</h2>
                <p>Courses in your academic department.</p>
            </div>
            <span class="course-count"><?= $totalCourses ?> Courses</span>
        </div>

        <?php if (!$levels): ?>
            <div class="empty">
                <h3>No Courses Available</h3>
                <p>There are currently no courses assigned to your department.</p>
            </div>
        <?php else: ?>

            <?php foreach ($levels as $level => $courses): ?>
                <section class="level">
                    <div class="level-heading">
                        <h2><?= (int)$level === 0 ? "Summer Training" : "Level " . (int)$level ?></h2>
                        <span class="course-count"><?= count($courses) ?> Courses</span>
                    </div>

                    <div class="courses-grid">
                        <?php foreach ($courses as $course): ?>
                            <article class="course">
                                <div class="course-top">
                                    <span class="course-code"><?= htmlspecialchars($course["course_code"]) ?></span>
                                    <span class="course-hours"><?= (int)$course["credit_hours"] ?> Credits</span>
                                </div>

                                <h3><?= htmlspecialchars($course["course_name"]) ?></h3>

                                <div class="course-type">
                                    <?= htmlspecialchars($types[$course["course_type"] ?? ""] ?? ($course["course_type"] ?? "Course")) ?>
                                </div>

                                <?php if ($course["description"]): ?>
                                    <p class="course-description"><?= htmlspecialchars($course["description"]) ?></p>
                                <?php endif; ?>

                                <div class="course-footer">
                                    <span>Prerequisite:</span>
                                    <?= htmlspecialchars($course["prerequisites"] ?: "None") ?>
                                </div>

                                <div class="course-public-rating">
                                    <?= $course["average_rating"] !== null
                                        ? "★ " . number_format((float)$course["average_rating"], 1) . " / 5"
                                        : "No ratings yet" ?>
                                    · <?= (int)$course["review_count"] ?> Reviews
                                </div>

                                <a href="course.php?id=<?= (int)$course["id"] ?>" class="evaluate-course-button">
                                    View Course & Reviews →
                                </a>
                            </article>
                        <?php endforeach; ?>
                    </div>
                </section>
            <?php endforeach; ?>

        <?php endif; ?>
    </section>

    <footer class="page-footer">
        <span>Course Feedback Portal</span>
        <span>Academic Course Management</span>
    </footer>

</div>
</main>
</div>

</body>
</html>

<?php
$stmt->close();
$deptStmt->close();
$conn->close();
?>
