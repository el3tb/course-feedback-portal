<?php
session_start();

if (!isset($_SESSION["user_id"], $_SESSION["department_id"])) {
    header("Location: auth/login.php");
    exit;
}

require_once "config/db.php";

$userId = (int)$_SESSION["user_id"];
$userName = $_SESSION["user_name"];
$gender = $_SESSION["user_gender"] ?? null;

$avatar = $gender === "male" ? "👨‍🎓" : ($gender === "female" ? "👩‍🎓" : "🎓");

$courseId = filter_input(INPUT_GET, "course_id", FILTER_VALIDATE_INT);

if (!$courseId || $courseId < 1) {
    header("Location: courses.php");
    exit;
}

$grades = ["A+", "A", "B+", "B", "C+", "C", "D", "F"];

$courseStmt = $conn->prepare(
    "SELECT id, course_code, course_name, credit_hours
     FROM courses
     WHERE id = ?"
);

$courseStmt->bind_param("i", $courseId);
$courseStmt->execute();
$course = $courseStmt->get_result()->fetch_assoc();

if (!$course) {
    http_response_code(404);
    exit("Course not found.");
}

$existingStmt = $conn->prepare(
    "SELECT id, rating, grade_received, comment, created_at, updated_at, is_edited
     FROM feedback
     WHERE user_id = ? AND course_id = ?
     LIMIT 1"
);

$existingStmt->bind_param("ii", $userId, $courseId);
$existingStmt->execute();
$existingReview = $existingStmt->get_result()->fetch_assoc();

$editMode = isset($_GET["edit"]) && $_GET["edit"] === "1";
$saved = isset($_GET["saved"]);

if ($editMode && !$existingReview) {
    header("Location: course.php?id=" . $courseId);
    exit;
}

$readOnly = $existingReview && !$editMode;

$message = $saved
    ? "Your evaluation has been submitted successfully."
    : "";

$grade = $existingReview["grade_received"] ?? "";
$rating = (int)($existingReview["rating"] ?? 0);
$comment = $existingReview["comment"] ?? "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    if ($existingReview && !$editMode) {

        $message = "This evaluation already exists. You can edit it from My Evaluations.";

    } else {

        $grade = $_POST["grade_received"] ?? "";
        $rating = filter_input(INPUT_POST, "rating", FILTER_VALIDATE_INT);
        $comment = trim($_POST["comment"] ?? "");

        $commentLength = preg_match_all('/./us', $comment);

        if (!in_array($grade, $grades, true)) {

            $message = "Please select a valid grade.";

        } elseif ($rating === false || $rating === null || $rating < 1 || $rating > 5) {

            $message = "Please select a rating from 1 to 5.";

        } elseif ($comment === "") {

            $message = "Please write your feedback.";

        } elseif ($commentLength > 500) {

            $message = "Feedback cannot exceed 500 characters.";

        } else {

            if ($existingReview) {

                $reviewId = (int)$existingReview["id"];

                $stmt = $conn->prepare(
                    "UPDATE feedback
                     SET rating = ?,
                         grade_received = ?,
                         comment = ?,
                         is_edited = 1
                     WHERE id = ?
                     AND user_id = ?
                     AND course_id = ?"
                );

                $stmt->bind_param(
                    "issiii",
                    $rating,
                    $grade,
                    $comment,
                    $reviewId,
                    $userId,
                    $courseId
                );

            } else {

                $stmt = $conn->prepare(
                    "INSERT INTO feedback
                    (user_id, course_id, rating, grade_received, comment)
                    VALUES (?, ?, ?, ?, ?)"
                );

                $stmt->bind_param(
                    "iiiss",
                    $userId,
                    $courseId,
                    $rating,
                    $grade,
                    $comment
                );
            }

            $stmt->execute();
            $stmt->close();

            $existingStmt->close();
            $courseStmt->close();
            $conn->close();

            header("Location: evaluate.php?course_id=" . $courseId . "&saved=1");
            exit;
        }
    }
}

if ($existingReview && !$editMode) {
    $grade = $existingReview["grade_received"];
    $rating = (int)$existingReview["rating"];
    $comment = $existingReview["comment"];
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Course Evaluation | Course Feedback Portal</title>

    <link rel="stylesheet" href="assets/css/style.css?v=15">
    <script src="assets/js/rating.js?v=3" defer></script>
</head>

<body>

<div class="app-shell">

    <aside class="sidebar">

        <div class="sidebar-brand">
            <div class="brand-icon">CF</div>
            <div class="brand-name">Course<span>Feedback</span></div>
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

            <header class="evaluation-header">
                <span class="auth-eyebrow">STUDENT ACADEMIC PORTAL</span>
                <h1>Course Evaluation</h1>
                <p>Share your experience and help other students.</p>
            </header>

            <section class="evaluation-card">

                <div class="evaluation-course-info">

                    <span class="course-code">
                        <?= htmlspecialchars($course["course_code"]) ?>
                    </span>

                    <h2>
                        <?= htmlspecialchars($course["course_name"]) ?>
                    </h2>

                    <p>
                        <?= (int)$course["credit_hours"] ?> Credit Hours
                    </p>

                </div>

                <?php if ($message !== ""): ?>

                    <div class="<?= $saved ? "auth-success" : "auth-error" ?>">
                        <?= htmlspecialchars($message) ?>
                    </div>

                <?php endif; ?>

                <?php if ($readOnly): ?>

                    <div class="evaluation-notice">
                        Your evaluation has been submitted successfully.
                        This is a read-only view.
                    </div>

                    <div class="evaluation-field">

                        <label>Grade Received</label>

                        <div class="evaluation-readonly">
                            <?= htmlspecialchars($grade) ?>
                        </div>

                    </div>

                    <div class="evaluation-field">

                        <label>Course Rating</label>

                        <div class="review-star-rating">

                            <span class="book-rating">

                                <?php for ($i = 1; $i <= 5; $i++): ?>

                                    <span class="<?= $i <= $rating ? "book-active" : "book-inactive" ?>">📚</span>

                                <?php endfor; ?>

                            </span>

                            <span><?= $rating ?>/5</span>

                        </div>

                    </div>

                    <div class="evaluation-field">

                        <label>Your Feedback</label>

                        <div class="evaluation-readonly evaluation-comment-readonly">
                            <?= nl2br(htmlspecialchars($comment)) ?>
                        </div>

                    </div>

                    <a href="course.php?id=<?= (int)$courseId ?>" class="evaluation-submit">
                        View Public Course Reviews
                    </a>

                    <a href="reviews.php" class="evaluation-secondary-button">
                        Go to My Evaluations
                    </a>

                <?php else: ?>

                    <?php if ($existingReview): ?>

                        <div class="evaluation-notice">
                            You are editing your previous evaluation.
                        </div>

                    <?php endif; ?>

                    <?php if (!$existingReview && $message !== "" && !$saved): ?>

                        <div class="auth-error">
                            <?= htmlspecialchars($message) ?>
                        </div>

                    <?php endif; ?>

                    <form method="POST" id="evaluationForm">

                        <div class="evaluation-field">

                            <label for="grade_received">
                                Grade Received
                            </label>

                            <p class="evaluation-hint">
                                Select the grade you received in this course.
                            </p>

                            <select
                                name="grade_received"
                                id="grade_received"
                                required
                            >

                                <option value="">Select your grade</option>

                                <?php foreach ($grades as $option): ?>

                                    <option
                                        value="<?= $option ?>"
                                        <?= $grade === $option ? "selected" : "" ?>
                                    >
                                        <?= $option ?>
                                    </option>

                                <?php endforeach; ?>

                            </select>

                        </div>

                        <div class="evaluation-field">

                            <label>Course Rating</label>

                            <p class="evaluation-hint">
                                Rate your experience from 1 to 5 books.
                            </p>

                            <input
                                type="hidden"
                                name="rating"
                                id="ratingValue"
                                value="<?= (int)$rating ?>"
                                required
                            >

                            <div class="rating-picker" id="ratingPicker">

                                <?php for ($i = 1; $i <= 5; $i++): ?>

                                    <button
                                        type="button"
                                        class="rating-option <?= $i <= $rating ? "selected" : "" ?>"
                                        data-value="<?= $i ?>"
                                        aria-label="<?= $i ?> out of 5"
                                        aria-pressed="<?= $i <= $rating ? "true" : "false" ?>"
                                    >📚</button>

                                <?php endfor; ?>

                            </div>

                            <p id="ratingMessage" class="evaluation-hint" aria-live="polite">
                                <?= $rating > 0 ? "Your rating: " . $rating . "/5" : "No rating selected" ?>
                            </p>

                        </div>

                        <div class="evaluation-field">

                            <label for="comment">
                                Your Feedback
                            </label>

                            <p class="evaluation-hint">
                                Share your experience. Maximum 500 characters.
                            </p>

                            <textarea
                                id="comment"
                                name="comment"
                                rows="6"
                                maxlength="500"
                                placeholder="Share your experience about this course..."
                                required
                            ><?= htmlspecialchars($comment) ?></textarea>

                            <div class="character-counter">

                                <span>Maximum 500 characters</span>

                                <span id="characterCount">
                                    0 / 500
                                </span>

                            </div>

                        </div>

                        <button type="submit" class="evaluation-submit">
                            <?= $existingReview ? "Update Evaluation" : "Submit Evaluation" ?>
                        </button>

                    </form>

                <?php endif; ?>

            </section>

        </div>

    </main>

</div>

<script>
document.addEventListener("DOMContentLoaded", function () {

    const commentField = document.getElementById("comment");
    const characterCount = document.getElementById("characterCount");

    if (commentField && characterCount) {

        function updateCharacterCount() {

            const length = Array.from(commentField.value).length;

            characterCount.textContent = length + " / 500";

            characterCount.classList.toggle(
                "character-limit",
                length >= 450
            );
        }

        commentField.addEventListener("input", updateCharacterCount);

        updateCharacterCount();
    }

});
</script>

</body>
</html>

<?php
$existingStmt->close();
$courseStmt->close();
$conn->close();
?>
