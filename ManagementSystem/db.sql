-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: db:3306
-- Generation Time: Jan 19, 2025 at 08:08 AM
-- Server version: 9.1.0
-- PHP Version: 8.2.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fyp2024`
--

-- --------------------------------------------------------

--
-- Table structure for table `anchor`
--

CREATE TABLE `anchor` (
  `AnchorID` char(6) COLLATE utf8mb4_general_ci NOT NULL,
  `AnchorName` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `Latitude` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `Longitude` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `Altitude` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `Status` enum('active','deleted') COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anchor`
--

INSERT INTO `anchor` (`AnchorID`, `AnchorName`, `Latitude`, `Longitude`, `Altitude`, `Status`) VALUES
('A00001', 'Anchor 1', '22.390793979100643', '114.19849634931023', '1', 'active'),
('A00002', 'Anchor 2', '22.3030900601675', '114.17527105023801', '1', 'active'),
('A00003', 'Anchor 3', '22.27013117756885', '114.188617722381', '1', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `hot_spot`
--

CREATE TABLE `hot_spot` (
  `HotSpotID` char(6) COLLATE utf8mb4_general_ci NOT NULL,
  `Name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `Location` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `Description` varchar(10000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `CoverImage` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Status` enum('active','deleted') COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hot_spot`
--

INSERT INTO `hot_spot` (`HotSpotID`, `Name`, `Location`, `Description`, `CoverImage`, `Status`) VALUES
('H00001', 'Hong Kong Disneyland', 'Lantau Island', 'Hong Kong Disneyland, located on Lantau Island, is a magical theme park that brings the enchantment of Disney to life in the heart of Asia. As one of the smallest Disneyland resorts globally, it offers a unique blend of classic Disney attractions, cultural touches, and modern entertainment, making it a beloved destination for families and Disney fans alike.<br />\r\n<br />\r\nThe park is divided into several themed areas, each offering its own charm and adventures:<br />\r\n- **Main Street, U.S.A.**: A nostalgic street lined with shops and restaurants, evoking the charm of early 20th-century America.<br />\r\n- **Fantasyland**: Home to iconic attractions like Its a Small World, The Many Adventures of Winnie the Pooh, and the iconic **Cinderella Carousel**.<br />\r\n- **Adventureland**: Explore exotic jungles and embark on thrilling rides like the Jungle River Cruise and Tarzans Treehouse.<br />\r\n- **Tomorrowland**: A futuristic zone featuring high-tech attractions such as Iron Man Experience, a Marvel-themed ride exclusive to Hong Kong Disneyland.<br />\r\n- **Toy Story Land**: Step into the world of Pixars Toy Story with family-friendly rides like RC Racer and Slinky Dog Spin.<br />\r\n- **Mystic Point**: A unique area featuring the mysterious Mystic Manor, a trackless dark ride filled with supernatural surprises.<br />\r\n- **Grizzly Gulch**: A Wild West-themed area with the thrilling Big Grizzly Mountain Runaway Mine Cars roller coaster.<br />\r\n<br />\r\nIn addition to its attractions, Hong Kong Disneyland offers daily parades, live shows, and seasonal events, such as Halloween and Christmas celebrations, adding to the parks festive atmosphere. The park also features themed hotels, including the **Hong Kong Disneyland Hotel** and **Disney Explorers Lodge**, providing guests with immersive Disney experiences.<br />\r\n<br />\r\nWith its mix of classic Disney magic, innovative attractions, and cultural touches, Hong Kong Disneyland is a dream destination for visitors of all ages, offering unforgettable memories in a compact and enchanting setting.', 'H00001_cover.jpg', 'active'),
('H00002', 'Victoria Peak', 'Hong Kong Island', 'Victoria Harbour is one of Hong Kongs most iconic and breathtaking landmarks, serving as a natural divide between Hong Kong Island and the Kowloon Peninsula. Renowned for its stunning skyline, the harbor is a vibrant hub of activity, blending modernity with tradition. By day, the glistening waters are dotted with ferries, junks, and cargo ships, while at night, the skyline comes alive with the dazzling Symphony of Lights, a spectacular light and sound show. The harbor is a focal point for both locals and tourists, offering picturesque views, waterfront promenades, and a gateway to Hong Kongs rich cultural and commercial heritage. Whether enjoyed from the Star Ferry, the Tsim Sha Tsui waterfront, or the Peak, Victoria Harbour is a symbol of Hong Kongs dynamic spirit and beauty.', 'H00002_cover.jpg', 'active'),
('H00003', 'Avenue of Stars', 'Tsim Sha Tsui, Kowloon', 'The Avenue of Stars is a popular waterfront promenade in Tsim Sha Tsui, Hong Kong, celebrating the citys vibrant film industry and its legendary stars. Modeled after the Hollywood Walk of Fame, it features handprints, statues, and plaques honoring iconic figures from Hong Kong cinema, such as Bruce Lee, Jackie Chan, and Anita Mui. The avenue stretches along the Victoria Harbour waterfront, offering stunning views of the Hong Kong Island skyline, making it a perfect spot for both film enthusiasts and sightseers.<br />\r\n<br />\r\nVisitors can stroll along the promenade, take photos with the life-sized statue of Bruce Lee, and learn about the history of Hong Kong cinema through interactive exhibits. The Avenue of Stars is also a prime location to watch the **Symphony of Lights**, a dazzling multimedia light and sound show that illuminates the harbor every evening.<br />\r\n<br />\r\nWith its blend of cultural heritage, scenic beauty, and entertainment, the Avenue of Stars is a must-visit destination for anyone exploring Hong Kong. It serves as a tribute to the citys cinematic legacy while providing a picturesque setting to enjoy the vibrant energy of Victoria Harbour.', 'H00003_cover.jpg', 'active'),
('H00004', 'Ocean Park', 'Aberdeen, Hong Kong Island', 'Ocean Park\nHong Kong is a world-renowned marine-themed amusement park located on the southern side of Hong Kong Island. Combining thrilling rides, captivating animal exhibits, and stunning ocean views, it offers a unique blend of entertainment, education, and conservation. The park is divided into two main areas—**The Waterfront** and **The Summit**—connected by a scenic cable car ride and a funicular railway, both offering breathtaking views of the surrounding mountains and sea.<br />\n<br />\n**Key Attractions:**<br />\n- **Thrill Rides:** Ocean Park is home to adrenaline-pumping roller coasters like the Hair Raiser and the Abyss Turbo Drop, as well as family-friendly rides such as the Ferris Wheel and Rev Booster.<br />\n- **Marine Life Exhibits:** The park features world-class aquariums, including the **Grand Aquarium**, which houses over 5,000 fish from 400 species, and the **North and South Pole Exhibits**, where visitors can see penguins, walruses, and Arctic foxes.<br />\n- **Animal Encounters:** Ocean Park is dedicated to wildlife conservation, offering close encounters with pandas, red pandas, and exotic birds at the **Giant Panda Adventure** and **Amazing Asian Animals** exhibits.<br />\n- **Shows and Performances:** Enjoy entertaining dolphin and sea lion shows at the **Ocean Theatre**, as well as seasonal events and cultural performances.<br />\n- **Educational Experiences:** The park emphasizes marine conservation and environmental awareness, with interactive exhibits and programs designed to inspire visitors to protect the oceans.<br />\n<br />\nOcean Park is not just an amusement park but also a hub for conservation and education, making it a perfect destination for families, thrill-seekers, and nature lovers alike. Its stunning location, nestled between lush hills and the South China Sea, adds to its charm, creating a memorable experience for all who visit.', 'H00004_cover.jpg', 'active'),
('H00005', 'Ngong Ping 360', 'Lantau Island', 'Ngong Ping 360 is a popular tourist attraction in Hong Kong, located on Lantau Island. It features a scenic cable car ride that offers stunning panoramic views of the islands lush mountains, the South China Sea, and the iconic Tian Tan Buddha statue. The journey begins in Tung Chung and takes visitors on a 5.7-kilometer ride to the Ngong Ping Village, a cultural-themed village designed to reflect the traditional charm of rural Hong Kong.<br />\r\n<br />\r\nAt Ngong Ping Village, visitors can explore attractions such as the **Po Lin Monastery**, a serene Buddhist temple known for its beautiful architecture and vegetarian cuisine, and the **Tian Tan Buddha**, a massive bronze statue that sits atop a hill and symbolizes the harmonious relationship between man and nature. The area also offers walking trails, including the **Wisdom Path**, which features wooden pillars inscribed with Buddhist scriptures.<br />\r\n<br />\r\nNgong Ping 360 provides a perfect blend of natural beauty, cultural heritage, and spiritual exploration, making it a must-visit destination for those looking to experience a different side of Hong Kong.', 'H00005_cover.jpg', 'active'),
('H00006', 'Wong Tai Sin Temple', 'Wong Tai Sin, Kowloon', 'Wong Tai Sin Temple is one of Hong Kongs most famous and revered Taoist temples, located in the bustling Wong Tai Sin district on Kowloon Peninsula. Dedicated to the deity Wong Tai Sin, known for granting wishes and healing the sick, the temple attracts thousands of worshippers and tourists each year. Its vibrant architecture, with colorful pavilions, intricate carvings, and traditional Chinese designs, creates a serene and spiritual atmosphere amidst the urban surroundings.<br />\r\n<br />\r\nThe temple complex is not only a place of worship but also a cultural landmark. It features several halls, including the **Three Saints Hall**, the **Confucian Hall**, and the **Good Wish Garden**, where visitors can enjoy peaceful landscapes and traditional Chinese architecture. The temple is particularly renowned for its practice of **kau cim**, a fortune-telling ritual where worshippers shake a bamboo cylinder to draw a fortune stick, which is then interpreted by a fortune teller.<br />\r\n<br />\r\nWong Tai Sin Temple is also known for its festive celebrations, especially during Chinese New Year and the birthday of Wong Tai Sin, when the temple is adorned with lanterns and filled with lively performances. Whether seeking spiritual guidance, cultural insight, or simply a moment of tranquility, Wong Tai Sin Temple offers a unique and enriching experience for all who visit.', 'H00006_cover.jpg', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `model`
--

CREATE TABLE `model` (
  `ModelID` char(6) COLLATE utf8mb4_general_ci NOT NULL,
  `ModelName` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `ModelFileName` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `PreviewImgName` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model`
--

INSERT INTO `model` (`ModelID`, `ModelName`, `ModelFileName`, `PreviewImgName`) VALUES
('M00001', 'Model 1', 'M00001_Model1.gltf', 'M00001_Model1.svg'),
('M00002', 'Model 2', 'M00002_Model 2.gltf', 'M00002_Model 2.svg');

-- --------------------------------------------------------

--
-- Table structure for table `model_anchor`
--

CREATE TABLE `model_anchor` (
  `ModelAnchorID` char(7) COLLATE utf8mb4_general_ci NOT NULL,
  `AnchorID` char(6) COLLATE utf8mb4_general_ci NOT NULL,
  `ModelID` char(6) COLLATE utf8mb4_general_ci NOT NULL,
  `Status` enum('active','deleted') COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model_anchor`
--

INSERT INTO `model_anchor` (`ModelAnchorID`, `AnchorID`, `ModelID`, `Status`) VALUES
('MA00001', 'A00002', 'M00001', 'active'),
('MA00002', 'A00002', 'M00001', 'active'),
('MA00003', 'A00003', 'M00002', 'active'),
('MA00004', 'A00001', 'M00002', 'active'),
('MA00005', 'A00001', 'M00002', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `UserID` char(6) COLLATE utf8mb4_general_ci NOT NULL,
  `UserName` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `Email` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `Password` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `JoinDate` date NOT NULL,
  `Status` enum('active','deleted') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`UserID`, `UserName`, `Email`, `Password`, `JoinDate`, `Status`) VALUES
('U00001', 'User 1', 'user1@example.com', '123456', '2025-01-10', 'active'),
('U00002', 'User 2', 'user2@example.com', 'abcdef', '2025-01-11', 'active'),
('U00003', 'User 3', 'user3@example.com', 'ghijkl', '2025-01-12', 'active'),
('U00004', 'User 4', 'user4@example.com', 'mnopqr', '2025-01-13', 'active'),
('U00005', 'User 5', 'user5@example.com', 'stuvwx', '2025-01-14', 'active'),
('U00006', 'User 6', 'user6@example.com', 'yzabcd', '2025-01-14', 'active'),
('U00007', 'User 7', 'user7@example.com', 'efghij', '2025-01-14', 'active'),
('U00008', 'User 8', 'user8@example.com', 'klmnop', '2025-01-14', 'deleted'),
('U00009', 'User 9', 'user9@example.com', 'qrstuv', '2025-01-14', 'deleted'),
('U00010', 'User 10', 'user10@example.com', 'wxyz12', '2025-01-14', 'deleted');

-- --------------------------------------------------------

--
-- Table structure for table `user_visit_history`
--

CREATE TABLE `user_visit_history` (
  `RecordID` char(6) COLLATE utf8mb4_general_ci NOT NULL,
  `UserID` char(6) COLLATE utf8mb4_general_ci NOT NULL,
  `ModelAnchorID` char(7) COLLATE utf8mb4_general_ci NOT NULL,
  `VisitDate` date NOT NULL,
  `VisitTime` varchar(10) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_visit_history`
--

INSERT INTO `user_visit_history` (`RecordID`, `UserID`, `ModelAnchorID`, `VisitDate`, `VisitTime`) VALUES
('V00001', 'U00004', 'MA00002', '2025-01-06', '13:30'),
('V00002', 'U00009', 'MA00001', '2025-01-13', '15:30'),
('V00003', 'U00001', 'MA00003', '2025-01-14', '09:00'),
('V00004', 'U00002', 'MA00004', '2025-01-15', '10:00'),
('V00005', 'U00003', 'MA00002', '2025-01-16', '11:00'),
('V00006', 'U00005', 'MA00001', '2025-01-17', '12:00'),
('V00007', 'U00006', 'MA00002', '2025-01-18', '13:00'),
('V00008', 'U00007', 'MA00002', '2025-01-19', '14:00'),
('V00009', 'U00008', 'MA00003', '2025-01-20', '15:00'),
('V00010', 'U00009', 'MA00004', '2025-01-21', '16:00'),
('V00011', 'U00002', 'MA00004', '2025-01-22', '17:00'),
('V00012', 'U00001', 'MA00004', '2025-01-23', '18:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anchor`
--
ALTER TABLE `anchor`
  ADD PRIMARY KEY (`AnchorID`);

--
-- Indexes for table `hot_spot`
--
ALTER TABLE `hot_spot`
  ADD PRIMARY KEY (`HotSpotID`);

--
-- Indexes for table `model`
--
ALTER TABLE `model`
  ADD PRIMARY KEY (`ModelID`);

--
-- Indexes for table `model_anchor`
--
ALTER TABLE `model_anchor`
  ADD PRIMARY KEY (`ModelAnchorID`),
  ADD KEY `fk_model` (`ModelID`),
  ADD KEY `fk_anchor` (`AnchorID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`UserID`);

--
-- Indexes for table `user_visit_history`
--
ALTER TABLE `user_visit_history`
  ADD PRIMARY KEY (`RecordID`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `ma_fk` (`ModelAnchorID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_anchor`
--
ALTER TABLE `model_anchor`
  ADD CONSTRAINT `fk_anchor` FOREIGN KEY (`AnchorID`) REFERENCES `anchor` (`AnchorID`),
  ADD CONSTRAINT `fk_model` FOREIGN KEY (`ModelID`) REFERENCES `model` (`ModelID`);

--
-- Constraints for table `user_visit_history`
--
ALTER TABLE `user_visit_history`
  ADD CONSTRAINT `ma_fk` FOREIGN KEY (`ModelAnchorID`) REFERENCES `model_anchor` (`ModelAnchorID`),
  ADD CONSTRAINT `user_visit_history_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `user` (`UserID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
