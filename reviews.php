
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

if (empty($_SESSION["csrf_token"])) {
    $_SESSION["csrf_token"] = bin2hex(random_bytes(32));
}

$csrfToken = $_SESSION["csrf_token"];
$actionMessage = "";
$actionType = "error";

if ($_SERVER["REQUEST_METHOD"] === "POST" && ($_POST["action"] ?? "") === "delete") {

    $submittedToken = $_POST["csrf_token"] ?? "";
    $reviewId = filter_input(INPUT_POST, "review_id", FILTER_VALIDATE_INT);

    if (!is_string($submittedToken) || !hash_equals($csrfToken, $submittedToken)) {

        $actionMessage = "Invalid request. Please refresh the page and try again.";

    } elseif (!$reviewId || $reviewId < 1) {

        $actionMessage = "Invalid evaluation.";

    } else {

        $deleteStmt = $conn->prepare(
            "DELETE FROM feedback
             WHERE id = ? AND user_id = ?"
        );

        $deleteStmt->bind_param("ii", $reviewId, $userId);
        $deleteStmt->execute();

        if ($deleteStmt->affected_rows === 1) {

            $deleteStmt->close();
            $conn->close();

            header("Location: reviews.php?deleted=1");
            exit;

        } else {

            $actionMessage = "Evaluation not found or you are not authorized to delete it.";

        }

        $deleteStmt->close();
    }
}

if (isset($_GET["deleted"]) && $_GET["deleted"] === "1") {
    $actionMessage = "Your evaluation has been deleted successfully.";
    $actionType = "success";
}

$summaryStmt = $conn->prepare(
    "SELECT
        COUNT(*) AS total_reviews,
        COUNT(DISTINCT course_id) AS evaluated_courses,
        SUM(CASE WHEN is_edited = 1 THEN 1 ELSE 0 END) AS edited_reviews
     FROM feedback
     WHERE user_id = ?"
);

$summaryStmt->bind_param("i", $userId);
$summaryStmt->execute();

$summary = $summaryStmt->get_result()->fetch_assoc();

$reviewsStmt = $conn->prepare(
    "SELECT
        f.id,
        f.course_id,
        f.rating,
        f.grade_received,
        f.comment,
        f.created_at,
        f.updated_at,
        f.is_edited,
        c.course_code,
        c.course_name,
        d.department_name
     FROM feedback f
     INNER JOIN courses c ON f.course_id = c.id
     INNER JOIN departments d ON c.department_id = d.id
     WHERE f.user_id = ?
     ORDER BY f.updated_at DESC, f.id DESC"
);

$reviewsStmt->bind_param("i", $userId);
$reviewsStmt->execute();

$reviews = $reviewsStmt->get_result();

$totalReviews = (int)$summary["total_reviews"];
$evaluatedCourses = (int)$summary["evaluated_courses"];
$editedReviews = (int)($summary["edited_reviews"] ?? 0);

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Evaluations | Course Feedback Portal</title>

    <link rel="stylesheet" href="assets/css/style.css?v=14">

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

            <a href="explore.php" class="sidebar-link">
                <span class="nav-icon">⌕</span>
                <span>Explore Courses</span>
            </a>

            <a href="reviews.php" class="sidebar-link active">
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

            <header class="reviews-header">

                <span class="auth-eyebrow">YOUR ACADEMIC RECORD</span>

                <h1>My Evaluations</h1>

                <p>
                    Manage your submitted course evaluations.
                </p>

            </header>

            <?php if ($actionMessage !== ""): ?>

                <div class="<?= $actionType === "success" ? "auth-success" : "auth-error" ?>">
                    <?= htmlspecialchars($actionMessage) ?>
                </div>

            <?php endif; ?>

            <section class="stats-grid">

                <div class="stat-card">
                    <span class="stat-label">Total Evaluations</span>
                    <h2><?= $totalReviews ?></h2>
                    <p>Submitted Evaluations</p>
                </div>

                <div class="stat-card">
                    <span class="stat-label">Evaluated Courses</span>
                    <h2><?= $evaluatedCourses ?></h2>
                    <p>Courses Reviewed</p>
                </div>

                <div class="stat-card">
                    <span class="stat-label">Edited Evaluations</span>
                    <h2><?= $editedReviews ?></h2>
                    <p>Updated Evaluations</p>
                </div>

            </section>

            <section class="reviews-section">

                <div class="section-heading">

                    <div>
                        <span class="auth-eyebrow">FEEDBACK HISTORY</span>
                        <h2>Your Evaluations</h2>

                        <p>
                            Your personal evaluation management page.
                        </p>

                    </div>

                    <span class="course-count">
                        <?= $totalReviews ?> Records
                    </span>

                </div>

                <?php if ($totalReviews === 0): ?>

                    <div class="reviews-empty">

                        <div class="reviews-empty-icon">📚</div>

                        <h3>No Evaluations Yet</h3>

                        <p>
                            You have not submitted any course evaluations yet.
                        </p>

                        <a href="explore.php" class="reviews-back-button">
                            Explore Courses
                        </a>

                    </div>

                <?php else: ?>

                    <div class="reviews-list">

                        <?php while ($review = $reviews->fetch_assoc()): ?>

                            <?php
                            $rating = max(0, min(5, (int)$review["rating"]));
                            ?>

                            <article class="review-card">

                                <div class="review-card-header">

                                    <div>

                                        <span class="course-code">
                                            <?= htmlspecialchars($review["course_code"]) ?>
                                        </span>

                                        <h3>
                                            <?= htmlspecialchars($review["course_name"]) ?>
                                        </h3>

                                        <p class="review-department">
                                            <?= htmlspecialchars($review["department_name"]) ?>
                                        </p>

                                    </div>

                                    <div class="review-rating">

                                        <span>Grade Received</span>

                                        <strong>
                                            <?= htmlspecialchars($review["grade_received"] ?? "—") ?>
                                        </strong>

                                    </div>

                                </div>

                                <div class="review-star-rating">

                                    <span class="book-rating">

                                        <?php for ($i = 1; $i <= 5; $i++): ?>

                                            <span class="<?= $i <= $rating ? "book-active" : "book-inactive" ?>">📚</span>

                                        <?php endfor; ?>

                                    </span>

                                    <span><?= $rating ?>/5</span>

                                </div>

                                <div class="review-comment">

                                    <span>YOUR COMMENT</span>

                                    <p>
                                        <?= nl2br(htmlspecialchars($review["comment"])) ?>
                                    </p>

                                </div>

                                <div class="review-card-footer">

                                    <span>
                                        Submitted:
                                        <?= htmlspecialchars(
                                            date("d M Y", strtotime($review["created_at"]))
                                        ) ?>
                                    </span>

                                    <?php if ((int)$review["is_edited"] === 1): ?>
                                        <span>Edited Evaluation</span>
                                    <?php endif; ?>

                                </div>

                                <div class="review-actions">

                                    <a
                                        href="evaluate.php?course_id=<?= (int)$review["course_id"] ?>&edit=1"
                                        class="evaluate-course-button"
                                    >
                                        Edit Evaluation →
                                    </a>

                                    <form
                                        method="POST"
                                        class="delete-evaluation-form"
                                        onsubmit="return confirm('Are you sure you want to delete this evaluation? This action cannot be undone.');"
                                    >

                                        <input
                                            type="hidden"
                                            name="action"
                                            value="delete"
                                        >

                                        <input
                                            type="hidden"
                                            name="review_id"
                                            value="<?= (int)$review["id"] ?>"
                                        >

                                        <input
                                            type="hidden"
                                            name="csrf_token"
                                            value="<?= htmlspecialchars($csrfToken) ?>"
                                        >

                                        <button
                                            type="submit"
                                            class="delete-evaluation-button"
                                        >
                                            Delete Evaluation
                                        </button>

                                    </form>

                                    <a
                                        href="course.php?id=<?= (int)$review["course_id"] ?>"
                                        class="explore-reset"
                                    >
                                        View Public Course Reviews
                                    </a>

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
$summaryStmt->close();
$reviewsStmt->close();
$conn->close();
?>
