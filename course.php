<?php
session_start();

if (!isset($_SESSION["user_id"])) {
    header("Location: auth/login.php");
    exit;
}

require_once "config/db.php";

$userId = (int)$_SESSION["user_id"];
$userName = $_SESSION["user_name"];
$gender = $_SESSION["user_gender"] ?? null;

$avatar = $gender === "male" ? "👨‍🎓" : ($gender === "female" ? "👩‍🎓" : "🎓");

$courseId = filter_input(INPUT_GET, "id", FILTER_VALIDATE_INT);

if (!$courseId || $courseId < 1) {
    header("Location: explore.php");
    exit;
}

$courseStmt = $conn->prepare(
    "SELECT
        c.id,
        c.course_code,
        c.course_name,
        c.description,
        c.credit_hours,
        c.study_level,
        c.prerequisites,
        d.department_name,
        d.department_code
     FROM courses c
     INNER JOIN departments d ON c.department_id = d.id
     WHERE c.id = ?"
);

$courseStmt->bind_param("i", $courseId);
$courseStmt->execute();

$course = $courseStmt->get_result()->fetch_assoc();

if (!$course) {
    http_response_code(404);
    exit("Course not found.");
}

$statsStmt = $conn->prepare(
    "SELECT
        COUNT(*) AS total_reviews,
        AVG(rating) AS average_rating
     FROM feedback
     WHERE course_id = ?"
);

$statsStmt->bind_param("i", $courseId);
$statsStmt->execute();

$stats = $statsStmt->get_result()->fetch_assoc();

$reviewsStmt = $conn->prepare(
    "SELECT
        f.id,
        f.rating,
        f.grade_received,
        f.comment,
        f.created_at,
        f.is_edited,
        u.gender,
        d.department_name
     FROM feedback f
     INNER JOIN users u ON f.user_id = u.id
     LEFT JOIN departments d ON u.department_id = d.id
     WHERE f.course_id = ?
     ORDER BY f.created_at DESC, f.id DESC"
);

$reviewsStmt->bind_param("i", $courseId);
$reviewsStmt->execute();

$reviews = $reviewsStmt->get_result();

$myReviewStmt = $conn->prepare(
    "SELECT id
     FROM feedback
     WHERE user_id = ? AND course_id = ?
     LIMIT 1"
);

$myReviewStmt->bind_param("ii", $userId, $courseId);
$myReviewStmt->execute();

$myReview = $myReviewStmt->get_result()->fetch_assoc();

$totalReviews = (int)$stats["total_reviews"];

$averageRating = $stats["average_rating"] !== null
    ? number_format((float)$stats["average_rating"], 1)
    : "—";

?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>
        <?= htmlspecialchars($course["course_name"]) ?> | Course Feedback Portal
    </title>

    <link rel="stylesheet" href="assets/css/style.css?v=13">
</head>

<body>

<div class="app-shell">

    <aside class="sidebar">

        <div class="sidebar-brand">
            <div class="brand-icon">CF</div>

            <div class="brand-name">
                Course<span>Feedback</span>
            </div>
        </div>

        <div class="sidebar-profile">

            <div class="profile-avatar profile-emoji">
                <?= $avatar ?>
            </div>

            <div class="profile-info">
                <strong><?= htmlspecialchars($userName) ?></strong>
                <span>Student Account</span>
            </div>

        </div>

        <div class="sidebar-label">ACADEMIC MENU</div>

        <nav class="sidebar-nav">

            <a href="courses.php" class="sidebar-link">
                <span class="nav-icon">▦</span>
                <span>My Courses</span>
            </a>

            <a href="explore.php" class="sidebar-link active">
                <span class="nav-icon">⌕</span>
                <span>Explore Courses</span>
            </a>

            <a href="reviews.php" class="sidebar-link">
                <span class="nav-icon">▤</span>
                <span>My Evaluations</span>
            </a>

        </nav>

        <div class="sidebar-bottom">

            <div class="sidebar-divider"></div>

            <a href="auth/logout.php" class="logout-button">
                <span class="nav-icon">↪</span>
                <span>Sign Out</span>
            </a>

            <div class="sidebar-version">
                COURSE FEEDBACK PORTAL
                <span>Academic Platform</span>
            </div>

        </div>

    </aside>

    <main class="main-content">

        <div class="container">

            <a href="courses.php" class="home-back-button">
                <span>←</span>
                <span>Back to Home</span>
            </a>

            <header class="course-detail-header">

                <span class="course-code">
                    <?= htmlspecialchars($course["course_code"]) ?>
                </span>

                <h1>
                    <?= htmlspecialchars($course["course_name"]) ?>
                </h1>

                <p>
                    <?= htmlspecialchars($course["department_name"]) ?>
                    ·
                    <?= htmlspecialchars($course["department_code"]) ?>
                </p>

                <p>
                    <?= (int)$course["credit_hours"] ?> Credit Hours
                    · Level <?= (int)$course["study_level"] ?>
                </p>

                <?php if (!empty($course["description"])): ?>
                    <p><?= htmlspecialchars($course["description"]) ?></p>
                <?php endif; ?>

            </header>

            <section class="stats-grid">

                <div class="stat-card">
                    <span class="stat-label">Average Rating</span>
                    <h2><?= htmlspecialchars($averageRating) ?> / 5</h2>
                    <p>Average Course Rating</p>
                </div>

                <div class="stat-card">
                    <span class="stat-label">Total Reviews</span>
                    <h2><?= $totalReviews ?></h2>
                    <p>Student Evaluations</p>
                </div>

                <div class="stat-card">
                    <span class="stat-label">Department</span>
                    <h2><?= htmlspecialchars($course["department_code"]) ?></h2>
                    <p>Academic Department</p>
                </div>

            </section>

            <section class="reviews-section">

                <div class="section-heading">

                    <div>
                        <span class="auth-eyebrow">STUDENT EXPERIENCES</span>
                        <h2>Student Reviews</h2>
                        <p>Anonymous feedback shared by students.</p>
                    </div>

                    <span class="course-count">
                        <?= $totalReviews ?> Reviews
                    </span>

                </div>

                <?php if (!$myReview): ?>

                    <a
                        href="evaluate.php?course_id=<?= (int)$courseId ?>"
                        class="evaluate-course-button"
                    >
                        Share Your Evaluation →
                    </a>

                <?php else: ?>

                    <div class="evaluation-notice">
                        You have already evaluated this course.
                        You can manage your evaluation from My Evaluations.
                        <a href="reviews.php">My Evaluations</a>
                    </div>

                <?php endif; ?>

                <?php if ($totalReviews === 0): ?>

                    <div class="reviews-empty">
                        <div class="reviews-empty-icon">📚</div>
                        <h3>No Reviews Yet</h3>
                        <p>
                            Be the first student to share an experience
                            about this course.
                        </p>
                    </div>

                <?php else: ?>

                    <div class="reviews-list">

                        <?php while ($review = $reviews->fetch_assoc()): ?>

                            <?php
                            $reviewAvatar = $review["gender"] === "male"
                                ? "👨‍🎓"
                                : ($review["gender"] === "female" ? "👩‍🎓" : "🎓");

                            $rating = max(0, min(5, (int)$review["rating"]));
                            ?>

                            <article class="review-card">

                                <div class="review-card-header">

                                    <div class="review-author">

                                        <span class="review-avatar">
                                            <?= $reviewAvatar ?>
                                        </span>

                                        <div>

                                            <strong>
                                                <?= $review["gender"] === "male"
                                                    ? "Male Student"
                                                    : ($review["gender"] === "female"
                                                        ? "Female Student"
                                                        : "Student") ?>
                                            </strong>

                                            <span>
                                                <?= htmlspecialchars(
                                                    $review["department_name"] ?? "Department not specified"
                                                ) ?>
                                            </span>

                                        </div>

                                    </div>

                                    <div class="review-rating">

                                        <span>Grade Received</span>

                                        <strong>
                                            <?= htmlspecialchars(
                                                $review["grade_received"] ?? "—"
                                            ) ?>
                                        </strong>

                                    </div>

                                </div>

                                <div class="review-star-rating">

                                    <span class="book-rating">

                                        <?php for ($i = 1; $i <= 5; $i++): ?>

                                            <span class="<?= $i <= $rating
                                                ? "book-active"
                                                : "book-inactive" ?>">📚</span>

                                        <?php endfor; ?>

                                    </span>

                                    <span><?= $rating ?>/5</span>

                                </div>

                                <div class="review-comment">
                                    <p>
                                        <?= nl2br(htmlspecialchars($review["comment"])) ?>
                                    </p>
                                </div>

                                <div class="review-card-footer">

                                    <span>
                                        <?= htmlspecialchars(
                                            date("d M Y", strtotime($review["created_at"]))
                                        ) ?>
                                    </span>

                                    <?php if ((int)$review["is_edited"] === 1): ?>
                                        <span>Edited Evaluation</span>
                                    <?php endif; ?>

                                </div>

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
$courseStmt->close();
$statsStmt->close();
$reviewsStmt->close();
$myReviewStmt->close();
$conn->close();
?>
