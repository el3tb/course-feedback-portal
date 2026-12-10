<?php
session_start();

if (!isset($_SESSION["user_id"])) {
    header("Location: auth/login.php");
    exit;
}

require_once "config/db.php";

$userName = $_SESSION["user_name"];
$gender = $_SESSION["user_gender"] ?? null;
$avatar = $gender === "male" ? "👨‍🎓" : ($gender === "female" ? "👩‍🎓" : "🎓");

$search = trim($_GET["q"] ?? "");
$departmentId = filter_input(INPUT_GET, "department_id", FILTER_VALIDATE_INT) ?: 0;

$departments = $conn->query(
    "SELECT id, department_name, department_code
     FROM departments
     ORDER BY department_name"
);

$sql = "SELECT
            c.id, c.course_code, c.course_name, c.description,
            c.credit_hours, c.study_level,
            d.department_name, d.department_code,
            COUNT(f.id) AS review_count,
            AVG(f.rating) AS average_rating
        FROM courses c
        INNER JOIN departments d ON c.department_id = d.id
        LEFT JOIN feedback f ON f.course_id = c.id
        WHERE 1=1";

$params = [];
$types = "";

if ($departmentId > 0) {
    $sql .= " AND c.department_id = ?";
    $params[] = $departmentId;
    $types .= "i";
}

if ($search !== "") {
    $sql .= " AND (c.course_name LIKE ? OR c.course_code LIKE ?)";
    $term = "%" . $search . "%";
    $params[] = $term;
    $params[] = $term;
    $types .= "ss";
}

$sql .= " GROUP BY c.id, c.course_code, c.course_name, c.description,
          c.credit_hours, c.study_level, d.department_name, d.department_code
          ORDER BY d.department_name, c.course_code";

$stmt = $conn->prepare($sql);

if ($params) {
    $stmt->bind_param($types, ...$params);
}

$stmt->execute();
$courses = $stmt->get_result();
?>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Explore Courses | Course Feedback Portal</title>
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
        <a href="courses.php" class="sidebar-link">
            <span class="nav-icon">▦</span><span>My Courses</span>
        </a>
        <a href="explore.php" class="sidebar-link active">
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

    <header class="reviews-header">
        <span class="auth-eyebrow">ACADEMIC COURSE DIRECTORY</span>
        <h1>Explore Courses</h1>
        <p>Discover courses across all academic departments and read student experiences.</p>
    </header>

    <form method="GET" class="explore-filters">

        <div class="form-group">
            <label for="q">Search Course</label>
            <input
                type="search"
                id="q"
                name="q"
                value="<?= htmlspecialchars($search) ?>"
                placeholder="Enter course name or course code"
            >
        </div>

        <div class="form-group">
            <label for="department_id">Academic Department</label>
            <select name="department_id" id="department_id">
                <option value="0">All Departments</option>
                <?php while ($department = $departments->fetch_assoc()): ?>
                    <option
                        value="<?= (int)$department["id"] ?>"
                        <?= $departmentId === (int)$department["id"] ? "selected" : "" ?>
                    >
                        <?= htmlspecialchars($department["department_name"]) ?>
                        (<?= htmlspecialchars($department["department_code"]) ?>)
                    </option>
                <?php endwhile; ?>
            </select>
        </div>

        <button type="submit" class="evaluation-submit">Search Courses</button>
        <a href="explore.php" class="explore-reset">Clear Filters</a>

    </form>

    <section class="courses-section">

        <div class="section-heading">
            <div>
                <span class="auth-eyebrow">COURSE DIRECTORY</span>
                <h2>Available Courses</h2>
                <p>Browse courses and view anonymous student evaluations.</p>
            </div>
        </div>

        <?php if ($courses->num_rows === 0): ?>

            <div class="reviews-empty">
                <div class="reviews-empty-icon">🔎</div>
                <h3>No Courses Found</h3>
                <p>Try another course name, code or department.</p>
            </div>

        <?php else: ?>

            <div class="courses-grid">

                <?php while ($course = $courses->fetch_assoc()): ?>

                    <article class="course">

                        <div class="course-top">
                            <span class="course-code"><?= htmlspecialchars($course["course_code"]) ?></span>
                            <span class="course-hours"><?= (int)$course["credit_hours"] ?> Credits</span>
                        </div>

                        <h3><?= htmlspecialchars($course["course_name"]) ?></h3>

                        <p class="course-description">
                            <?= htmlspecialchars($course["department_name"]) ?>
                        </p>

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

                <?php endwhile; ?>

            </div>

        <?php endif; ?>

    </section>

</div>
</main>
</div>

</body>
</html>

<?php
$stmt->close();
$conn->close();
?>
