-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2025 at 08:41 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nsu_access_lms_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `assignment`
--

CREATE TABLE `assignment` (
  `AssignmentID` int(11) NOT NULL,
  `AssignmentTitle` varchar(100) NOT NULL,
  `AssignmentDescription` varchar(500) NOT NULL,
  `TotalMarks` int(11) NOT NULL,
  `DueDate` int(11) NOT NULL,
  `SemesterCode` int(11) NOT NULL,
  `CourseCode` varchar(50) NOT NULL,
  `SectionNumber` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `class_session`
--

CREATE TABLE `class_session` (
  `SemesterCode` int(11) NOT NULL,
  `CourseCode` varchar(30) NOT NULL,
  `SectionNumber` int(11) NOT NULL,
  `SessionNumber` int(11) NOT NULL,
  `Date` int(11) NOT NULL,
  `Time` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `CourseTitle` varchar(50) NOT NULL,
  `CreditCount` int(11) NOT NULL,
  `DeptCode` int(11) NOT NULL,
  `CourseCode` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_material`
--

CREATE TABLE `course_material` (
  `MaterialID` int(11) NOT NULL,
  `MaterialTitle` varchar(100) NOT NULL,
  `Material` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_section`
--

CREATE TABLE `course_section` (
  `SectionNumber` int(11) NOT NULL,
  `SemesterCode` int(11) NOT NULL,
  `CourseCode` varchar(30) NOT NULL,
  `StudentNumber` int(11) NOT NULL,
  `SectionTiming` int(11) NOT NULL,
  `NSUID` int(11) NOT NULL,
  `NIDNumber` int(11) NOT NULL,
  `LabCourse` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_section_has_course_material`
--

CREATE TABLE `course_section_has_course_material` (
  `SemesterCode` int(11) NOT NULL,
  `CourseCode` varchar(50) NOT NULL,
  `SectionNumber` int(11) NOT NULL,
  `MaterialID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `DeptCode` int(11) NOT NULL,
  `DeptName` int(11) NOT NULL,
  `DeptWebsite` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty_instructor`
--

CREATE TABLE `faculty_instructor` (
  `Initial` varchar(10) NOT NULL,
  `FacultyName` varchar(50) NOT NULL,
  `FacultyDescription` varchar(200) NOT NULL,
  `OfficeRoom` int(11) NOT NULL,
  `DeptCode` int(30) NOT NULL,
  `UserID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instructor_announcement`
--

CREATE TABLE `instructor_announcement` (
  `AnnouncementID` int(11) NOT NULL,
  `AnnouncementTitle` varchar(100) NOT NULL,
  `AnnouncementDescription` varchar(500) NOT NULL,
  `SemesterCode` int(11) NOT NULL,
  `CourseCode` varchar(30) NOT NULL,
  `SectionNumber` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lab_assistant`
--

CREATE TABLE `lab_assistant` (
  `NIDNumber` int(11) NOT NULL,
  `LabAssistantName` varchar(50) NOT NULL,
  `UserID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lab_assistant_contact`
--

CREATE TABLE `lab_assistant_contact` (
  `NIDNumber` int(11) NOT NULL,
  `Contact` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `semester`
--

CREATE TABLE `semester` (
  `SemesterCode` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `NSUID` int(11) NOT NULL,
  `StudentName` varchar(50) NOT NULL,
  `Program` varchar(10) NOT NULL,
  `UserID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`NSUID`, `StudentName`, `Program`, `UserID`) VALUES
(2322765, 'Nafisa Tasneem', 'CSE', 1234);

-- --------------------------------------------------------

--
-- Table structure for table `student_attends_class_session`
--

CREATE TABLE `student_attends_class_session` (
  `NSUID` int(11) NOT NULL,
  `SemesterCode` int(11) NOT NULL,
  `CourseCode` varchar(30) NOT NULL,
  `SectionNumber` int(11) NOT NULL,
  `SessionNumber` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_enroll_course_section`
--

CREATE TABLE `student_enroll_course_section` (
  `NSUID` int(11) NOT NULL,
  `SemesterCode` int(11) NOT NULL,
  `CourseCode` varchar(30) NOT NULL,
  `SectionNumber` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `submission`
--

CREATE TABLE `submission` (
  `SubmissionID` int(11) NOT NULL,
  `SubmissionDate` int(11) NOT NULL,
  `SubmissionTime` int(11) NOT NULL,
  `SubmissionFile` varchar(50) NOT NULL,
  `Grade` varchar(10) NOT NULL,
  `Feedback` varchar(100) NOT NULL,
  `AssignmentID` int(11) NOT NULL,
  `NSUID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_account`
--

CREATE TABLE `user_account` (
  `UserID` int(11) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `Role` varchar(50) NOT NULL,
  `Status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_account`
--

INSERT INTO `user_account` (`UserID`, `Password`, `FirstName`, `LastName`, `Role`, `Status`) VALUES
(1234, '$2y$10$NkiHRUGTqmxMcxK6r7Th9uspwxLFEAKZ8LBH0KstUI8', 'Nafisa', 'Tasneem', 'student', '1');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assignment`
--
ALTER TABLE `assignment`
  ADD PRIMARY KEY (`AssignmentID`),
  ADD KEY `SemesterCode` (`SemesterCode`),
  ADD KEY `CourseCode` (`CourseCode`),
  ADD KEY `SectionNumber` (`SectionNumber`);

--
-- Indexes for table `class_session`
--
ALTER TABLE `class_session`
  ADD PRIMARY KEY (`SessionNumber`),
  ADD KEY `CourseCode` (`CourseCode`),
  ADD KEY `SectionNumber` (`SectionNumber`),
  ADD KEY `SemesterCode` (`SemesterCode`);

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`CourseCode`),
  ADD KEY `DeptCode` (`DeptCode`);

--
-- Indexes for table `course_material`
--
ALTER TABLE `course_material`
  ADD PRIMARY KEY (`MaterialID`);

--
-- Indexes for table `course_section`
--
ALTER TABLE `course_section`
  ADD PRIMARY KEY (`SectionNumber`),
  ADD KEY `SemesterCode` (`SemesterCode`),
  ADD KEY `CourseCode` (`CourseCode`),
  ADD KEY `NSUID` (`NSUID`),
  ADD KEY `NIDNumber` (`NIDNumber`);

--
-- Indexes for table `course_section_has_course_material`
--
ALTER TABLE `course_section_has_course_material`
  ADD KEY `CourseCode` (`CourseCode`),
  ADD KEY `MaterialID` (`MaterialID`),
  ADD KEY `SectionNumber` (`SectionNumber`),
  ADD KEY `SemesterCode` (`SemesterCode`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`DeptCode`);

--
-- Indexes for table `faculty_instructor`
--
ALTER TABLE `faculty_instructor`
  ADD PRIMARY KEY (`Initial`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `DeptCode` (`DeptCode`);

--
-- Indexes for table `instructor_announcement`
--
ALTER TABLE `instructor_announcement`
  ADD PRIMARY KEY (`AnnouncementID`),
  ADD KEY `SemesterCode` (`SemesterCode`),
  ADD KEY `SectionNumber` (`SectionNumber`),
  ADD KEY `CourseCode` (`CourseCode`);

--
-- Indexes for table `lab_assistant`
--
ALTER TABLE `lab_assistant`
  ADD PRIMARY KEY (`NIDNumber`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `lab_assistant_contact`
--
ALTER TABLE `lab_assistant_contact`
  ADD KEY `NIDNumber` (`NIDNumber`);

--
-- Indexes for table `semester`
--
ALTER TABLE `semester`
  ADD PRIMARY KEY (`SemesterCode`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`NSUID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `student_attends_class_session`
--
ALTER TABLE `student_attends_class_session`
  ADD KEY `NSUID` (`NSUID`),
  ADD KEY `SemesterCode` (`SemesterCode`),
  ADD KEY `SectionNumber` (`SectionNumber`),
  ADD KEY `SessionNumber` (`SessionNumber`),
  ADD KEY `CourseCode` (`CourseCode`);

--
-- Indexes for table `student_enroll_course_section`
--
ALTER TABLE `student_enroll_course_section`
  ADD KEY `NSUID` (`NSUID`),
  ADD KEY `CourseCode` (`CourseCode`),
  ADD KEY `SectionNumber` (`SectionNumber`),
  ADD KEY `SemesterCode` (`SemesterCode`);

--
-- Indexes for table `submission`
--
ALTER TABLE `submission`
  ADD PRIMARY KEY (`SubmissionID`),
  ADD KEY `AssignmentID` (`AssignmentID`),
  ADD KEY `NSUID` (`NSUID`);

--
-- Indexes for table `user_account`
--
ALTER TABLE `user_account`
  ADD PRIMARY KEY (`UserID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignment`
--
ALTER TABLE `assignment`
  ADD CONSTRAINT `assignment_ibfk_1` FOREIGN KEY (`SemesterCode`) REFERENCES `semester` (`SemesterCode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `assignment_ibfk_2` FOREIGN KEY (`CourseCode`) REFERENCES `course` (`CourseCode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `assignment_ibfk_3` FOREIGN KEY (`SectionNumber`) REFERENCES `course_section` (`SectionNumber`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `class_session`
--
ALTER TABLE `class_session`
  ADD CONSTRAINT `class_session_ibfk_1` FOREIGN KEY (`CourseCode`) REFERENCES `course` (`CourseCode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `class_session_ibfk_2` FOREIGN KEY (`SectionNumber`) REFERENCES `course_section` (`SectionNumber`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `class_session_ibfk_3` FOREIGN KEY (`SemesterCode`) REFERENCES `semester` (`SemesterCode`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `course`
--
ALTER TABLE `course`
  ADD CONSTRAINT `course_ibfk_1` FOREIGN KEY (`DeptCode`) REFERENCES `department` (`DeptCode`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `course_section`
--
ALTER TABLE `course_section`
  ADD CONSTRAINT `course_section_ibfk_1` FOREIGN KEY (`SemesterCode`) REFERENCES `semester` (`SemesterCode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `course_section_ibfk_2` FOREIGN KEY (`CourseCode`) REFERENCES `course` (`CourseCode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `course_section_ibfk_3` FOREIGN KEY (`NSUID`) REFERENCES `student` (`NSUID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `course_section_ibfk_4` FOREIGN KEY (`SectionNumber`) REFERENCES `class_session` (`SessionNumber`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `course_section_ibfk_5` FOREIGN KEY (`NIDNumber`) REFERENCES `lab_assistant` (`NIDNumber`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `course_section_has_course_material`
--
ALTER TABLE `course_section_has_course_material`
  ADD CONSTRAINT `course_section_has_course_material_ibfk_1` FOREIGN KEY (`CourseCode`) REFERENCES `course` (`CourseCode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `course_section_has_course_material_ibfk_2` FOREIGN KEY (`MaterialID`) REFERENCES `course_material` (`MaterialID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `course_section_has_course_material_ibfk_3` FOREIGN KEY (`SectionNumber`) REFERENCES `course_section` (`SectionNumber`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `course_section_has_course_material_ibfk_4` FOREIGN KEY (`SemesterCode`) REFERENCES `semester` (`SemesterCode`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `faculty_instructor`
--
ALTER TABLE `faculty_instructor`
  ADD CONSTRAINT `faculty_instructor_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user_account` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `faculty_instructor_ibfk_2` FOREIGN KEY (`DeptCode`) REFERENCES `department` (`DeptCode`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `instructor_announcement`
--
ALTER TABLE `instructor_announcement`
  ADD CONSTRAINT `instructor_announcement_ibfk_1` FOREIGN KEY (`SemesterCode`) REFERENCES `semester` (`SemesterCode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `instructor_announcement_ibfk_2` FOREIGN KEY (`SectionNumber`) REFERENCES `class_session` (`SessionNumber`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `instructor_announcement_ibfk_3` FOREIGN KEY (`CourseCode`) REFERENCES `course` (`CourseCode`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lab_assistant`
--
ALTER TABLE `lab_assistant`
  ADD CONSTRAINT `lab_assistant_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user_account` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lab_assistant_contact`
--
ALTER TABLE `lab_assistant_contact`
  ADD CONSTRAINT `lab_assistant_contact_ibfk_1` FOREIGN KEY (`NIDNumber`) REFERENCES `lab_assistant` (`NIDNumber`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `student`
--
ALTER TABLE `student`
  ADD CONSTRAINT `student_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user_account` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `student_attends_class_session`
--
ALTER TABLE `student_attends_class_session`
  ADD CONSTRAINT `student_attends_class_session_ibfk_1` FOREIGN KEY (`NSUID`) REFERENCES `student` (`NSUID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `student_attends_class_session_ibfk_2` FOREIGN KEY (`SemesterCode`) REFERENCES `semester` (`SemesterCode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `student_attends_class_session_ibfk_3` FOREIGN KEY (`SectionNumber`) REFERENCES `course_section` (`SectionNumber`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `student_attends_class_session_ibfk_4` FOREIGN KEY (`SessionNumber`) REFERENCES `class_session` (`SessionNumber`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `student_attends_class_session_ibfk_5` FOREIGN KEY (`CourseCode`) REFERENCES `course` (`CourseCode`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `student_enroll_course_section`
--
ALTER TABLE `student_enroll_course_section`
  ADD CONSTRAINT `student_enroll_course_section_ibfk_1` FOREIGN KEY (`NSUID`) REFERENCES `student` (`NSUID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `student_enroll_course_section_ibfk_2` FOREIGN KEY (`CourseCode`) REFERENCES `course` (`CourseCode`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `student_enroll_course_section_ibfk_3` FOREIGN KEY (`SectionNumber`) REFERENCES `course_section` (`SectionNumber`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `student_enroll_course_section_ibfk_4` FOREIGN KEY (`SemesterCode`) REFERENCES `semester` (`SemesterCode`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `submission`
--
ALTER TABLE `submission`
  ADD CONSTRAINT `submission_ibfk_1` FOREIGN KEY (`AssignmentID`) REFERENCES `assignment` (`AssignmentID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `submission_ibfk_2` FOREIGN KEY (`NSUID`) REFERENCES `student` (`NSUID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
