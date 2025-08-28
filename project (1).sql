-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 24, 2024 at 05:37 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `addUser` (IN `name` VARCHAR(30), IN `age` INT(10), IN `pno` LONGTEXT, IN `emailid` VARCHAR(30), IN `pass` VARCHAR(10), IN `wallet` DOUBLE)   begin
insert into users VALUES (name,age,pno,emailid,pass,wallet);
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `deleteUser` (IN `delname` VARCHAR(30))   begin
delete from users WHERE Name = delname;
end$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `displayUser` (OUT `name` VARCHAR(30), OUT `age` INT(10), OUT `phoneno` LONGTEXT, OUT `emailid` VARCHAR(30), OUT `pass` INT(10), OUT `wallet` INT(20))   BEGIN
select * from users;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `updateUser` (IN `newname` VARCHAR(30), IN `age` INT(10), IN `pno` LONGTEXT, IN `emailid` VARCHAR(30), IN `pass` VARCHAR(10), IN `wallet` VARCHAR(20), IN `oldname` VARCHAR(30))   update users set Name = newname,Age = age,PhoneNo = pno,EmailId = emailid,Pass = pass,Wallet = wallet where name = oldname$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `updateWallet` (IN `name1` VARCHAR(30), IN `money` DOUBLE)   update users set wallet = money where name = name1$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `bus`
--

CREATE TABLE `bus` (
  `No` int(20) NOT NULL,
  `Bus_number` varchar(30) NOT NULL,
  `is Bus Running` tinyint(1) NOT NULL,
  `Bus file` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bus`
--

INSERT INTO `bus` (`No`, `Bus_number`, `is Bus Running`, `Bus file`) VALUES
(1, '1U', 1, 'Bus No ---> 1\r\nBus number ---> 1U\r\nRoute : Maninagar ---> Rambaug ---> Kankaria Lake ---> Swaminarayan clg ---> Danilimbda ---> Anjali ---> Nehrunagar ---> Shivranjani ---> ISRO ---> Iscon ---> Ambli ---> Bopal ---> Bhaviya Park ---> Guma gamm'),
(2, '16D', 1, 'Bus No ---> 2\r\nBus number ---> 16D\r\nRoute : Sandand circle ---> Prhalad nagar ---> Iscon ---> ISRO ---> Jodhpur ---> Shivranjani ---> Jansi ki rani ---> Nehrunagar');

-- --------------------------------------------------------

--
-- Table structure for table `ticket`
--

CREATE TABLE `ticket` (
  `No` int(20) NOT NULL,
  `Name` varchar(40) NOT NULL,
  `From` varchar(40) NOT NULL,
  `To` varchar(40) NOT NULL,
  `Bus_No` varchar(40) NOT NULL,
  `Wallet` double NOT NULL,
  `Charge` double NOT NULL,
  `hasPass` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `Name` varchar(30) NOT NULL,
  `Age` int(10) NOT NULL,
  `PhoneNo` longtext NOT NULL,
  `EmailId` varchar(30) NOT NULL,
  `Pass` varchar(10) NOT NULL,
  `Wallet` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
