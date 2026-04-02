-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 28, 2025 at 03:41 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pawfectmatch_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `adoption_applications`
--

CREATE TABLE `adoption_applications` (
  `id` int(11) NOT NULL,
  `dog_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(50) NOT NULL,
  `zip` varchar(10) NOT NULL,
  `housing` enum('own','rent','other') NOT NULL,
  `landlord` varchar(255) DEFAULT NULL,
  `family_members` int(11) NOT NULL,
  `children_ages` varchar(255) DEFAULT NULL,
  `current_pets` text DEFAULT NULL,
  `work_schedule` text NOT NULL,
  `exercise_plan` text NOT NULL,
  `experience` text NOT NULL,
  `why_adopt` text NOT NULL,
  `reference1` varchar(255) NOT NULL,
  `reference2` varchar(255) NOT NULL,
  `veterinarian` varchar(255) DEFAULT NULL,
  `additional_info` text DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected','Under Review') DEFAULT 'Pending',
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `adoption_applications`
--

INSERT INTO `adoption_applications` (`id`, `dog_id`, `first_name`, `last_name`, `email`, `phone`, `address`, `city`, `state`, `zip`, `housing`, `landlord`, `family_members`, `children_ages`, `current_pets`, `work_schedule`, `exercise_plan`, `experience`, `why_adopt`, `reference1`, `reference2`, `veterinarian`, `additional_info`, `status`, `submitted_at`, `reviewed_at`, `notes`) VALUES
(1, 1, 'JEE', 'YUE LIN', 'yueliin0429@gmail.com', '01155069113', 'no.26 taman bukit perdana jalan bukit perdana 1/5', 'kluang', 'Johor', '86000', 'own', '', 3, '2', 'NO', 'NO', 'NO', 'NO', 'NO', '01155069113', '01155069113', '', 'NO', 'Pending', '2025-06-28 10:19:58', NULL, NULL),
(3, 2, 'JEE', 'SEE LAI', 'hehe030429@gmail.com', '0137389113', 'no.26 taman bukit perdana jalan bukit perdana 1/5', 'kluang', 'Johor', '86000', 'own', '', 3, '4', 'NO', 'NO', 'NO', 'NO', 'NO', 'NO', 'NO', 'NO', 'NO', 'Pending', '2025-06-28 10:52:39', NULL, NULL),
(4, 3, 'NG ', 'KWEE LAN', 'yueliinphoto@gmail.com', '01155069113', 'no.26 taman bukit perdana jalan bukit perdana 1/5', 'kluang', 'Johor', '86000', 'own', '', 3, '3', 'NO', '6 HOURS AT HOME', 'NO', 'NO', 'JUST A FRIEND', '01155069113', '01155069113', '01155069113', 'NO', 'Pending', '2025-06-28 12:39:34', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `contact_submissions`
--

CREATE TABLE `contact_submissions` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `submission_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_submissions`
--

INSERT INTO `contact_submissions` (`id`, `name`, `email`, `subject`, `message`, `submission_date`) VALUES
(1, 'JEE YUE LIN', 'yueliin0429@gmail.com', 'RESCUE INFORMATION', 'Hi! There have a cat need to be rescue infront of the UTHM and it is so small and slim', '2025-06-25 08:23:12'),
(2, 'ELINA', 'hehe030429@gmail.com', 'HELP A CAT', 'HELP A CAT IN UTHM', '2025-06-28 13:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `dogs`
--

CREATE TABLE `dogs` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `breed` varchar(100) NOT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `age` varchar(20) NOT NULL,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `status` enum('Available','Pending','Adopted') DEFAULT 'Available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dogs`
--

INSERT INTO `dogs` (`id`, `name`, `breed`, `gender`, `age`, `description`, `image_path`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Max', 'Afghan Hound', 'Male', '3 years', 'Max is a gentle soul who loves long walks and cuddles on the couch. He\'s great with kids and other dogs.', 'assets/images/dog/Afghan_dog.jpg', 'Available', '2025-06-28 09:56:58', '2025-06-28 09:56:58'),
(2, 'Luna', 'American Akita', 'Female', '6 months', 'Luna is a playful puppy with lots of energy. She\'s smart and eager to learn new tricks.', 'assets/images/dog/akita-americano.jpg', 'Available', '2025-06-28 09:56:58', '2025-06-28 09:56:58'),
(3, 'Bear', 'Alaskan Malamute', 'Male', '4 years', 'Bear is a gentle giant who loves snow and cold weather. He\'s very loyal and protective of his family.', 'assets/images/dog/Alaskan_Malamute.jpg', 'Available', '2025-06-28 09:56:58', '2025-06-28 09:56:58'),
(4, 'Pepper', 'Hairless Terrier', 'Female', '2 years', 'Pepper is full of personality and loves to be the center of attention. She\'s hypoallergenic too!', 'assets/images/dog/American_Hairless_Terrier.jpg', 'Available', '2025-06-28 09:56:58', '2025-06-28 09:56:58'),
(5, 'Charlie', 'Australian Terrier', 'Male', '10 years', 'Charlie is a sweet senior who enjoys leisurely walks and naps in the sun. Perfect companion for quiet homes.', 'assets/images/dog/Australian_Terrier_adult_male.jpg', 'Available', '2025-06-28 09:56:58', '2025-06-28 09:56:58'),
(6, 'Cotton', 'Bichon Frise', 'Male', '5 years', 'Cotton is as soft as his name suggests! He loves playing fetch and cuddling with his humans.', 'assets/images/dog/bichon.jpg', 'Available', '2025-06-28 09:56:58', '2025-06-28 09:56:58'),
(7, 'Ranger', 'Coonhound', 'Male', '3 years', 'Ranger is partially blind but doesn\'t let that slow him down. He\'s incredibly sweet and adapts well.', 'assets/images/dog/Black-Tan-Coonhound.jpg', 'Available', '2025-06-28 09:56:58', '2025-06-28 09:56:58'),
(8, 'Daisy', 'Bernese Mountain', 'Female', '8 months', 'Daisy is a fluffy ball of energy who loves everyone she meets. She\'ll grow into a beautiful large dog.', 'assets/images/dog/Standing_Bernese_Mountain_Dog_Female_(cropped).jpg', 'Available', '2025-06-28 09:56:58', '2025-06-28 09:56:58');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `user_type` enum('adopter','volunteer') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `phone`, `password`, `user_type`, `created_at`) VALUES
(3, 'JEE', 'YUE LIN', 'yueliin0429@gmail.com', '01155069113', '$2y$10$ZaZP6iZT40GtFHFXYi47Xel8y.8XdbyXaJQAF7MfXtzJb/2XBwb5y', 'adopter', '2025-06-25 06:06:43'),
(4, 'ELIA', 'NATASHA', 'hehe030429@gmail.com', '0137959339', '$2y$10$0C/pKx5UJzFvqiXVbP41B.doGKioNR1TYHUPsMw004iwgD/evbKye', 'volunteer', '2025-06-25 06:26:24'),
(5, 'ELIANA', 'RUSTER', 'yueliinphoto@gmail.com', '0137389113', '$2y$10$pyNg3JyML7oPiXGPGTtjROswuLPNDzjlShyl5PyoHsa0SnZ0jR14m', 'adopter', '2025-06-25 08:08:34'),
(6, 'ELINA', 'YUSFOH', 'yueqian1234@gmail.com', '01155069113', '$2y$10$29owBtka0jiIhciGzCETAuhbgjJMvd/f614EdgjSaR04.nZs1ZXnS', 'adopter', '2025-06-28 08:35:53'),
(7, 'NG', 'KWEE LAN', 'ngkweelan@gmail.com', '01155069113', '$2y$10$0CKIisWeUv1uk5JjEH3sOuPl6FpPPdWDl30uzrSBAMjW02yq0MWJS', 'volunteer', '2025-06-28 12:20:13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `adoption_applications`
--
ALTER TABLE `adoption_applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dog_id` (`dog_id`);

--
-- Indexes for table `contact_submissions`
--
ALTER TABLE `contact_submissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dogs`
--
ALTER TABLE `dogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `adoption_applications`
--
ALTER TABLE `adoption_applications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `contact_submissions`
--
ALTER TABLE `contact_submissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `dogs`
--
ALTER TABLE `dogs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `adoption_applications`
--
ALTER TABLE `adoption_applications`
  ADD CONSTRAINT `adoption_applications_ibfk_1` FOREIGN KEY (`dog_id`) REFERENCES `dogs` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
