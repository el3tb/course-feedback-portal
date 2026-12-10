
document.addEventListener("DOMContentLoaded", function () {

    const picker = document.getElementById("ratingPicker");
    const ratingInput = document.getElementById("ratingValue");
    const message = document.getElementById("ratingMessage");

    if (!picker || !ratingInput) return;

    const books = picker.querySelectorAll(".rating-option");

    function selectRating(value) {

        ratingInput.value = value;

        books.forEach(function (book) {

            const bookValue = Number(book.dataset.value);

            book.classList.toggle(
                "selected",
                bookValue <= value
            );

        });

        if (message) {
            message.textContent = "Your rating: " + value + "/5";
        }
    }

    books.forEach(function (book) {

        book.addEventListener("click", function () {
            selectRating(Number(book.dataset.value));
        });

    });

    const initialRating = Number(ratingInput.value);

    if (initialRating > 0) {
        selectRating(initialRating);
    }

});
