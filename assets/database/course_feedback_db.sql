-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- مضيف: 127.0.0.1:3307
-- وقت الجيل: 10 ديسمبر 2026 الساعة 17:59
-- إصدار الخادم: 10.11.16-MariaDB
-- نسخة PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- قاعدة بيانات: `course_feedback_db`
--

-- --------------------------------------------------------

--
-- بنية الجدول `courses`
--

CREATE TABLE `courses` (
  `id` int(11) NOT NULL,
  `course_code` varchar(20) NOT NULL,
  `course_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `department_id` int(11) NOT NULL,
  `study_level` tinyint(3) UNSIGNED NOT NULL,
  `credit_hours` decimal(3,1) DEFAULT NULL,
  `prerequisites` varchar(255) DEFAULT NULL,
  `course_type` varchar(30) NOT NULL DEFAULT 'required'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `courses`
--

INSERT INTO `courses` (`id`, `course_code`, `course_name`, `description`, `created_at`, `department_id`, `study_level`, `credit_hours`, `prerequisites`, `course_type`) VALUES
(1, 'ENGL 100', 'English Language', NULL, '2026-12-10 13:26:31', 1, 1, 2.0, NULL, 'required'),
(2, 'ETEC 115', 'Computer and Information', NULL, '2026-12-10 13:26:31', 1, 1, 2.0, NULL, 'required'),
(3, 'MATH 101', 'Calculus I', NULL, '2026-12-10 13:26:31', 1, 1, 4.0, NULL, 'required'),
(4, 'PHYS 101', 'General Physics', NULL, '2026-12-10 13:26:31', 1, 1, 4.0, 'MATH 101', 'required'),
(5, 'ENGL 1004', 'Pre-intermediate English', NULL, '2026-12-10 13:26:31', 1, 1, 4.0, NULL, 'required'),
(6, 'ENG 0013', 'Engineering Principle', NULL, '2026-12-10 13:26:31', 1, 1, 2.0, NULL, 'required'),
(7, 'MATH 102', 'Calculus II', NULL, '2026-12-10 13:28:18', 1, 2, 4.0, 'MATH 101', 'required'),
(8, 'ENGL 1005', 'Intermediate English', NULL, '2026-12-10 13:28:18', 1, 2, 4.0, 'ENGL 1004', 'required'),
(9, 'ENG 0023', 'Engineering Drawings and Modelling', NULL, '2026-12-10 13:28:18', 1, 2, 2.0, 'ENG 0013', 'required'),
(10, 'CSCE 0213', 'Critical Thinking and Study Skills', NULL, '2026-12-10 13:28:18', 1, 2, 2.0, NULL, 'required'),
(11, 'CSCE 0313', 'Creativity and Innovation', NULL, '2026-12-10 13:28:18', 1, 2, 2.0, NULL, 'required'),
(12, 'CSCE 0323', 'Interactive and Communication Skills', NULL, '2026-12-10 13:28:18', 1, 2, 2.0, NULL, 'required'),
(13, 'CSCE 101', 'Computer Programming I', NULL, '2026-12-10 13:29:09', 1, 3, 4.0, NULL, 'required'),
(14, 'ENGL 109', 'English for Computer', NULL, '2026-12-10 13:29:09', 1, 3, 2.0, NULL, 'required'),
(15, 'CENG 121', 'Digital Logic', NULL, '2026-12-10 13:29:09', 1, 3, 4.0, 'PHYS 101', 'required'),
(16, 'CSCE 121', 'Discrete Structures', NULL, '2026-12-10 13:29:09', 1, 3, 3.0, 'MATH 101', 'required'),
(17, 'ARB 100', 'Arabic Language Skill', NULL, '2026-12-10 13:29:09', 1, 3, 2.0, NULL, 'required'),
(18, 'CSCE 102', 'Computer Programming II', NULL, '2026-12-10 13:29:59', 1, 4, 4.0, 'CSCE 101', 'required'),
(19, 'SENG 231', 'Intro. to Software Engineering', NULL, '2026-12-10 13:29:59', 1, 4, 3.0, 'CSCE 101', 'required'),
(20, 'MATH 201', 'Calculus III', NULL, '2026-12-10 13:29:59', 1, 4, 3.0, 'MATH 102', 'required'),
(21, 'CRCL 115', 'University Life Skills', NULL, '2026-12-10 13:29:59', 1, 4, 3.0, NULL, 'required'),
(22, 'IC 111', 'Islamic Culture', NULL, '2026-12-10 13:29:59', 1, 4, 2.0, NULL, 'required'),
(23, 'SENG 232', 'Data Structures & Algorithms', NULL, '2026-12-10 13:30:59', 1, 5, 4.0, 'CSCE 102', 'required'),
(24, 'SENG 233', 'Ethics in Software Engineers', NULL, '2026-12-10 13:30:59', 1, 5, 2.0, 'SENG 231', 'required'),
(25, 'CSCE 233', 'Probability & Statistics', NULL, '2026-12-10 13:30:59', 1, 5, 3.0, 'CSCE 121', 'required'),
(26, 'MATH 260', 'Intro. to Diff. Eq & Lin. Algebra', NULL, '2026-12-10 13:30:59', 1, 5, 3.0, 'MATH 102', 'required'),
(27, 'EDUC 115', 'Work Values and Ethics', NULL, '2026-12-10 13:30:59', 1, 5, 2.0, NULL, 'required'),
(28, 'SENG 241', 'Software Requirements Engineering', NULL, '2026-12-10 13:31:43', 1, 6, 3.0, 'SENG 231', 'required'),
(29, 'SENG 242', 'User Experience Design', NULL, '2026-12-10 13:31:43', 1, 6, 3.0, 'SENG 233', 'required'),
(30, 'SENG 243', 'Programming Languages & Paradigms', NULL, '2026-12-10 13:31:43', 1, 6, 3.0, 'SENG 232', 'required'),
(31, 'CENG 241', 'Computer Organisation', NULL, '2026-12-10 13:31:43', 1, 6, 4.0, 'CENG 121', 'required'),
(32, 'EDUC 125', 'Entrepreneurship', NULL, '2026-12-10 13:31:43', 1, 6, 2.0, NULL, 'required'),
(33, 'SENG 351', 'Database Management Systems', NULL, '2026-12-10 13:32:39', 1, 7, 4.0, 'SENG 232', 'required'),
(34, 'SENG 352', 'Software Design & Architecture', NULL, '2026-12-10 13:32:39', 1, 7, 3.0, 'SENG 241', 'required'),
(35, 'SENG 353', 'Software Project Management', NULL, '2026-12-10 13:32:39', 1, 7, 2.0, 'SENG 233', 'required'),
(36, 'SENG 354', 'Software Engineering Seminar', NULL, '2026-12-10 13:32:39', 1, 7, 1.0, 'SENG 242', 'required'),
(37, 'CSCE 351', 'Operating Systems', NULL, '2026-12-10 13:32:39', 1, 7, 4.0, 'CENG 241', 'required'),
(38, 'CSCE 353', 'Computer Networks', NULL, '2026-12-10 13:32:39', 1, 7, 4.0, 'CENG 241', 'required'),
(39, 'SENG 361', 'Engineering Software as a Service', NULL, '2026-12-10 13:33:40', 1, 8, 3.0, 'SENG 232', 'required'),
(40, 'SENG 362', 'Web Engineering', NULL, '2026-12-10 13:33:40', 1, 8, 4.0, 'SENG 351', 'required'),
(41, 'SENG 363', 'Software Modelling & Simulation', NULL, '2026-12-10 13:33:40', 1, 8, 3.0, 'SENG 352', 'required'),
(42, 'SENG 364', 'Software Testing & Quality Assurance', NULL, '2026-12-10 13:33:40', 1, 8, 3.0, 'SENG 352', 'required'),
(43, 'SENG 365', 'Security Fundamentals', NULL, '2026-12-10 13:33:40', 1, 8, 3.0, 'CSCE 353', 'required'),
(44, 'SENG 401', 'COOP Training', NULL, '2026-12-10 13:34:01', 1, 9, 10.0, 'SENG 362 & SENG 364', 'required'),
(45, 'SENG 470', 'Graduation Project I (online)', NULL, '2026-12-10 13:34:01', 1, 9, 2.0, 'SENG 362 & SENG 363', 'required'),
(46, 'SENG 480', 'Graduation Project II', NULL, '2026-12-10 13:34:21', 1, 10, 4.0, 'SENG 470', 'required'),
(51, 'SENG 490', 'Selected Topics I', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'Department approval', 'department_elective'),
(52, 'SENG 491', 'Selected Topics II', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'Department approval', 'department_elective'),
(53, 'SENG 492', 'Mobile Application Development', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'SENG 362', 'department_elective'),
(54, 'SENG 493', 'Game Design & Development', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'SENG 363', 'department_elective'),
(55, 'SENG 494', 'Advanced Computer Programming', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'SENG 362', 'department_elective'),
(56, 'SENG 495', 'Research Methodology', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'SENG 241 and SENG 362', 'department_elective'),
(57, 'SENG 496', 'Information Visualization', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'SENG 363', 'department_elective'),
(58, 'SENG 497', 'Secure Software Engineering', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'SENG 365', 'department_elective'),
(59, 'SENG 498', 'Fund. of Artificial Intelligence', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'SENG 361', 'department_elective'),
(60, 'SENG 499', 'Fund. of Data Sciences', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, 'SENG 361', 'department_elective'),
(61, 'ECN 103', 'Principles of Microeconomics', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, NULL, 'free_elective'),
(62, 'ECON 403', 'Engineering Economics', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, NULL, 'free_elective'),
(63, 'MGT 103', 'Principles of Management', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, NULL, 'free_elective'),
(64, 'MGT 212', 'Legal Environment', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, NULL, 'free_elective'),
(65, 'MKTB 103', 'Principles of Marketing', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, NULL, 'free_elective'),
(66, 'SCOL 101', 'Principles of Sociology', NULL, '2026-12-10 13:37:50', 1, 10, 3.0, NULL, 'free_elective'),
(67, 'CSCE 101', 'Computer Programming I', NULL, '2026-12-10 13:39:55', 2, 1, 4.0, NULL, 'required'),
(68, 'ENGL 109', 'English for Computer', NULL, '2026-12-10 13:39:55', 2, 1, 2.0, NULL, 'required'),
(69, 'MATH 101', 'Calculus I', NULL, '2026-12-10 13:39:55', 2, 1, 4.0, NULL, 'required'),
(70, 'PHYS 101', 'General Physics I', NULL, '2026-12-10 13:39:55', 2, 1, 4.0, 'Co-requisite: MATH 101', 'required'),
(71, 'ETEC 115', 'Computer and Information', NULL, '2026-12-10 13:39:55', 2, 1, 2.0, NULL, 'required'),
(72, 'ENGL 100', 'English Language', NULL, '2026-12-10 13:39:55', 2, 1, 2.0, NULL, 'required'),
(73, 'CSCE 102', 'Computer Programming II', NULL, '2026-12-10 13:39:55', 2, 2, 4.0, 'CSCE 101', 'required'),
(74, 'CSCE 121', 'Discrete Structures', NULL, '2026-12-10 13:39:55', 2, 2, 3.0, 'MATH 101', 'required'),
(75, 'CENG 121', 'Digital Logic', NULL, '2026-12-10 13:39:55', 2, 2, 4.0, 'PHYS 101', 'required'),
(76, 'MATH 102', 'Calculus II', NULL, '2026-12-10 13:39:55', 2, 2, 4.0, 'MATH 101', 'required'),
(77, 'CRCL 115', 'University Life Skills', NULL, '2026-12-10 13:39:55', 2, 2, 3.0, NULL, 'required'),
(78, 'ISEC 231', 'Introduction to Information Security', NULL, '2026-12-10 13:39:55', 2, 3, 3.0, 'CSCE 101', 'required'),
(79, 'SENG 232', 'Data Structures & Algorithms', NULL, '2026-12-10 13:39:55', 2, 3, 4.0, 'CSCE 102', 'required'),
(80, 'CENG 241', 'Computer Organisation', NULL, '2026-12-10 13:39:55', 2, 3, 4.0, 'CENG 121', 'required'),
(81, 'CSCE 233', 'Probability & Statistics', NULL, '2026-12-10 13:39:55', 2, 3, 3.0, 'CSCE 121', 'required'),
(82, 'MATH 260', 'Intro. to Diff. Eq & Lin. Algebra', NULL, '2026-12-10 13:39:55', 2, 3, 3.0, 'MATH 102', 'required'),
(83, 'ISEC 241', 'Web Design and Development', NULL, '2026-12-10 13:39:55', 2, 4, 3.0, 'CSCE 102', 'required'),
(84, 'ISEC 242', 'Information Security Management', NULL, '2026-12-10 13:39:55', 2, 4, 3.0, 'ISEC 231', 'required'),
(85, 'ISEC 243', 'Machine Learning for Security', NULL, '2026-12-10 13:39:55', 2, 4, 4.0, 'ISEC 231 & SENG 232', 'required'),
(86, 'CSCE 353', 'Computer Networks', NULL, '2026-12-10 13:39:55', 2, 4, 4.0, 'CENG 241', 'required'),
(87, 'SENG 351', 'Database Management Systems', NULL, '2026-12-10 13:39:55', 2, 4, 4.0, 'SENG 232', 'required'),
(88, 'ISEC 351', 'Network Security', NULL, '2026-12-10 13:39:55', 2, 5, 3.0, 'ISEC 231 & CSCE 353', 'required'),
(89, 'ISEC 352', 'DB Administration and Security', NULL, '2026-12-10 13:39:55', 2, 5, 3.0, 'ISEC 231 & SENG 351', 'required'),
(90, 'ISEC 353', 'Web Security', NULL, '2026-12-10 13:39:55', 2, 5, 3.0, 'ISEC 241', 'required'),
(91, 'ISEC 354', 'Information Security Polices and Laws', NULL, '2026-12-10 13:39:55', 2, 5, 3.0, 'ISEC 242', 'required'),
(92, 'CSCE 352', 'Operating Systems', NULL, '2026-12-10 13:39:55', 2, 5, 4.0, 'CENG 241', 'required'),
(93, 'IC 111', 'Islamic Culture', NULL, '2026-12-10 13:39:55', 2, 5, 2.0, NULL, 'required'),
(94, 'ISEC 361', 'Wireless and Mobile Security', NULL, '2026-12-10 13:39:55', 2, 6, 3.0, 'ISEC 351', 'required'),
(95, 'ISEC 362', 'Digital Forensics', NULL, '2026-12-10 13:39:55', 2, 6, 3.0, 'ISEC 352 & CENG 241', 'required'),
(96, 'ISEC 363', 'Secure Software Development', NULL, '2026-12-10 13:39:55', 2, 6, 3.0, 'ISEC 353 & ISEC 231 & CSCE 102', 'required'),
(97, 'ISEC 364', 'Ethical Hacking', NULL, '2026-12-10 13:39:55', 2, 6, 3.0, 'ISEC 354', 'required'),
(98, 'ARB 100', 'Arabic Language Skills', NULL, '2026-12-10 13:39:55', 2, 6, 2.0, NULL, 'required'),
(99, 'EDUC 115', 'Work Values and Ethics', NULL, '2026-12-10 13:39:55', 2, 6, 2.0, NULL, 'required'),
(100, 'ISEC 400', 'Summer Training', NULL, '2026-12-10 13:39:55', 2, 0, 2.0, 'ISEC 363 & ISEC 364 & 85 Credits', 'required'),
(101, 'ISEC 401', 'COOP Training', NULL, '2026-12-10 13:39:55', 2, 7, 8.0, 'ISEC 363 & ISEC 364 & 85 Credits', 'required'),
(102, 'ISEC 470', 'Graduation Project I (Online)', NULL, '2026-12-10 13:39:55', 2, 7, 2.0, 'ISEC 351 & ISEC 364', 'required'),
(103, 'ISEC 480', 'Graduation Project II', NULL, '2026-12-10 13:39:55', 2, 8, 4.0, 'ISEC 470', 'required'),
(104, 'EDUC 125', 'Entrepreneurship', NULL, '2026-12-10 13:39:55', 2, 8, 2.0, NULL, 'required'),
(105, 'ISEC 491', 'Selected topics in security II', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 351', 'department_elective'),
(106, 'ISEC 490', 'Selected topics in security I', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 351', 'department_elective'),
(107, 'ISEC 489', 'Information Hiding', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 352', 'department_elective'),
(108, 'ISEC 488', 'IoT Security', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 351', 'department_elective'),
(109, 'ISEC 487', 'E-Commerce', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 353', 'department_elective'),
(110, 'ISEC 486', 'Information System Audit', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 354', 'department_elective'),
(111, 'ISEC 485', 'Reverse Engineering', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 242', 'department_elective'),
(112, 'ISEC 484', 'Vulnerability Analysis and Risk Management', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 242', 'department_elective'),
(113, 'ISEC 483', 'Cloud Computing & Security', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 351', 'department_elective'),
(114, 'ISEC 482', 'Data Security-Data Science', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 352', 'department_elective'),
(115, 'ISEC 481', 'Cryptography', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, 'ISEC 363', 'department_elective'),
(116, 'ECN 103', 'Principles of Microeconomics', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, NULL, 'free_elective'),
(117, 'ECON 403', 'Engineering Economics', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, NULL, 'free_elective'),
(118, 'MGT 103', 'Principles of Management', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, NULL, 'free_elective'),
(119, 'MGT 212', 'Legal Environment', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, NULL, 'free_elective'),
(120, 'MKTB 103', 'Principles of Marketing', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, NULL, 'free_elective'),
(121, 'SCOL 101', 'Principles of Sociology', NULL, '2026-12-10 13:39:55', 2, 8, 3.0, NULL, 'free_elective'),
(122, 'CSCE 101', 'Computer Programming I', NULL, '2026-12-10 13:41:15', 3, 1, 4.0, NULL, 'required'),
(123, 'ENGL 109', 'English for Computer', NULL, '2026-12-10 13:41:15', 3, 1, 2.0, NULL, 'required'),
(124, 'MATH 101', 'Calculus I', NULL, '2026-12-10 13:41:15', 3, 1, 4.0, NULL, 'required'),
(125, 'PHYS 101', 'General Physics I', NULL, '2026-12-10 13:41:15', 3, 1, 4.0, 'Co-requisite: MATH 101', 'required'),
(126, 'ETEC 115', 'Computer and Information', NULL, '2026-12-10 13:41:15', 3, 1, 2.0, NULL, 'required'),
(127, 'ENGL 100', 'English Language', NULL, '2026-12-10 13:41:15', 3, 1, 2.0, NULL, 'required'),
(128, 'CSCE 102', 'Computer Programming II', NULL, '2026-12-10 13:41:15', 3, 2, 4.0, 'CSCE 101', 'required'),
(129, 'CSCE 121', 'Discrete Structures', NULL, '2026-12-10 13:41:15', 3, 2, 3.0, 'MATH 101', 'required'),
(130, 'CENG 121', 'Digital Logic', NULL, '2026-12-10 13:41:15', 3, 2, 4.0, 'PHYS 101', 'required'),
(131, 'MATH 102', 'Calculus II', NULL, '2026-12-10 13:41:15', 3, 2, 4.0, 'MATH 101', 'required'),
(132, 'CRCL 115', 'University Life Skills', NULL, '2026-12-10 13:41:15', 3, 2, 3.0, NULL, 'required'),
(133, 'AINT 231', 'Introduction to AI', NULL, '2026-12-10 13:41:15', 3, 3, 3.0, 'CSCE 102', 'required'),
(134, 'AINT 232', 'AI Ethics', NULL, '2026-12-10 13:41:15', 3, 3, 2.0, NULL, 'required'),
(135, 'CSCE 231', 'Data Structures', NULL, '2026-12-10 13:41:15', 3, 3, 4.0, 'CSCE 102', 'required'),
(136, 'CSCE 232', 'Software Engineering', NULL, '2026-12-10 13:41:15', 3, 3, 3.0, 'CSCE 101', 'required'),
(137, 'CENG 241', 'Computer Organization', NULL, '2026-12-10 13:41:15', 3, 3, 4.0, 'CENG 121', 'required'),
(138, 'ARB 100', 'Arabic Language Skill', NULL, '2026-12-10 13:41:15', 3, 3, 2.0, NULL, 'required'),
(139, 'CSCE 233', 'Probability & Statistics', NULL, '2026-12-10 13:41:15', 3, 4, 3.0, 'CSCE 121', 'required'),
(140, 'MATH 260', 'Intro. to Diff. Eq & Lin. Algebra', NULL, '2026-12-10 13:41:15', 3, 4, 3.0, 'MATH 102', 'required'),
(141, 'CSCE 241', 'Design and Analysis of Algorithms', NULL, '2026-12-10 13:41:15', 3, 4, 3.0, 'CSCE 121 & CSCE 231', 'required'),
(142, 'CSCE 353', 'Computer Networks', NULL, '2026-12-10 13:41:15', 3, 4, 4.0, 'CENG 241', 'required'),
(143, 'IC 111', 'Islamic Culture', NULL, '2026-12-10 13:41:15', 3, 4, 2.0, NULL, 'required'),
(144, 'EDUC 115', 'Work Values and Ethics', NULL, '2026-12-10 13:41:15', 3, 4, 2.0, NULL, 'required'),
(145, 'AINT 351', 'Data Mining', NULL, '2026-12-10 13:41:15', 3, 5, 4.0, 'AINT 231 & CSCE 241', 'required'),
(146, 'AINT 352', 'Pattern Recognition', NULL, '2026-12-10 13:41:15', 3, 5, 3.0, 'AINT 231 & CSCE 241', 'required'),
(147, 'AINT 353', 'Image Processing', NULL, '2026-12-10 13:41:15', 3, 5, 3.0, 'AINT 231 & CSCE 241', 'required'),
(148, 'CSCE 352', 'Operating Systems', NULL, '2026-12-10 13:41:15', 3, 5, 4.0, 'CENG 241', 'required'),
(149, 'CSCE 351', 'Databases Systems', NULL, '2026-12-10 13:41:15', 3, 5, 4.0, 'CSCE 241', 'required'),
(150, 'AINT 361', 'Machine Learning', NULL, '2026-12-10 13:41:15', 3, 6, 4.0, 'AINT 352', 'required'),
(151, 'AINT 362', 'Neural Networks', NULL, '2026-12-10 13:41:15', 3, 6, 3.0, 'AINT 352', 'required'),
(152, 'AINT 363', 'Introduction to Robotics', NULL, '2026-12-10 13:41:15', 3, 6, 3.0, 'AINT 352', 'required'),
(153, 'AINT 364', 'Introduction to Big Data', NULL, '2026-12-10 13:41:15', 3, 6, 3.0, 'AINT 351 & AINT 353', 'required'),
(154, 'CSCE 363', 'Fundamental of Security', NULL, '2026-12-10 13:41:15', 3, 6, 3.0, 'CSCE 353', 'required'),
(155, 'EDUC 125', 'Entrepreneurship', NULL, '2026-12-10 13:41:15', 3, 6, 2.0, NULL, 'required'),
(156, 'AINT 400', 'Summer Training', NULL, '2026-12-10 13:41:15', 3, 0, 2.0, 'AINT 232 & AINT 361 & 85 Credits', 'required'),
(157, 'AINT 401', 'COOP Training', NULL, '2026-12-10 13:41:15', 3, 7, 8.0, 'AINT 232 & AINT 361 & 85 Credits', 'required'),
(158, 'AINT 470', 'Graduation Project I (Online)', NULL, '2026-12-10 13:41:15', 3, 7, 2.0, 'AINT 361 & CSCE 232', 'required'),
(159, 'AINT 480', 'Graduation Project II', NULL, '2026-12-10 13:41:15', 3, 8, 4.0, 'AINT 470', 'required'),
(160, 'AINT 481', 'Soft Computing', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'CSCE 241', 'department_elective'),
(161, 'AINT 482', 'Deep Learning', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 362', 'department_elective'),
(162, 'AINT 483', 'Multi-agent systems', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 363', 'department_elective'),
(163, 'AINT 484', 'Artificial Intelligence for Cyber Security', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'CSCE 363', 'department_elective'),
(164, 'AINT 485', 'Natural Language Processing', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 352', 'department_elective'),
(165, 'AINT 486', 'AI for IoT', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 364', 'department_elective'),
(166, 'AINT 487', 'AI Programming', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 361', 'department_elective'),
(167, 'AINT 488', 'Game Theory', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 363', 'department_elective'),
(168, 'AINT 489', 'Information retrieval', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 351', 'department_elective'),
(169, 'AINT 490', 'Selected Topics in Artificial Intelligence I', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 361', 'department_elective'),
(170, 'AINT 491', 'Selected Topics in Artificial Intelligence II', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 361', 'department_elective'),
(171, 'AINT 492', 'Virtual Reality', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 231', 'department_elective'),
(172, 'AINT 493', 'Speech recognition', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 352', 'department_elective'),
(173, 'AINT 494', 'Principle of Projects Management', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 364', 'department_elective'),
(174, 'AINT 495', 'Computer Vision', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 362', 'department_elective'),
(175, 'AINT 496', 'High-performance Computing', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'CSCE 241', 'department_elective'),
(176, 'AINT 497', 'Reinforcement learning', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, 'AINT 361', 'department_elective'),
(177, 'ECN 103', 'Principles of Microeconomics', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, NULL, 'free_elective'),
(178, 'ECON 403', 'Engineering Economics', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, NULL, 'free_elective'),
(179, 'MGT 103', 'Principles of Management', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, NULL, 'free_elective'),
(180, 'MGT 212', 'Legal Environment', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, NULL, 'free_elective'),
(181, 'MKTB 103', 'Principles of Marketing', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, NULL, 'free_elective'),
(182, 'SCOL 101', 'Principles of Sociology', NULL, '2026-12-10 13:41:15', 3, 8, 3.0, NULL, 'free_elective'),
(183, 'CSCE 101', 'Computer Programming I', NULL, '2026-12-10 13:41:55', 4, 1, 4.0, NULL, 'required'),
(184, 'ENGL 109', 'English for Computer', NULL, '2026-12-10 13:41:55', 4, 1, 2.0, NULL, 'required'),
(185, 'MATH 101', 'Calculus I', NULL, '2026-12-10 13:41:55', 4, 1, 4.0, NULL, 'required'),
(186, 'PHYS 101', 'General Physics I', NULL, '2026-12-10 13:41:55', 4, 1, 4.0, 'Co-requisite: MATH 101', 'required'),
(187, 'ETEC 115', 'Computer and Information', NULL, '2026-12-10 13:41:55', 4, 1, 2.0, NULL, 'required'),
(188, 'ENGL 100', 'English Language', NULL, '2026-12-10 13:41:55', 4, 1, 2.0, NULL, 'required'),
(189, 'CSCE 102', 'Computer Programming II', NULL, '2026-12-10 13:41:55', 4, 2, 4.0, 'CSCE 101', 'required'),
(190, 'CSCE 121', 'Discrete Structures', NULL, '2026-12-10 13:41:55', 4, 2, 3.0, 'MATH 101', 'required'),
(191, 'CENG 121', 'Digital Logic', NULL, '2026-12-10 13:41:55', 4, 2, 4.0, 'PHYS 101', 'required'),
(192, 'MATH 102', 'Calculus II', NULL, '2026-12-10 13:41:55', 4, 2, 4.0, 'MATH 101', 'required'),
(193, 'CRCL 115', 'University Life Skills', NULL, '2026-12-10 13:41:55', 4, 2, 3.0, NULL, 'required'),
(194, 'DSCE 231', 'Fundamentals of Data Science I', NULL, '2026-12-10 13:41:55', 4, 3, 3.0, 'CSCE 121', 'required'),
(195, 'CSCE 231', 'Data Structures', NULL, '2026-12-10 13:41:55', 4, 3, 4.0, 'CSCE 102', 'required'),
(196, 'CSCE 232', 'Software Engineering', NULL, '2026-12-10 13:41:55', 4, 3, 3.0, 'CSCE 101', 'required'),
(197, 'CSCE 233', 'Probability & Statistics', NULL, '2026-12-10 13:41:55', 4, 3, 3.0, 'CSCE 121', 'required'),
(198, 'ARB 100', 'Arabic Language Skills', NULL, '2026-12-10 13:41:55', 4, 3, 2.0, NULL, 'required'),
(199, 'IC 111', 'Islamic Culture', NULL, '2026-12-10 13:41:55', 4, 3, 2.0, NULL, 'required'),
(200, 'DSCE 241', 'Fundamentals of Data Science II', NULL, '2026-12-10 13:41:55', 4, 4, 3.0, 'DSCE 231', 'required'),
(201, 'CSCE 241', 'Design and Analysis of Algorithms', NULL, '2026-12-10 13:41:55', 4, 4, 3.0, 'CSCE 121 & CSCE 231', 'required'),
(202, 'CENG 241', 'Computer Organisation', NULL, '2026-12-10 13:41:55', 4, 4, 4.0, 'CENG 121', 'required'),
(203, 'MATH 260', 'Intro. to Diff. Eq & Lin. Algebra', NULL, '2026-12-10 13:41:55', 4, 4, 3.0, 'MATH 102', 'required'),
(204, 'EDUC 115', 'Work Values and Ethics', NULL, '2026-12-10 13:41:55', 4, 4, 2.0, NULL, 'required'),
(205, 'DSCE 351', 'Fundamentals of Machine Learning', NULL, '2026-12-10 13:41:55', 4, 5, 3.0, 'DSCE 241', 'required'),
(206, 'DSCE 352', 'Data Governance', NULL, '2026-12-10 13:41:55', 4, 5, 2.0, 'DSCE 231', 'required'),
(207, 'CSCE 351', 'Databases Systems', NULL, '2026-12-10 13:41:55', 4, 5, 4.0, 'CSCE 241', 'required'),
(208, 'CSCE 352', 'Operating Systems', NULL, '2026-12-10 13:41:55', 4, 5, 4.0, 'CENG 241', 'required'),
(209, 'CSCE 353', 'Computer Networks', NULL, '2026-12-10 13:41:55', 4, 5, 4.0, 'CENG 241', 'required'),
(210, 'DSCE 361', 'Fundamentals of Data Mining', NULL, '2026-12-10 13:41:55', 4, 6, 3.0, 'DSCE 351', 'required'),
(211, 'DSCE 362', 'Data Visualization', NULL, '2026-12-10 13:41:55', 4, 6, 3.0, 'DSCE 351', 'required'),
(212, 'DSCE 363', 'Data Privacy and Security', NULL, '2026-12-10 13:41:55', 4, 6, 3.0, 'DSCE 352', 'required'),
(213, 'DSCE 364', 'Data Science Seminars', NULL, '2026-12-10 13:41:55', 4, 6, 2.0, 'DSCE 352', 'required'),
(214, 'CSCE 362', 'Web Development', NULL, '2026-12-10 13:41:55', 4, 6, 4.0, 'CSCE 351', 'required'),
(215, 'EDUC 125', 'Entrepreneurship', NULL, '2026-12-10 13:41:55', 4, 6, 2.0, NULL, 'required'),
(216, 'DSCE 400', 'Summer Training', NULL, '2026-12-10 13:41:55', 4, 0, 2.0, 'DSCE 361 & DSCE 364 & 85 Credits', 'required'),
(217, 'DSCE 401', 'Coop Training', NULL, '2026-12-10 13:41:55', 4, 7, 8.0, 'DSCE 361 & DSCE 364 & 85 Credits', 'required'),
(218, 'DSCE 470', 'Graduation Project I (Online)', NULL, '2026-12-10 13:41:55', 4, 7, 2.0, 'DSCE 361 & CSCE 362', 'required'),
(219, 'DSCE 480', 'Graduation Project II', NULL, '2026-12-10 13:41:55', 4, 8, 4.0, 'DSCE 470', 'required'),
(220, 'DSCE 490', 'Selected Topics I', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'DSCE 361', 'department_elective'),
(221, 'DSCE 491', 'Selected Topics II', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'DSCE 361', 'department_elective'),
(222, 'DSCE 492', 'Deep Learning', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'DSCE 351', 'department_elective'),
(223, 'DSCE 493', 'Natural Language Processing', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'DSCE 361', 'department_elective'),
(224, 'DSCE 494', 'Big Data Technologies Business Intelligence', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'DSCE 361 & CSCE 231', 'department_elective'),
(225, 'DSCE 495', 'Information Retrieval', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'CSCE 231 & DSCE 231', 'department_elective'),
(226, 'DSCE 496', 'Decision Support Systems', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'DSCE 241', 'department_elective'),
(227, 'DSCE 497', 'Computer Vision', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'DSCE 241', 'department_elective'),
(228, 'DSCE 498', 'Biostatistics', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'DSCE 241', 'department_elective'),
(229, 'DSCE 499', 'Business Intelligence', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, 'DSCE 241', 'department_elective'),
(230, 'ECN 103', 'Principles of Microeconomics', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, NULL, 'free_elective'),
(231, 'ECON 403', 'Engineering Economics', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, NULL, 'free_elective'),
(232, 'MGT 103', 'Principles of Management', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, NULL, 'free_elective'),
(233, 'MGT 212', 'Legal Environment', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, NULL, 'free_elective'),
(234, 'MKTB 103', 'Principles of Marketing', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, NULL, 'free_elective'),
(235, 'SCOL 101', 'Principles of Sociology', NULL, '2026-12-10 13:41:55', 4, 8, 3.0, NULL, 'free_elective'),
(236, 'CSCE 101', 'Computer Programming I', NULL, '2026-12-10 13:42:48', 5, 1, 4.0, NULL, 'required'),
(237, 'ENGL 109', 'English for Computer', NULL, '2026-12-10 13:42:48', 5, 1, 2.0, NULL, 'required'),
(238, 'MATH 101', 'Calculus I', NULL, '2026-12-10 13:42:48', 5, 1, 4.0, NULL, 'required'),
(239, 'PHYS 101', 'General Physics I', NULL, '2026-12-10 13:42:48', 5, 1, 4.0, 'Corequisite: MATH 101', 'required'),
(240, 'ETEC 115', 'Computer and Information', NULL, '2026-12-10 13:42:48', 5, 1, 2.0, NULL, 'required'),
(241, 'ENGL 100', 'English Language', NULL, '2026-12-10 13:42:48', 5, 1, 2.0, NULL, 'required'),
(242, 'CSCE 102', 'Computer Programming II', NULL, '2026-12-10 13:42:48', 5, 2, 4.0, 'CSCE 101', 'required'),
(243, 'CSCE 121', 'Discrete Structures', NULL, '2026-12-10 13:42:48', 5, 2, 3.0, 'MATH 101', 'required'),
(244, 'CENG 121', 'Digital Logic', NULL, '2026-12-10 13:42:48', 5, 2, 4.0, 'PHYS 101', 'required'),
(245, 'MATH 102', 'Calculus II', NULL, '2026-12-10 13:42:48', 5, 2, 4.0, 'MATH 101', 'required'),
(246, 'CRCL 115', 'University Life Skills', NULL, '2026-12-10 13:42:48', 5, 2, 3.0, NULL, 'required'),
(247, 'CSCE 231', 'Data Structures', NULL, '2026-12-10 13:42:48', 5, 3, 4.0, 'CSCE 102', 'required'),
(248, 'CSCE 232', 'Software Engineering', NULL, '2026-12-10 13:42:48', 5, 3, 3.0, 'CSCE 101', 'required'),
(249, 'CSCE 233', 'Probability & Statistics', NULL, '2026-12-10 13:42:48', 5, 3, 3.0, 'CSCE 121', 'required'),
(250, 'CSCE 234', 'Computers, Ethics & Society', NULL, '2026-12-10 13:42:48', 5, 3, 3.0, NULL, 'required'),
(251, 'IC 111', 'Islamic Culture', NULL, '2026-12-10 13:42:48', 5, 3, 2.0, NULL, 'required'),
(252, 'CSCE 241', 'Design and Analysis of Algorithms', NULL, '2026-12-10 13:42:48', 5, 4, 3.0, 'CSCE 121 & CSCE 231', 'required'),
(253, 'CSCE 242', 'Human-computer Interaction', NULL, '2026-12-10 13:42:48', 5, 4, 3.0, 'CSCE 232', 'required'),
(254, 'CSCE 243', 'Computer Science Seminar', NULL, '2026-12-10 13:42:48', 5, 4, 1.0, 'ENGL 109 & CSCE 231', 'required'),
(255, 'MATH 260', 'Intro. to Diff. Eq & Lin. Algebra', NULL, '2026-12-10 13:42:48', 5, 4, 3.0, 'MATH 102', 'required'),
(256, 'CENG 241', 'Computer Organization', NULL, '2026-12-10 13:42:48', 5, 4, 4.0, 'CENG 121', 'required'),
(257, 'ARB 100', 'Arabic Language Skills', NULL, '2026-12-10 13:42:48', 5, 4, 2.0, NULL, 'required'),
(258, 'CSCE 351', 'Databases Systems', NULL, '2026-12-10 13:42:48', 5, 5, 4.0, 'CSCE 241', 'required'),
(259, 'CSCE 352', 'Operating Systems', NULL, '2026-12-10 13:42:48', 5, 5, 4.0, 'CENG 241', 'required'),
(260, 'CSCE 353', 'Computer Networks', NULL, '2026-12-10 13:42:48', 5, 5, 4.0, 'CENG 241', 'required'),
(261, 'CSCE 354', 'Compiler Design', NULL, '2026-12-10 13:42:48', 5, 5, 3.0, 'CSCE 231', 'required'),
(262, 'EDUC 115', 'Work Values and Ethics', NULL, '2026-12-10 13:42:48', 5, 5, 2.0, NULL, 'required'),
(263, 'CSCE 361', 'Artificial Intelligence', NULL, '2026-12-10 13:42:48', 5, 6, 3.0, 'CSCE 233 & CSCE 241', 'required'),
(264, 'CSCE 362', 'Web Development', NULL, '2026-12-10 13:42:48', 5, 6, 4.0, 'CSCE 351', 'required'),
(265, 'CSCE 363', 'Fundamental of Security', NULL, '2026-12-10 13:42:48', 5, 6, 3.0, 'CSCE 353', 'required'),
(266, 'CSCE 364', 'Computer Graphics', NULL, '2026-12-10 13:42:48', 5, 6, 3.0, 'CSCE 241', 'required'),
(267, 'CSCE 365', 'Technical Project Management', NULL, '2026-12-10 13:42:48', 5, 6, 2.0, 'CSCE 232', 'required'),
(268, 'EDUC 125', 'Entrepreneurship', NULL, '2026-12-10 13:42:48', 5, 6, 2.0, NULL, 'required'),
(269, 'CSCE 400', 'Summer Training', NULL, '2026-12-10 13:42:48', 5, 0, 2.0, 'CSCE 352 & CSCE 362 & 85 Credits', 'required'),
(270, 'CSCE 401', 'COOP Training', NULL, '2026-12-10 13:42:48', 5, 7, 8.0, 'CSCE 352 & CSCE 362 & 85 Credits', 'required'),
(271, 'CSCE 470', 'Graduation Project I (Online)', NULL, '2026-12-10 13:42:48', 5, 7, 2.0, 'CSCE 362 & CSCE 365', 'required'),
(272, 'CSCE 480', 'Graduation Project II', NULL, '2026-12-10 13:42:48', 5, 8, 4.0, 'CSCE 470', 'required'),
(273, 'CSCE 481', 'Advanced Programming Language', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'CSCE 362', 'department_elective'),
(274, 'CSCE 482', 'Cloud Computing', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'CSCE 353', 'department_elective'),
(275, 'CSCE 483', 'Data Mining', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'CSCE 233 & CSCE 231', 'department_elective'),
(276, 'CSCE 484', 'Machine Learning', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'CSCE 233 & CSCE 361', 'department_elective'),
(277, 'CSCE 485', 'Theory of Computation', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'CSCE 121', 'department_elective'),
(278, 'CSCE 486', 'Principle of Image Processing', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'CSCE 231', 'department_elective'),
(279, 'CSCE 487', 'High Performance Computing', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'CSCE 241', 'department_elective'),
(280, 'CSCE 488', 'Modelling and Simulation', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'CSCE 233 & MATH 102', 'department_elective'),
(281, 'CSCE 489', 'Advanced Database Systems', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'CSCE 351', 'department_elective'),
(282, 'CSCE 490', 'Special Topic I', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'Department Approval', 'department_elective'),
(283, 'CSCE 491', 'Special Topic II', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'Department Approval', 'department_elective'),
(284, 'CSCE 492', 'Undergraduate Research', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, 'Department Approval', 'department_elective'),
(285, 'ECN 103', 'Principles of Microeconomics', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, NULL, 'free_elective'),
(286, 'ECON 403', 'Engineering Economics', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, NULL, 'free_elective'),
(287, 'MGT 103', 'Principles of Management', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, NULL, 'free_elective'),
(288, 'MGT 212', 'Legal Environment', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, NULL, 'free_elective'),
(289, 'MKTB 103', 'Principles of Marketing', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, NULL, 'free_elective'),
(290, 'SCOL 101', 'Principles of Sociology', NULL, '2026-12-10 13:42:48', 5, 8, 3.0, NULL, 'free_elective'),
(291, 'ENGL 100', 'English Language', NULL, '2026-12-10 13:43:45', 6, 1, 2.0, NULL, 'required'),
(292, 'ETEC 115', 'Computer and Information', NULL, '2026-12-10 13:43:45', 6, 1, 2.0, NULL, 'required'),
(293, 'MATH 101', 'Calculus I', NULL, '2026-12-10 13:43:45', 6, 1, 4.0, NULL, 'required'),
(294, 'PHYS 101', 'General Physics I', NULL, '2026-12-10 13:43:45', 6, 1, 4.0, 'Corequisite: MATH 101', 'required'),
(295, 'ENGL 1004', 'Pre-intermediate English', NULL, '2026-12-10 13:43:45', 6, 1, 4.0, 'ENGL 100', 'required'),
(296, 'ENG 0013', 'Engineering Principles', NULL, '2026-12-10 13:43:45', 6, 1, 2.0, NULL, 'required'),
(297, 'MATH 102', 'Calculus II', NULL, '2026-12-10 13:43:45', 6, 2, 4.0, 'MATH 101', 'required'),
(298, 'ENGL 1005', 'Intermediate English', NULL, '2026-12-10 13:43:45', 6, 2, 4.0, 'ENGL 1004', 'required'),
(299, 'ENG 0023', 'Engineering Drawings and Modelling', NULL, '2026-12-10 13:43:45', 6, 2, 2.0, 'ENG 0013', 'required'),
(300, 'CSCE 0213', 'Critical Thinking and Study Skills', NULL, '2026-12-10 13:43:45', 6, 2, 2.0, NULL, 'required'),
(301, 'CSCE 0313', 'Creativity and Innovation', NULL, '2026-12-10 13:43:45', 6, 2, 2.0, NULL, 'required'),
(302, 'CSCE 0323', 'Interactive and Communication Skills', NULL, '2026-12-10 13:43:45', 6, 2, 2.0, NULL, 'required'),
(303, 'CSCE 101', 'Computer Programming I', NULL, '2026-12-10 13:43:45', 6, 3, 4.0, NULL, 'required'),
(304, 'ENGL 109', 'English for Computer', NULL, '2026-12-10 13:43:45', 6, 3, 2.0, NULL, 'required'),
(305, 'CENG 121', 'Digital Logic', NULL, '2026-12-10 13:43:45', 6, 3, 4.0, 'PHYS 101', 'required'),
(306, 'CSCE 121', 'Discrete Structures', NULL, '2026-12-10 13:43:45', 6, 3, 3.0, 'MATH 101', 'required'),
(307, 'ARB 100', 'Arabic Language Skills', NULL, '2026-12-10 13:43:45', 6, 3, 2.0, NULL, 'required'),
(308, 'CSCE 102', 'Computer Programming II', NULL, '2026-12-10 13:43:45', 6, 4, 4.0, 'CSCE 101', 'required'),
(309, 'CENG 231', 'Electric Circuits', NULL, '2026-12-10 13:43:45', 6, 4, 3.0, 'PHYS 101', 'required'),
(310, 'MATH 201', 'Calculus III', NULL, '2026-12-10 13:43:45', 6, 4, 3.0, 'MATH 102', 'required'),
(311, 'CRCL 115', 'University Life Skills', NULL, '2026-12-10 13:43:45', 6, 4, 3.0, NULL, 'required'),
(312, 'IC 111', 'Islamic Culture', NULL, '2026-12-10 13:43:45', 6, 4, 2.0, NULL, 'required'),
(313, 'CENG 232', 'Computer Architecture', NULL, '2026-12-10 13:43:46', 6, 5, 3.0, 'CENG 121', 'required'),
(314, 'SENG 232', 'Data Structures & Algorithms', NULL, '2026-12-10 13:43:46', 6, 5, 4.0, 'CSCE 102', 'required'),
(315, 'CSCE 232', 'Software Engineering', NULL, '2026-12-10 13:43:46', 6, 5, 3.0, 'CSCE 101', 'required'),
(316, 'CSCE 233', 'Probability & Statistics', NULL, '2026-12-10 13:43:46', 6, 5, 3.0, 'CSCE 121', 'required'),
(317, 'EDUC 115', 'Work Values and Ethics', NULL, '2026-12-10 13:43:46', 6, 5, 2.0, NULL, 'required'),
(318, 'CENG 241', 'Computer Organization', NULL, '2026-12-10 13:43:46', 6, 6, 4.0, 'CENG 121', 'required'),
(319, 'CENG 242', 'Electronic Circuits', NULL, '2026-12-10 13:43:46', 6, 6, 4.0, 'CENG 231', 'required'),
(320, 'CENG 243', 'Data and Computer Communications', NULL, '2026-12-10 13:43:46', 6, 6, 3.0, 'CENG 232', 'required'),
(321, 'CENG 244', 'Computer Engineering Seminar', NULL, '2026-12-10 13:43:46', 6, 6, 1.0, 'CENG 232', 'required'),
(322, 'MATH 260', 'Intro. to Diff. Eq. & Lin. Algebra', NULL, '2026-12-10 13:43:46', 6, 6, 3.0, 'MATH 102', 'required'),
(323, 'CENG 351', 'Systems & Signal Analysis', NULL, '2026-12-10 13:43:46', 6, 7, 3.0, 'CENG 242', 'required'),
(324, 'CENG 352', 'Microprocessors', NULL, '2026-12-10 13:43:46', 6, 7, 3.0, 'CENG 241', 'required'),
(325, 'CENG 353', 'Distributed Computing', NULL, '2026-12-10 13:43:46', 6, 7, 2.0, 'CENG 241', 'required'),
(326, 'CENG 354', 'Computer Networks', NULL, '2026-12-10 13:43:46', 6, 7, 4.0, 'CENG 243', 'required'),
(327, 'CSCE 352', 'Operating Systems', NULL, '2026-12-10 13:43:46', 6, 7, 4.0, 'CENG 241', 'required'),
(328, 'CENG 361', 'Microcomputer System Design', NULL, '2026-12-10 13:43:46', 6, 8, 3.0, 'CENG 352', 'required'),
(329, 'CENG 362', 'Embedded Systems', NULL, '2026-12-10 13:43:46', 6, 8, 3.0, 'CENG 352', 'required'),
(330, 'CENG 363', 'Computer and Network Security', NULL, '2026-12-10 13:43:46', 6, 8, 3.0, 'CENG 354', 'required'),
(331, 'CENG 364', 'VLSI Design', NULL, '2026-12-10 13:43:46', 6, 8, 3.0, 'CENG 242', 'required'),
(332, 'SENG 351', 'Database Management Systems', NULL, '2026-12-10 13:43:46', 6, 8, 4.0, 'SENG 232', 'required'),
(333, 'EDUC 125', 'Entrepreneurship', NULL, '2026-12-10 13:43:46', 6, 8, 2.0, NULL, 'required'),
(334, 'CNEG 400', 'Summer Training', NULL, '2026-12-10 13:43:46', 6, 0, 2.0, 'CENG 354 & CENG 361 & 85 Credits', 'required'),
(335, 'CENG 401', 'COOP Training', NULL, '2026-12-10 13:43:46', 6, 9, 8.0, 'CENG 354 & CENG 361 & 85 Credits', 'required'),
(336, 'CENG 470', 'Graduation Project I (Online)', NULL, '2026-12-10 13:43:46', 6, 9, 2.0, 'CENG 361 & CENG 364', 'required'),
(337, 'CENG 480', 'Graduation Project II', NULL, '2026-12-10 13:43:46', 6, 10, 4.0, 'CENG 470', 'required'),
(338, 'CENG 492', 'Advanced Computer Architecture', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, 'CENG 361', 'department_elective'),
(339, 'CENG 493', 'ASIC and FPGA Design', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, 'CENG 361', 'department_elective'),
(340, 'CENG 494', 'Wireless Sensor Networks', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, 'CENG 354', 'department_elective'),
(341, 'CENG 495', 'Robotics', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, 'CENG 362', 'department_elective'),
(342, 'CENG 496', 'Parallel Computing', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, 'CENG 353 & CENG 354', 'department_elective'),
(343, 'CENG 497', 'Multicore Programming', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, 'SENG 351 & CSCE 352', 'department_elective'),
(344, 'CENG 498', 'Digital Microelectronics', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, 'CENG 361 & CENG 364', 'department_elective'),
(345, 'CENG 499', 'Telecommunications Network Design', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, 'CENG 354', 'department_elective'),
(346, 'ECN 103', 'Principles of Microeconomics', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, NULL, 'free_elective'),
(347, 'ECON 403', 'Engineering Economics', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, NULL, 'free_elective'),
(348, 'MGT 103', 'Principles of Management', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, NULL, 'free_elective'),
(349, 'MGT 212', 'Legal Environment', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, NULL, 'free_elective'),
(350, 'MKTB 103', 'Principles of Marketing', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, NULL, 'free_elective'),
(351, 'SCOL 101', 'Principles of Sociology', NULL, '2026-12-10 13:43:46', 6, 10, 3.0, NULL, 'free_elective'),
(352, 'ENGL 100', 'English Language', NULL, '2026-12-10 13:44:35', 7, 1, 2.0, NULL, 'required'),
(353, 'ETEC 115', 'Computer and Information', NULL, '2026-12-10 13:44:35', 7, 1, 2.0, NULL, 'required'),
(354, 'MATH 101', 'Calculus I', NULL, '2026-12-10 13:44:35', 7, 1, 4.0, NULL, 'required'),
(355, 'PHYS 101', 'General Physics I', NULL, '2026-12-10 13:44:35', 7, 1, 4.0, 'Corequisite: MATH 101', 'required'),
(356, 'ENGL 1004', 'Pre-intermediate English', NULL, '2026-12-10 13:44:35', 7, 1, 4.0, 'ENGL 100', 'required'),
(357, 'ENG 0013', 'Engineering Principles', NULL, '2026-12-10 13:44:35', 7, 1, 2.0, NULL, 'required'),
(358, 'MATH 102', 'Calculus II', NULL, '2026-12-10 13:44:35', 7, 2, 4.0, 'MATH 101', 'required'),
(359, 'ENGL 1005', 'Intermediate English', NULL, '2026-12-10 13:44:35', 7, 2, 4.0, 'ENGL 1004', 'required'),
(360, 'ENG 0023', 'Engineering Drawings and Modelling', NULL, '2026-12-10 13:44:35', 7, 2, 2.0, 'ENG 0013', 'required'),
(361, 'CSCE 0213', 'Critical Thinking and Study Skills', NULL, '2026-12-10 13:44:35', 7, 2, 2.0, NULL, 'required'),
(362, 'CSCE 0313', 'Creativity and Innovation', NULL, '2026-12-10 13:44:35', 7, 2, 2.0, NULL, 'required'),
(363, 'CSCE 0323', 'Interactive and Communication Skills', NULL, '2026-12-10 13:44:35', 7, 2, 2.0, NULL, 'required'),
(364, 'CSCE 101', 'Computer Programming I', NULL, '2026-12-10 13:44:35', 7, 3, 4.0, NULL, 'required'),
(365, 'ENGL 109', 'English for Computer', NULL, '2026-12-10 13:44:35', 7, 3, 2.0, NULL, 'required'),
(366, 'CENG 121', 'Digital Logic', NULL, '2026-12-10 13:44:35', 7, 3, 4.0, 'PHYS 101', 'required'),
(367, 'CSCE 121', 'Discrete Structures', NULL, '2026-12-10 13:44:35', 7, 3, 3.0, 'MATH 101', 'required'),
(368, 'ARB 100', 'Arabic Language Skills', NULL, '2026-12-10 13:44:35', 7, 3, 2.0, NULL, 'required'),
(369, 'CSCE 102', 'Computer Programming II', NULL, '2026-12-10 13:44:35', 7, 4, 4.0, 'CSCE 101', 'required'),
(370, 'NENG 234', 'Computer Networks Principles', NULL, '2026-12-10 13:44:35', 7, 4, 3.0, 'CSCE 101', 'required'),
(371, 'MATH 201', 'Calculus III', NULL, '2026-12-10 13:44:35', 7, 4, 3.0, 'MATH 102', 'required'),
(372, 'CRCL 115', 'University Life Skills', NULL, '2026-12-10 13:44:35', 7, 4, 3.0, NULL, 'required'),
(373, 'IC 111', 'Islamic Culture', NULL, '2026-12-10 13:44:35', 7, 4, 2.0, NULL, 'required'),
(374, 'NENG 231', 'Digital and Analog Communications', NULL, '2026-12-10 13:44:35', 7, 5, 3.0, 'CENG 121', 'required'),
(375, 'NENG 232', 'Microprocessor System Design', NULL, '2026-12-10 13:44:35', 7, 5, 4.0, 'CENG 121', 'required'),
(376, 'NENG 233', 'Electronic Circuit Analysis', NULL, '2026-12-10 13:44:35', 7, 5, 4.0, 'PHYS 101', 'required'),
(377, 'CSCE 233', 'Probability & Statistics', NULL, '2026-12-10 13:44:35', 7, 5, 3.0, 'CSCE 121', 'required'),
(378, 'EDUC 115', 'Work Values and Ethics', NULL, '2026-12-10 13:44:35', 7, 5, 2.0, NULL, 'required'),
(379, 'CENG 241', 'Computer Organization', NULL, '2026-12-10 13:44:35', 7, 6, 4.0, 'CENG 121', 'required'),
(380, 'CENG 362', 'Embedded Systems', NULL, '2026-12-10 13:44:35', 7, 6, 3.0, 'NENG 232', 'required'),
(381, 'NENG 243', 'Data Communication Networking', NULL, '2026-12-10 13:44:35', 7, 6, 3.0, 'NENG 234 & NENG 231', 'required'),
(382, 'NENG 244', 'Network Simulation', NULL, '2026-12-10 13:44:35', 7, 6, 3.0, 'NENG 234', 'required'),
(383, 'MATH 260', 'Intro. to Diff. Eq. & Lin. Algebra', NULL, '2026-12-10 13:44:35', 7, 6, 3.0, 'MATH 102', 'required'),
(384, 'NENG 351', 'Fundamentals of Routing & Switching', NULL, '2026-12-10 13:44:35', 7, 7, 3.0, 'NENG 231 & CSCE 102', 'required'),
(385, 'NENG 352', 'Telecommunication Networks', NULL, '2026-12-10 13:44:35', 7, 7, 4.0, 'NENG 243', 'required'),
(386, 'CENG 353', 'Distributed Computing', NULL, '2026-12-10 13:44:35', 7, 7, 2.0, 'CENG 241', 'required'),
(387, 'NENG 354', 'Mobile and Wireless Networks', NULL, '2026-12-10 13:44:35', 7, 7, 3.0, 'NENG 243', 'required'),
(388, 'CSCE 352', 'Operating Systems', NULL, '2026-12-10 13:44:35', 7, 7, 4.0, 'CENG 241', 'required'),
(389, 'NENG 361', 'Networks and Communication Security', NULL, '2026-12-10 13:44:35', 7, 8, 3.0, 'NENG 244 & CSCE 102', 'required'),
(390, 'NENG 362', 'Satellite Communication', NULL, '2026-12-10 13:44:35', 7, 8, 3.0, 'NENG 352', 'required'),
(391, 'NENG 363', 'Network Programming', NULL, '2026-12-10 13:44:35', 7, 8, 4.0, 'NENG 354 & CSCE 102', 'required'),
(392, 'NENG 364', 'Networking Operating Systems', NULL, '2026-12-10 13:44:35', 7, 8, 4.0, 'CSCE 352', 'required'),
(393, 'NENG 365', 'Networks and Comm. Regulation', NULL, '2026-12-10 13:44:35', 7, 8, 2.0, 'NENG 244', 'required'),
(394, 'EDUC 125', 'Entrepreneurship', NULL, '2026-12-10 13:44:35', 7, 8, 2.0, NULL, 'required'),
(395, 'NENG 400', 'Summer Training', NULL, '2026-12-10 13:44:35', 7, 0, 2.0, 'NENG 365 & NENG 361 & NENG 363 & 85 Credits', 'required'),
(396, 'NENG 401', 'COOP Training', NULL, '2026-12-10 13:44:35', 7, 9, 8.0, 'NENG 365 & NENG 361 & NENG 363 & 85 Credits', 'required'),
(397, 'NENG 470', 'Graduation Project I (Online)', NULL, '2026-12-10 13:44:35', 7, 9, 2.0, 'NENG 365 & NENG 361 & NENG 363', 'required'),
(398, 'NENG 480', 'Graduation Project II', NULL, '2026-12-10 13:44:35', 7, 10, 4.0, 'NENG 470', 'required'),
(399, 'NENG 492', 'Optical Fiber Communication', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, 'NENG 352', 'department_elective'),
(400, 'NENG 493', 'Advanced Routing and Switching', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, 'NENG 351', 'department_elective'),
(401, 'NENG 494', 'Mathematical Foundations of Computer Networking', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, 'NENG 361 & NENG 364', 'department_elective'),
(402, 'NENG 495', 'Robotics, Communication Networks & Innovation', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, 'CSCE 352 & CENG 362', 'department_elective'),
(403, 'NENG 496', 'High Speed Networks', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, 'NENG 234 & NENG 352', 'department_elective'),
(404, 'NENG 497', 'Ad Hoc and Internet of Things Networks', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, 'NENG 354 & NENG 361', 'department_elective'),
(405, 'NENG 498', 'Drones Technology', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, 'CSCE 352 & CENG 362', 'department_elective'),
(406, 'NENG 499', 'Antennas & Wave Propagation', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, 'MATH 201 & NENG 362', 'department_elective'),
(407, 'ECN 103', 'Principles of Microeconomics', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, NULL, 'free_elective'),
(408, 'ECON 403', 'Engineering Economics', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, NULL, 'free_elective'),
(409, 'MGT 103', 'Principles of Management', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, NULL, 'free_elective'),
(410, 'MGT 212', 'Legal Environment', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, NULL, 'free_elective'),
(411, 'MKTB 103', 'Principles of Marketing', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, NULL, 'free_elective'),
(412, 'SCOL 101', 'Principles of Sociology', NULL, '2026-12-10 13:44:35', 7, 10, 3.0, NULL, 'free_elective');

-- --------------------------------------------------------

--
-- بنية الجدول `departments`
--

CREATE TABLE `departments` (
  `id` int(11) NOT NULL,
  `department_code` varchar(20) NOT NULL,
  `department_name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `departments`
--

INSERT INTO `departments` (`id`, `department_code`, `department_name`) VALUES
(1, 'SENG', 'Software Engineering'),
(2, 'ISEC', 'Information Security'),
(3, 'AINT', 'Artificial Intelligence'),
(4, 'DSCE', 'Data Science'),
(5, 'CSCE', 'Computer Science'),
(6, 'CENG', 'Computer Engineering'),
(7, 'NENG', 'Network and Communication Engineering');

-- --------------------------------------------------------

--
-- بنية الجدول `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `rating` tinyint(4) DEFAULT NULL,
  `grade_received` enum('A+','A','B+','B','C+','C','D','F') NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_edited` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `feedback`
--

INSERT INTO `feedback` (`id`, `user_id`, `course_id`, `rating`, `grade_received`, `comment`, `created_at`, `updated_at`, `is_edited`) VALUES
(2, 3, 127, NULL, 'A', 'test', '2026-12-10 15:36:40', '2026-12-10 15:36:40', 0),
(3, 5, 127, 1, 'C', 'mmmmmmmmm', '2026-12-10 16:02:03', '2026-12-10 16:02:03', 0);

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `gender` enum('male','female') DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `department_id` int(11) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','admin') DEFAULT 'student',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `name`, `gender`, `email`, `department_id`, `password`, `role`, `created_at`) VALUES
(1, 'Ahmed Ali', NULL, 'ahmed@test.com', NULL, '$2y$12$qEcmE2lxT7GejZua08gNDu.Vio8mcYS2tySVDqGDQyUy5/bnd918K', 'student', '2026-12-10 12:40:09'),
(2, 'محمد خالد', NULL, 'M00@gmail.com', 1, '$2y$12$6v9/fA2aRsPA/eBvJqANbOglMjYdvTXe8H/5bZOCwf36vBdnKqBHm', 'student', '2026-12-10 13:56:21'),
(3, 'sara', 'female', 'M11@gmail.com', 3, '$2y$12$irkgeTOodY6yDPqSe7HtOOaLEnc8a0ESKa80S448qXUR.o0P0pNBG', 'student', '2026-12-10 15:12:50'),
(4, 'محمد خالد', 'male', 'owner@khatwah.com', 7, '$2y$12$ZOBkCplJ3UfLbcNxXR.PHuNCu4MF6Eve95WYyRbrESpjKaXHjM2km', 'student', '2026-12-10 15:17:13'),
(5, 'ppp', 'male', 'oo@gmail.com', 3, '$2y$12$uFQ5yKhVngDZrKaSeGoKY.FpoPL7G6l6Y1/yUDAS9AjQ1jNPs/2lq', 'student', '2026-12-10 15:37:39'),
(6, 'ooo', 'female', 'ooo@gmail.com', 3, '$2y$12$9gSX9vOinJSkua7z8.CcqO6e2NrxdcWvVQFcUpuoMdLogA4xYKdIy', 'student', '2026-12-10 15:38:27'),
(7, 'د. ابراهيم', 'female', '123@gmail.com', 1, '$2y$12$/TdHxWjYXQ5ZTWhrI7puke5F0o81jMimGn5PUQl9i6b71yKTi7XSC', 'student', '2026-12-10 16:49:03');

--
-- Indexes for dumped tables
--

--
-- فهارس للجدول `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_course_department` (`course_code`,`department_id`),
  ADD KEY `fk_courses_departments` (`department_id`);

--
-- فهارس للجدول `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `department_code` (`department_code`);

--
-- فهارس للجدول `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`course_id`),
  ADD UNIQUE KEY `unique_user_course` (`user_id`,`course_id`),
  ADD KEY `course_id` (`course_id`);

--
-- فهارس للجدول `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_department` (`department_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=413;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- القيود المفروضة على الجداول الملقاة
--

--
-- قيود الجداول `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `fk_courses_departments` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`);

--
-- قيود الجداول `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `feedback_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
