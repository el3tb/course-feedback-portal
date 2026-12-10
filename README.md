# Course Feedback Portal

## Project Overview

Course Feedback Portal is a responsive university web application that allows students to explore academic courses, submit anonymous evaluations, and share their academic experiences.

This project was developed individually for the SENG 362 course.

## Project Objectives

- Improve the academic feedback process.
- Help students make informed course decisions.
- Provide anonymous course evaluations.
- Organize courses by academic department.
- Provide a responsive and user-friendly interface.

## Main Features

- Student registration and login.
- Password hashing and session management.
- Course browsing by academic department.
- Course search by name or code.
- Anonymous student reviews.
- Course ratings using a five-book rating system.
- Grade selection and written feedback.
- Create, read, update, and delete evaluations (CRUD).
- Duplicate evaluation prevention.
- Average course ratings and review statistics.
- Responsive design for desktop and mobile devices.

## Technologies Used

| Technology | Purpose |
|---|---|
| HTML5 | Web page structure |
| CSS3 | Styling and responsive design |
| JavaScript | Client-side interaction and validation |
| PHP | Server-side application logic |
| MySQL | Database management |
| XAMPP | Local development environment |
| Git and GitHub | Version control |
| Google Lighthouse | Performance evaluation |
| Draw.io | System architecture and database diagrams |

## System Architecture

The application follows a three-layer architecture:

1. Presentation Layer: HTML, CSS, and JavaScript.
2. Application Layer: PHP.
3. Database Layer: MySQL.

This architecture separates the user interface, application logic, and database operations to improve maintainability.

## Database

Database name: `course_feedback_db`

The database contains four main tables:

- `users`
- `departments`
- `courses`
- `feedback`

The application includes 408 course records across seven academic departments.

## Installation and Setup

1. Install XAMPP.

2. Download or clone this repository.

3. Place the project folder inside the XAMPP `htdocs` directory:

   `C:\xampp\htdocs\course-feedback-portal`

4. Start Apache and MySQL from the XAMPP Control Panel.

5. Open phpMyAdmin:

   `http://localhost/phpmyadmin/`

6. Create a database named:

   `course_feedback_db`

7. Import the SQL database file included in the repository.

8. Verify the database connection settings in:

   `config/db.php`

9. Open the application in your browser:

   `http://localhost/course-feedback-portal/auth/login.php`

10. Create a student account and sign in.

## Testing

The application was tested to verify:

- Student registration.
- User authentication.
- Course browsing and searching.
- Department filtering.
- Feedback submission.
- Feedback editing.
- Feedback deletion.
- Duplicate evaluation prevention.
- Responsive design.
- Error handling.

## Performance Optimization

Two optimization approaches were implemented:

1. CSS and font loading optimization.
2. Browser caching configuration for static resources.

Google Chrome Lighthouse was used to evaluate the login page before and after optimization.

| Metric | Before | After |
|---|---:|---:|
| Performance | 96 | 99 |
| Accessibility | 91 | 91 |
| Best Practices | 100 | 100 |
| SEO | 91 | 91 |
| First Contentful Paint | 2.2 s | 1.8 s |
| Largest Contentful Paint | 2.2 s | 1.8 s |

The performance score improved from 96 to 99, while FCP and LCP decreased by approximately 18.2%.

## Individual Contribution

This project was independently completed by a single student, including requirements analysis, planning, system design, database development, frontend development, backend development, testing, performance optimization, and documentation.

## Academic Information

- Course: SENG 362
- Domain: Education
- Application: Course Feedback Portal
- Project Type: Dynamic Web Application
- Development Status: Completed

## Conclusion

Course Feedback Portal provides a functional and responsive platform for academic course evaluations. The application integrates frontend technologies, server-side programming, and database management to support anonymous student feedback and course exploration.
