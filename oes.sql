-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Dec 30, 2025 at 04:27 PM
-- Server version: 10.10.2-MariaDB
-- PHP Version: 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `oes`
--

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
CREATE TABLE IF NOT EXISTS `course` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `coursename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`id`, `coursename`) VALUES
(1, 'btech'),
(2, 'DataBase'),
(3, 'Java'),
(11, '');

-- --------------------------------------------------------

--
-- Table structure for table `enquiry`
--

DROP TABLE IF EXISTS `enquiry`;
CREATE TABLE IF NOT EXISTS `enquiry` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `gender` varchar(100) NOT NULL,
  `address` varchar(100) NOT NULL,
  `contactno` varchar(10) NOT NULL,
  `emailaddress` varchar(100) NOT NULL,
  `enquirytext` varchar(100) NOT NULL,
  `enquirydate` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=41 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `enquiry`
--

INSERT INTO `enquiry` (`id`, `name`, `gender`, `address`, `contactno`, `emailaddress`, `enquirytext`, `enquirydate`) VALUES
(1, 'kapil', 'Male', 'fghjk', '56789', 'fghj', 'fghjk', '2023-09-18'),
(25, 'hgfds', 'Male', 'asdf', '7800146404', 'fghjkl', 'ghjkl', '2024-01-16'),
(5, 'kkkk', 'Male', 'kkk', '345678', 'dfghjk', 'dfghjk', '2023-09-21'),
(6, 'ghjk', 'Male', 'dfghjk', '6777', 'ertyuiop', 'ertyuio', '2023-09-28'),
(7, 'Kapil', 'Male', 'ghaziabad', '123456789', 'kk@gmail.com', 'hii i want to ask about admission', '2023-09-28'),
(11, 'kk', 'Male', 'aligarh', '9627007258', 'aryaanuragveer1313@gmail.com', 'hii oes', '2023-10-12'),
(12, 'as', 'Male', 'gh', '9627007258', 'ghjk', 'fh', '2023-10-12'),
(13, 'kapil', 'Male', 'asdfgh', '9368839227', 'ghjk', 'dfghjk', '2023-10-12'),
(14, 'fghjk', 'Male', 'fghjkl', '9368839227', 'ghjkl', 'ghjk', '2023-10-12'),
(15, 'kk', 'Male', 'fghjkl', '9368839227', 'fghjk', 'fghjkl', '2023-10-12'),
(16, 'sdf', 'Male', 'sdfgh', '9627007258', 'ghjk', 'ghj', '2023-10-12'),
(17, 'q', 'Male', 'df', '9627007258', 'fghjk', 'ghjk', '2023-10-12'),
(18, 'fghjk', 'Male', 'fghjk', '9627007258', 'ghjk', 'jk', '2023-10-12'),
(19, 'sdfghjk', 'Male', 'fghjk', '9627007258', 'fghj', 'ghjkl', '2023-10-12'),
(20, 'Kapil', 'Male', 'ramnagar', '9627007258', 'kk@gmail.com', 'hii kapil', '2023-10-12'),
(21, 'arya', 'Male', 'fghj', '9627007258', 'jj', 'fghj', '2023-10-12'),
(22, 'kk', 'Male', 'asdf', '9627007258', 'kkk@gmail.com', 'hii', '2023-10-12'),
(23, 'aaa', 'Male', 'asdf', '9627007258', 'aa@gmail.com', 'hii aa', '2023-10-12'),
(24, 'kk', 'Male', 'asdf', '9627007258', 'kk@gmail.com', 'hii kk', '2023-10-12'),
(26, 'ghjk', 'Male', 'hjk', '7800146404', 'hj', 'ghjk', '2024-01-16'),
(27, 'tyuik', 'Male', 'hjk', '7800146404', 'hjk', 'dfghj', '2024-01-16'),
(28, 'ghjk', 'Female', 'jk', '7800146404', 'hj', 'ghj', '2024-01-16'),
(29, 'ghj', 'Male', 'hj', '7800146404', 'ghjk', 'ghj', '2024-01-16'),
(30, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(31, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(32, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(33, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(34, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(35, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(36, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(37, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(38, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(39, '', 'null', '', '7800146404', '', '', '2024-01-16'),
(40, '', 'null', '', '7800146404', '', '', '2024-01-16');

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

DROP TABLE IF EXISTS `login`;
CREATE TABLE IF NOT EXISTS `login` (
  `userid` varchar(50) NOT NULL,
  `password` varchar(20) NOT NULL,
  `usertype` varchar(50) NOT NULL,
  `status` varchar(10) NOT NULL,
  PRIMARY KEY (`userid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`userid`, `password`, `usertype`, `status`) VALUES
('admin@gmail.com', '1234', 'admin', 'true'),
('111', '11', 'student', 'false'),
('10025678', '123', 'student', 'false'),
('234567890', '1234', 'student', 'false'),
('1234567', '12', 'student', 'false'),
('2111', '123', 'student', 'false'),
('3456', '123', 'student', 'false');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
CREATE TABLE IF NOT EXISTS `news` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `newstext` varchar(1000) NOT NULL,
  `posteddate` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `newstext`, `posteddate`) VALUES
(1, 'hiii', '2023-09-20'),
(7, 'ihii akio', '2023-10-05'),
(4, 'addmission open', '2023-09-20'),
(8, 'hii', '2023-10-05'),
(9, 'asdf', '2023-10-05');

-- --------------------------------------------------------

--
-- Table structure for table `qb`
--

DROP TABLE IF EXISTS `qb`;
CREATE TABLE IF NOT EXISTS `qb` (
  `qid` int(11) NOT NULL AUTO_INCREMENT,
  `coursename` varchar(100) NOT NULL,
  `question` varchar(1000) NOT NULL,
  `opt1` varchar(500) NOT NULL,
  `opt2` varchar(500) NOT NULL,
  `opt3` varchar(500) NOT NULL,
  `opt4` varchar(500) NOT NULL,
  `correct` varchar(1000) NOT NULL,
  PRIMARY KEY (`qid`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `qb`
--

INSERT INTO `qb` (`qid`, `coursename`, `question`, `opt1`, `opt2`, `opt3`, `opt4`, `correct`) VALUES
(1, 'btech', 'In Hierarchical model records are organised as', 'graph', 'list', 'links', 'tree', 'tree'),
(2, 'btech', 'A relational database consists of a collection of', 'Tables', 'Tuple', 'Field', 'Instance', 'Tables'),
(3, 'btech', 'The term _______ is used to refer to a row.', 'Attribute', 'Tuple', 'Field', 'Instance', 'Tuple'),
(4, 'btech', 'The term attribute refers to a ___________ of a table.', 'Record', 'Column', 'Tuple', 'Key', 'Column'),
(5, 'btech', 'Using which language can a user request information from a database ?', 'Query', 'Relational', 'Structural', 'Compiler', 'Query'),
(6, 'btech', 'One of the following is a valid record-based data model.', 'Object-oriented model', ' Relational model', 'Entity-relationship model', 'None of the above', ' Relational model'),
(7, 'btech', 'A top-to-bottom relationship among the items in a database is established by a', 'Hierarchical schema', 'Network schema', 'Relational schema', 'All of the above', 'Hierarchical schema'),
(8, 'btech', 'A data model is:', 'Used to describe structure of a database', 'Set of basic operations on the database', 'Both', 'None of the above', 'Used to describe structure of a database'),
(9, 'btech', 'DBA stands for:', 'Data Bank Access', 'Database Access', 'Data Bank Administration', 'Database Administrator', 'Database Administrator'),
(10, 'btech', 'Between the users and database itself, a DBMS will act as:', 'Barrier', 'Interface', 'Referee', 'Obstacle', 'Interface');

-- --------------------------------------------------------

--
-- Table structure for table `result`
--

DROP TABLE IF EXISTS `result`;
CREATE TABLE IF NOT EXISTS `result` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `rollno` int(11) NOT NULL,
  `coursename` varchar(100) NOT NULL,
  `totalmark` int(11) NOT NULL,
  `getmark` int(11) NOT NULL,
  `examdate` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `result`
--

INSERT INTO `result` (`id`, `rollno`, `coursename`, `totalmark`, `getmark`, `examdate`) VALUES
(1, 2111, '--Select Course--', 10, 5, '2023-10-13'),
(2, 2111, '--Select Course--', 10, 2, '2023-10-13'),
(3, 2111, 'btech', 10, 8, '2023-10-13'),
(4, 111, 'btech', 10, 5, '2024-02-21');

-- --------------------------------------------------------

--
-- Table structure for table `studentinfo`
--

DROP TABLE IF EXISTS `studentinfo`;
CREATE TABLE IF NOT EXISTS `studentinfo` (
  `rollno` int(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `mname` varchar(100) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `address` varchar(100) NOT NULL,
  `program` varchar(50) NOT NULL,
  `branch` varchar(100) NOT NULL,
  `year` varchar(100) NOT NULL,
  `contactno` varchar(10) NOT NULL,
  `emailaddress` varchar(100) NOT NULL,
  `regdate` varchar(50) NOT NULL,
  PRIMARY KEY (`rollno`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `studentinfo`
--

INSERT INTO `studentinfo` (`rollno`, `name`, `fname`, `mname`, `gender`, `address`, `program`, `branch`, `year`, `contactno`, `emailaddress`, `regdate`) VALUES
(111, 'kapil', 'ghjk', 'fghj', 'Male', 'fghjk', 'B.Tech.', 'CS', 'First Year', '567890', 'dfghjk', '2023-09-18'),
(10025678, 'kapil', 'fghj', 'ghjk', 'on', 'asdfghjkl', 'B.Tech.', 'CS', 'First Year', '123456789', 'hjk', '2023-09-30'),
(234567890, 'wertyuiop', 'wertyuio', 'asdfghjkl;', 'Male', 'asdfghjkl', 'B.Tech.', 'IT', 'Second Year', '12', 'hjkl', '2023-09-30'),
(1234567, 'kk', 'hh', 'ph', 'Male', 'u', 'B.Tech.', 'IT', 'Second Year', '12345678', 'dfghjk', '2023-10-01'),
(2111, 'Anurag Arya', 'RajaRam', 'Munni Devi', 'Male', 'Hardoi pihani 2414078', 'Diploma', 'IT', 'Second Year', '9161744140', 'anuragarya4140@gmail.com', '2023-10-11'),
(3456, 'fghj', 'fghjk', 'hjkl;', 'Male', 'ghjkl', 'B.Tech.', 'CS', 'First Year', '45678', 'farmeradmin@gmail.com', '2023-12-03');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
