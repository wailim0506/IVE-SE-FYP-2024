-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: db:3306
-- Generation Time: Mar 16, 2025 at 07:04 AM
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
CREATE DATABASE IF NOT EXISTS `fyp2024` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `fyp2024`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `AdminID` char(6) NOT NULL,
  `UserName` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`AdminID`, `UserName`, `Email`, `Password`) VALUES
('A00001', 'Admin_1', 'admin1@example.com', 'vakwi2P4Fdx7oYBe6tE7kEN0I+hLJLJf4wnjBj/FtO0NnpvsDJIcOqCkAI6wHB3YI4Y='),
('A00002', 'Admin_2', 'admin2@example.com', 'bP2fSEsrK5gSjU112W7zdRb4QSXg7q/d5PrWIsjoTuFiBrfg1H11qMjztIukZMC7a6I=');

-- --------------------------------------------------------

--
-- Table structure for table `audio`
--

CREATE TABLE `audio` (
  `AudioID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Title` varchar(255) NOT NULL,
  `FileName` varchar(255) NOT NULL,
  `FileSize` int NOT NULL,
  `Duration` int NOT NULL,
  `UploadDate` datetime NOT NULL,
  `Description` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `audio`
--

INSERT INTO `audio` (`AudioID`, `Title`, `FileName`, `FileSize`, `Duration`, `UploadDate`, `Description`) VALUES
('A00001', 'Audio 1', 'A00001_Audio 1.mp3', 1970259, 62, '2025-01-29 08:57:55', 'This is Audio 1'),
('A00002', 'Audio 2', 'A00002_Audio 2.mp3', 733645, 42, '2025-01-29 08:58:09', 'This is Audio 2');

-- --------------------------------------------------------

--
-- Table structure for table `hot_spot`
--

CREATE TABLE `hot_spot` (
  `HotSpotID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Description` varchar(10000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `CoverImage` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Status` enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `latitude` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `longitude` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `altitude` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hot_spot`
--

INSERT INTO `hot_spot` (`HotSpotID`, `Name`, `Description`, `CoverImage`, `Status`, `latitude`, `longitude`, `altitude`) VALUES
('H00001', 'Hong Kong Disneyland', 'Nestled on Lantau Island, Hong Kong Disneyland is a magical escape where dreams come to life. As the first Disneyland in China, it holds a special place in the hearts of both locals and international visitors. Its iconic Sleeping Beauty Castle, surrounded by lush greenery and the sparkling waters of the South China Sea, creates a fairy-tale setting that captivates visitors of all ages. This enchanting theme park is not just a destination but an experience that brings Disney’s timeless stories to the vibrant heart of Asia.<br />\n<br />\nThree must-see attractions make Hong Kong Disneyland unforgettable. First, the newly reimagined Castle of Magical Dreams stands as a symbol of hope and imagination, featuring stunning architecture inspired by 13 beloved Disney princesses and heroines. Second, Mystic Manor offers a thrilling ride through a mysterious mansion filled with enchanted artifacts and whimsical surprises. Lastly, the Iron Man Experience, a one-of-a-kind Marvel-themed ride, lets you team up with Iron Man to save Hong Kong, blending cutting-edge technology with Disney storytelling.<br />\n<br />\nBeyond the rides, the park offers a variety of activities and experiences. Meet-and-greets with beloved Disney characters, live performances like the “Mickey and the Wondrous Book” stage show, and the dazzling “Disney in the Stars” fireworks display ensure there’s never a dull moment. Seasonal events, such as Halloween and Christmas celebrations, add extra magic to your visit, making each trip unique.<br />\n<br />\nThe best time to visit is during weekdays in autumn (October to December) when the weather is pleasant and crowds are smaller. Tickets start at around HK$639 for adults and HK$475 for children, with discounts available for multi-day passes. To avoid long queues, arrive early and use the Disneyland app to check wait times and show schedules.<br />\n<br />\nStep into a world where fantasy meets reality at Hong Kong Disneyland. Whether you’re reliving childhood memories or creating new ones, this magical kingdom promises an unforgettable adventure. Don’t just dream it—live it!', 'H00001_cover.jpg', 'active', '22.3129715', '114.0387016', '17'),
('H00002', 'Victoria Peak', 'Victoria Peak, or simply The Peak, is Hong Kongs most iconic landmark, offering breathtaking panoramic views of the city’s skyline, Victoria Harbour, and lush green hills. Rising 552 meters above sea level, this historic site has been a favorite destination since the colonial era, blending natural beauty with urban sophistication. Located on the western half of Hong Kong Island, The Peak is a must-visit for anyone seeking to experience the city’s unique blend of nature and modernity.  <br />\r\n<br />\r\nThe Peak Tower is the centerpiece of the area, housing shops, restaurants, and the world-famous Sky Terrace 428, the highest viewing platform in Hong Kong. Another must-see is the Lion’s Pavilion, a classic viewing spot offering postcard-worthy vistas of the harbor. For nature lovers, the Peak Circle Walk is a scenic trail that winds around the mountain, providing serene views of the surrounding greenery and cityscape.  <br />\r\n<br />\r\nVisitors can enjoy a range of activities, from leisurely strolls along the Peak Trail to immersive guided tours that delve into the area’s history. The Peak Tram, a historic funicular railway, is an experience in itself, offering a steep and thrilling ride to the top. Families can explore Madame Tussauds Hong Kong, located in the Peak Tower, while photography enthusiasts will find endless opportunities to capture the city’s beauty, especially at sunset.  <br />\r\n<br />\r\nThe best time to visit Victoria Peak is during autumn or spring, when the weather is mild and the skies are clear. While access to The Peak is free, the Sky Terrace 428 requires a ticket, and the Peak Tram ride comes with a fee. To avoid crowds, visit early in the morning or late in the evening. Public transportation, including buses and taxis, is readily available for easy access.  <br />\r\n<br />\r\nVictoria Peak is more than just a viewpoint—it’s a gateway to Hong Kong’s soul, where nature and urban life harmoniously collide. Don’t miss the chance to witness the city’s magic from its highest vantage point. Come for the views, stay for the memories.', 'H00002_cover.jpg', 'active', '22.2759027', '114.1352323', '15'),
('H00003', 'Avenue of Stars', 'The Avenue of Stars in Hong Kong is a glittering tribute to the city’s vibrant film industry and its legendary stars. Nestled along the Victoria Harbour waterfront in Tsim Sha Tsui, this iconic promenade offers breathtaking views of the Hong Kong skyline and serves as a celebration of the city’s cultural heritage. Inspired by Hollywood’s Walk of Fame, it honors icons like Bruce Lee and Jackie Chan, making it a must-visit for movie enthusiasts and tourists alike.<br />\r\n<br />\r\nAmong the top attractions, the Bruce Lee statue stands out as a symbol of martial arts excellence, drawing fans from around the world. The handprint plaques of famous Hong Kong film stars line the walkway, offering a chance to connect with cinematic history. Meanwhile, the Symphony of Lights show, a dazzling multimedia display across the harbor, transforms the avenue into a spectacle of light and sound every evening.<br />\r\n<br />\r\nVisitors can enjoy a leisurely stroll along the waterfront, take photos with the iconic star plaques, or join a guided tour to learn about Hong Kong’s film industry. The avenue often hosts cultural events and exhibitions, adding a dynamic touch to the experience. For a unique perspective, hop on the Star Ferry for a short ride across the harbor, offering stunning views of the skyline and the avenue itself.<br />\r\n<br />\r\nThe best time to visit is during the cooler months from October to March, when the weather is pleasant for outdoor activities. Entry to the Avenue of Stars is free, making it an accessible attraction for all. Arrive in the late afternoon to enjoy the sunset and stay for the Symphony of Lights, which begins at 8 PM. Public transportation, including the MTR and buses, makes reaching the venue easy.<br />\r\n<br />\r\nDon’t miss the chance to walk in the footsteps of cinematic legends and soak in the vibrant energy of Hong Kong’s cultural heart. Whether you’re a film buff or simply seeking a memorable experience, the Avenue of Stars promises an unforgettable journey through the city’s glittering past and present.', 'H00003_cover.jpg', 'active', '22.2930095', '114.1715768', '17.65'),
('H00004', 'Ocean Park', 'Nestled between the lush hills of southern Hong Kong Island and the sparkling South China Sea, Ocean Park Hong Kong is a world-renowned marine-themed park that seamlessly blends natural beauty with thrilling entertainment. Since its opening in 1977, it has become an iconic destination, offering visitors a unique mix of education, conservation, and adventure. Its stunning waterfront location and breathtaking views make it a must-visit for travelers seeking an unforgettable experience.<br />\r\n<br />\r\nThe park boasts several must-see attractions, starting with the Grand Aquarium, home to over 5,000 fish and showcasing the wonders of the underwater world. Another highlight is the iconic cable car ride, which offers panoramic views of the park and the surrounding sea. For thrill-seekers, the Hair Raiser roller coaster, perched on a cliffside, delivers adrenaline-pumping excitement with a backdrop of ocean vistas.<br />\r\n<br />\r\nOcean Park is not just about sightseeing; it’s packed with activities for all ages. Animal lovers can enjoy up-close encounters with pandas, penguins, and dolphins, while interactive exhibits educate visitors on marine conservation. Families can participate in seasonal festivals, live shows, and hands-on workshops, ensuring there’s always something new to discover.<br />\r\n<br />\r\nThe best time to visit is during weekdays or off-peak seasons to avoid crowds. Tickets cost around HK$498 for adults and HK$249 for children, with discounts available online. The park is easily accessible by MTR or bus, and arriving early ensures you make the most of your day. Don’t forget to wear comfortable shoes and bring sunscreen!<br />\r\n<br />\r\nOcean Park Hong Kong is more than just a theme park—it’s a celebration of nature, wildlife, and adventure. Whether you’re seeking thrills, relaxation, or a deeper connection with marine life, this iconic destination promises an experience like no other. Come and create memories that will last a lifetime at Ocean Park!', 'H00004_cover.jpg', 'active', '22.2393915', '114.1665905', '16'),
('H00005', 'Ngong Ping 360', 'Soaring above the lush landscapes of Lantau Island, Ngong Ping 360 offers a breathtaking journey into the heart of Hong Kong’s natural and cultural wonders. This iconic destination is renowned for its 5.7-kilometer cable car ride, providing panoramic views of the South China Sea, verdant mountains, and the majestic Tian Tan Buddha. Located near Tung Chung, Ngong Ping 360 is not just a scenic attraction but a gateway to Hong Kong’s spiritual and historical heritage, making it a must-visit for travelers seeking both adventure and tranquility.<br />\r\n<br />\r\nThe highlights of Ngong Ping 360 include three must-see spots: the awe-inspiring Tian Tan Buddha, a 34-meter-tall bronze statue that symbolizes harmony between man and nature; the serene Po Lin Monastery, a spiritual haven with intricate architecture and tranquil gardens; and the Ngong Ping Village, a cultural hub featuring themed shops, eateries, and interactive exhibits. Each of these attractions offers a unique glimpse into the region’s Buddhist traditions and natural beauty.<br />\r\n<br />\r\nVisitors can immerse themselves in a variety of activities, from scenic hiking trails like the Wisdom Path, which winds through lush forests and features towering wooden columns inscribed with prayers, to cultural performances at Ngong Ping Village. The cable car ride itself is an unforgettable experience, with options like the Crystal Cabin, featuring a glass floor for thrilling views of the terrain below.<br />\r\n<br />\r\nThe best time to visit is during autumn (October to December) when the weather is cool and clear, offering optimal visibility. Tickets for the cable car start at around HK$235 for a standard round trip, with discounts available for seniors and children. Arrive early to avoid crowds, and consider booking online to skip the queues.<br />\r\n<br />\r\nNgong Ping 360 is more than just a destination—it’s an experience that blends natural beauty, cultural richness, and spiritual serenity. Don’t miss the chance to elevate your Hong Kong adventure with this unforgettable journey. Come for the views, stay for the memories.', 'H00005_cover.jpg', 'active', '22.271331', '113.8989441', '14'),
('H00006', 'Wong Tai Sin Temple', 'Nestled in the bustling heart of Hong Kong, Wong Tai Sin Temple stands as a serene oasis of spirituality and tradition. This iconic Taoist temple, located in Kowloon, is renowned for its vibrant architecture, rich history, and the belief that it grants every wish made within its sacred grounds. Dedicated to the Great Immortal Wong, a legendary healer, the temple has been a beacon of hope and faith for locals and visitors alike since its establishment in 1921.<br />\r\n<br />\r\nThe temple complex boasts several must-see attractions. The Main Hall, with its striking red pillars and golden roof, is the spiritual centerpiece, housing the revered statue of Wong Tai Sin. The Good Wish Garden, a tranquil space adorned with traditional Chinese pavilions and koi ponds, offers a peaceful retreat. Don’t miss the Three Saints Hall, where statues of Confucius, Buddha, and Lao Tzu symbolize the harmonious coexistence of Taoism, Buddhism, and Confucianism.<br />\r\n<br />\r\nVisitors can immerse themselves in the temple’s vibrant culture by participating in fortune-telling rituals, where Kau Cim sticks are used to seek divine guidance. The temple also hosts lively celebrations during Chinese New Year and Wong Tai Sin’s birthday, featuring lion dances and traditional performances. For a deeper understanding, guided tours provide insights into the temple’s history and spiritual significance.<br />\r\n<br />\r\nThe best time to visit is during weekdays or early mornings to avoid crowds. Entry to the temple is free, though donations are appreciated. Travelers can easily reach the temple via the MTR, alighting at Wong Tai Sin Station. Wear comfortable shoes and dress modestly to respect the sacred atmosphere.<br />\r\n<br />\r\nWong Tai Sin Temple is more than a religious site—it’s a cultural gem that offers a glimpse into Hong Kong’s spiritual soul. Whether you’re seeking blessings, tranquility, or a deeper connection to tradition, this temple promises an unforgettable experience. Let its timeless charm leave a lasting impression on your journey.', 'H00006_cover.jpg', 'active', '22.3419685', '114.1913873', '17'),
('H00007', 'Jumbo Kingdom', 'Step aboard the legendary Jumbo Kingdom, a floating wonder that has defined Hong Kong’s skyline since 1976. Nestled in the bustling Aberdeen Harbour, this iconic landmark is not just a restaurant but a cultural symbol, blending traditional Chinese architecture with modern luxury. Known as the world’s largest floating restaurant, Jumbo Kingdom offers a unique blend of history, culture, and breathtaking views, making it a must-visit destination for travelers.<br />\r\n<br />\r\nThe first must-see spot is the grand main dining hall, adorned with intricate carvings, golden dragons, and ornate chandeliers. Next, head to the observation deck for panoramic views of the harbor and the surrounding fishing village. Finally, don’t miss the Jumbo Kingdom’s aquarium, where you can marvel at exotic marine life and learn about Hong Kong’s maritime heritage.<br />\r\n<br />\r\nVisitors can enjoy a variety of activities, from savoring authentic Cantonese cuisine to taking a traditional sampan boat ride around the harbor. For a deeper cultural experience, join a guided tour to learn about the restaurant’s history and its role in Hong Kong’s fishing community. In the evening, the illuminated Jumbo Kingdom offers a magical backdrop for photography and relaxation.<br />\r\n<br />\r\nThe best time to visit is during the cooler months from October to March, when the weather is pleasant. While there’s no entry fee, dining at Jumbo Kingdom can be pricey, so budget accordingly. To reach the restaurant, take a shuttle boat from Aberdeen Promenade, which operates frequently and offers stunning views of the harbor.<br />\r\n<br />\r\nJumbo Kingdom is more than just a meal—it’s an unforgettable experience that captures the essence of Hong Kong’s vibrant culture and history. Don’t miss the chance to dine in this floating palace and create memories that will last a lifetime. Come for the food, stay for the magic.', 'H00006_cover.jpg', 'active', '22.2434774', '114.1591441', '17');

-- --------------------------------------------------------

--
-- Table structure for table `model`
--

CREATE TABLE `model` (
  `ModelID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ModelName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ModelFileName` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ModelFileNameForIos` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `PreviewImgName` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `Status` enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model`
--

INSERT INTO `model` (`ModelID`, `ModelName`, `ModelFileName`, `ModelFileNameForIos`, `PreviewImgName`, `description`, `Status`) VALUES
('M00001', 'Balloon', 'M00001_Balloon.glb', NULL, 'M00001_Balloon.png', 'Colorful inflatable balloon with string and shiny surface.', 'active'),
('M00002', 'AeroBoat', 'M00002_AeroBoat.glb', NULL, 'M00002_AeroBoat.png', 'Sleek futuristic boat with aerodynamic design and advanced features.', 'active'),
('M00003', 'test001', 'M00003_test001.glb', NULL, 'M00003_test001.png', 'This is testing', 'deleted'),
('M00004', 'Jumbo Kingdom(Night)', 'jumbo_ship_night.glb', NULL, 'JumboFloatingRestaurant.jpg', 'Rediscover the Jumbo Kingdom at night !', 'active'),
('M00005', 'Jumbo Kingdom(Day)', 'jumbo_ship_day.glb', NULL, 'JumboFloatingRestaurant.jpg', 'Jumbo Kingdom in daytimes.', 'active'),
('M00006', 'Star Ferry', 'M00006_Star Ferry.glb', NULL, 'M00006_Star Ferry.png', 'Iconic green and white ferry with double decks.', 'active'),
('M00007', 'Neon Sign', 'M00007_Neon Sign.glb', NULL, 'M00007_Neon Sign.png', 'Colorful glowing 3D neon sign design.', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `model_anchor`
--

CREATE TABLE `model_anchor` (
  `ModelAnchorID` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ModelID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `HotSpotID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `AudioID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `Status` enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Latitude` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Longitude` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Altitude` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Tilt` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Roll` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Scale` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model_anchor`
--

INSERT INTO `model_anchor` (`ModelAnchorID`, `ModelID`, `HotSpotID`, `AudioID`, `Status`, `Latitude`, `Longitude`, `Altitude`, `Tilt`, `Roll`, `Scale`) VALUES
('MA00001', 'M00002', 'H00001', 'A00002', 'active', '22.313910', '114.045237', '93.0', '270', '90', '11'),
('MA00002', 'M00006', 'H00003', 'A00001', 'active', '22.288080', '114.172848', '87.2', '270', '90', '11'),
('MA00003', 'M00002', 'H00001', 'A00001', 'active', '22.3129715', '114.0387016', '17', '270', '90', '10'),
('MA00004', 'M00007', 'H00002', 'A00002', 'active', '22.306418', '114.171570', '37.3', '255', '355', '5'),
('MA00005', 'M00002', 'H00001', 'A00001', 'active', '22.309168', '114.050990', '1.6', '270', '90', '10'),
('MA00006', 'M00002', 'H00001', 'A00002', 'active', '22.3129715', '114.0387016', '17', '270', '90', '10'),
('MA00007', 'M00002', 'H00001', 'A00001', 'active', '22.3129715', '114.0387016', '17', '270', '90', '10'),
('MA00008', 'M00002', 'H00001', 'A00001', 'active', '22.3129715', '114.0387016', '17', '270', '90', '10'),
('MA00009', 'M00004', 'H00007', 'A00001', 'active', '22.313001', '114.159164', '18.0', '270', '2', '100'),
('MA00010', 'M00005', 'H00007', 'A00002', 'active', '22.243367', '114.160054', '20.0', '270', '203', '100');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `UserID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `UserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `JoinDate` date NOT NULL,
  `Status` enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`UserID`, `UserName`, `Email`, `Password`, `JoinDate`, `Status`) VALUES
('U00001', 'User1', 'user1@example.com', '123456', '2025-01-10', 'active'),
('U00002', 'User2', 'user2@example.com', 'abcdef', '2025-01-11', 'active'),
('U00003', 'User3', 'user3@example.com', 'ghijkl', '2025-01-12', 'active'),
('U00004', 'User 4', 'user4@example.com', 'mnopqr', '2025-01-13', 'active'),
('U00005', 'User 5', 'user5@example.com', 'stuvwx', '2025-01-14', 'active'),
('U00006', 'User 6', 'user6@example.com', 'yzabcd', '2025-01-14', 'active'),
('U00007', 'User 7', 'user7@example.com', 'efghij', '2025-01-14', 'active'),
('U00008', 'User 8', 'user8@example.com', 'klmnop', '2025-01-14', 'active'),
('U00009', 'User 9', 'user9@example.com', 'qrstuv', '2025-01-14', 'active'),
('U00010', 'User 10', 'user10@example.com', 'wxyz12', '2025-01-14', 'deleted');

-- --------------------------------------------------------

--
-- Table structure for table `user_visit_history`
--

CREATE TABLE `user_visit_history` (
  `RecordID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `UserID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ModelAnchorID` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `VisitDate` date NOT NULL,
  `VisitTime` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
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
('V00012', 'U00001', 'MA00004', '2025-01-23', '18:00'),
('V00013', 'U00001', 'MA00001', '2025-01-22', '09:15'),
('V00014', 'U00002', 'MA00002', '2025-01-22', '14:30'),
('V00015', 'U00003', 'MA00003', '2025-01-23', '11:45'),
('V00016', 'U00004', 'MA00004', '2025-01-23', '16:20'),
('V00017', 'U00005', 'MA00001', '2025-01-24', '10:00'),
('V00018', 'U00006', 'MA00002', '2025-01-24', '13:30'),
('V00019', 'U00007', 'MA00003', '2025-01-25', '15:45'),
('V00020', 'U00001', 'MA00004', '2025-01-25', '12:15'),
('V00021', 'U00002', 'MA00001', '2025-01-26', '09:30'),
('V00022', 'U00003', 'MA00002', '2025-01-26', '14:45'),
('V00023', 'U00004', 'MA00003', '2025-01-27', '11:00'),
('V00024', 'U00005', 'MA00004', '2025-01-27', '16:30'),
('V00025', 'U00006', 'MA00001', '2025-01-28', '10:15'),
('V00026', 'U00007', 'MA00002', '2025-01-28', '13:45'),
('V00027', 'U00001', 'MA00003', '2025-01-29', '15:00'),
('V00028', 'U00002', 'MA00004', '2025-01-29', '12:30'),
('V00029', 'U00003', 'MA00001', '2025-01-30', '09:45'),
('V00030', 'U00004', 'MA00002', '2025-01-30', '14:00'),
('V00031', 'U00005', 'MA00003', '2025-01-31', '11:15'),
('V00032', 'U00006', 'MA00004', '2025-01-31', '16:45'),
('V00033', 'U00007', 'MA00001', '2025-02-01', '10:30'),
('V00034', 'U00001', 'MA00002', '2025-02-01', '13:00'),
('V00035', 'U00002', 'MA00003', '2025-02-02', '15:15'),
('V00036', 'U00003', 'MA00004', '2025-02-02', '12:45'),
('V00037', 'U00004', 'MA00001', '2025-02-03', '09:00'),
('V00038', 'U00005', 'MA00002', '2025-02-03', '14:15'),
('V00039', 'U00006', 'MA00003', '2025-02-04', '11:30'),
('V00040', 'U00007', 'MA00004', '2025-02-04', '16:00'),
('V00041', 'U00001', 'MA00001', '2025-02-05', '10:45'),
('V00042', 'U00002', 'MA00002', '2025-02-05', '13:15'),
('V00043', 'U00003', 'MA00003', '2025-02-06', '15:30'),
('V00044', 'U00004', 'MA00004', '2025-02-06', '12:00'),
('V00045', 'U00005', 'MA00001', '2025-02-07', '09:15'),
('V00046', 'U00006', 'MA00002', '2025-02-07', '14:30'),
('V00047', 'U00007', 'MA00003', '2025-02-08', '11:45'),
('V00048', 'U00001', 'MA00004', '2025-02-08', '16:15'),
('V00049', 'U00002', 'MA00001', '2025-02-09', '10:00'),
('V00050', 'U00003', 'MA00002', '2025-02-09', '13:30'),
('V00051', 'U00001', 'MA00001', '2025-02-10', '08:00'),
('V00052', 'U00002', 'MA00002', '2025-02-10', '09:30'),
('V00053', 'U00003', 'MA00003', '2025-02-11', '10:45'),
('V00054', 'U00004', 'MA00004', '2025-02-11', '11:15'),
('V00055', 'U00005', 'MA00001', '2025-02-12', '12:30'),
('V00056', 'U00006', 'MA00002', '2025-02-12', '13:45'),
('V00057', 'U00007', 'MA00003', '2025-02-13', '14:00'),
('V00058', 'U00001', 'MA00004', '2025-02-13', '15:30'),
('V00059', 'U00002', 'MA00001', '2025-02-14', '16:45'),
('V00060', 'U00003', 'MA00002', '2025-02-14', '17:00'),
('V00061', 'U00004', 'MA00003', '2025-02-15', '18:15'),
('V00062', 'U00005', 'MA00004', '2025-02-15', '19:30'),
('V00063', 'U00006', 'MA00001', '2025-02-16', '20:00'),
('V00064', 'U00007', 'MA00002', '2025-02-16', '21:15'),
('V00065', 'U00001', 'MA00003', '2025-02-17', '08:30'),
('V00066', 'U00002', 'MA00004', '2025-02-17', '09:45'),
('V00067', 'U00003', 'MA00001', '2025-02-18', '10:00'),
('V00068', 'U00004', 'MA00002', '2025-02-18', '11:30'),
('V00069', 'U00005', 'MA00003', '2025-02-19', '12:45'),
('V00070', 'U00006', 'MA00004', '2025-02-19', '13:00'),
('V00071', 'U00001', 'MA00001', '2025-02-20', '09:00'),
('V00072', 'U00002', 'MA00002', '2025-02-20', '10:15'),
('V00073', 'U00003', 'MA00003', '2025-02-20', '11:30'),
('V00074', 'U00004', 'MA00004', '2025-02-20', '12:45'),
('V00075', 'U00005', 'MA00001', '2025-02-20', '14:00'),
('V00076', 'U00001', 'MA00002', '2025-01-22', '15:30'),
('V00077', 'U00002', 'MA00003', '2025-01-23', '16:45'),
('V00078', 'U00003', 'MA00004', '2025-01-24', '17:15'),
('V00079', 'U00004', 'MA00001', '2025-01-25', '09:30'),
('V00080', 'U00005', 'MA00002', '2025-01-26', '10:45'),
('V00081', 'U00006', 'MA00003', '2025-01-27', '11:15'),
('V00082', 'U00007', 'MA00004', '2025-01-28', '12:30'),
('V00083', 'U00001', 'MA00001', '2025-01-29', '13:45'),
('V00084', 'U00002', 'MA00002', '2025-01-30', '14:00'),
('V00085', 'U00003', 'MA00003', '2025-01-31', '15:30'),
('V00086', 'U00001', 'MA00001', '2025-02-15', '10:00'),
('V00087', 'U00002', 'MA00002', '2025-02-15', '11:15'),
('V00088', 'U00003', 'MA00003', '2025-02-15', '14:30'),
('V00089', 'U00004', 'MA00004', '2025-02-15', '15:45'),
('V00090', 'U00005', 'MA00001', '2025-02-16', '09:30'),
('V00091', 'U00006', 'MA00002', '2025-02-16', '13:00'),
('V00092', 'U00007', 'MA00003', '2025-02-16', '16:15'),
('V00093', 'U00001', 'MA00004', '2025-02-20', '08:30'),
('V00094', 'U00002', 'MA00001', '2025-02-20', '09:45'),
('V00095', 'U00003', 'MA00002', '2025-02-20', '11:00'),
('V00096', 'U00004', 'MA00003', '2025-02-20', '13:15'),
('V00097', 'U00005', 'MA00004', '2025-02-20', '14:30'),
('V00098', 'U00006', 'MA00001', '2025-02-20', '15:45'),
('V00099', 'U00007', 'MA00002', '2025-02-20', '16:00'),
('V00100', 'U00001', 'MA00003', '2025-02-20', '17:15'),
('V00101', 'U00001', 'MA00001', '2025-02-05', '09:15'),
('V00102', 'U00002', 'MA00002', '2025-02-05', '10:30'),
('V00103', 'U00003', 'MA00003', '2025-02-06', '11:45'),
('V00104', 'U00004', 'MA00004', '2025-02-06', '13:00'),
('V00105', 'U00005', 'MA00001', '2025-02-07', '14:15'),
('V00106', 'U00006', 'MA00002', '2025-02-07', '15:30'),
('V00107', 'U00007', 'MA00003', '2025-02-08', '16:45'),
('V00108', 'U00001', 'MA00004', '2025-02-08', '18:00'),
('V00109', 'U00002', 'MA00001', '2025-02-09', '09:30'),
('V00110', 'U00003', 'MA00002', '2025-02-09', '10:45'),
('V00111', 'U00004', 'MA00003', '2025-02-10', '12:00'),
('V00112', 'U00005', 'MA00004', '2025-02-10', '13:15'),
('V00113', 'U00006', 'MA00001', '2025-02-11', '14:30'),
('V00114', 'U00007', 'MA00002', '2025-02-11', '15:45'),
('V00115', 'U00001', 'MA00003', '2025-02-12', '17:00'),
('V00116', 'U00002', 'MA00004', '2025-02-12', '18:15'),
('V00117', 'U00003', 'MA00001', '2025-02-13', '09:45'),
('V00118', 'U00004', 'MA00002', '2025-02-13', '11:00'),
('V00119', 'U00005', 'MA00003', '2025-02-14', '12:15'),
('V00120', 'U00006', 'MA00004', '2025-02-14', '13:30'),
('V00121', 'U00007', 'MA00001', '2025-02-15', '14:45'),
('V00122', 'U00001', 'MA00002', '2025-02-15', '16:00'),
('V00123', 'U00002', 'MA00003', '2025-02-16', '17:15'),
('V00124', 'U00003', 'MA00004', '2025-02-16', '18:30'),
('V00125', 'U00004', 'MA00001', '2025-02-17', '09:00'),
('V00126', 'U00005', 'MA00002', '2025-02-17', '10:15'),
('V00127', 'U00006', 'MA00003', '2025-02-17', '11:30'),
('V00128', 'U00007', 'MA00004', '2025-02-18', '12:45'),
('V00129', 'U00001', 'MA00001', '2025-02-18', '14:00'),
('V00130', 'U00002', 'MA00002', '2025-02-18', '15:15'),
('V00131', 'U00003', 'MA00003', '2025-02-19', '16:30'),
('V00132', 'U00004', 'MA00004', '2025-02-19', '17:45'),
('V00133', 'U00005', 'MA00001', '2025-02-19', '09:15'),
('V00134', 'U00006', 'MA00002', '2025-02-19', '10:30'),
('V00135', 'U00007', 'MA00003', '2025-02-20', '11:45'),
('V00136', 'U00001', 'MA00004', '2025-02-20', '13:00'),
('V00137', 'U00002', 'MA00001', '2025-02-20', '14:15'),
('V00138', 'U00003', 'MA00002', '2025-02-20', '15:30'),
('V00139', 'U00004', 'MA00003', '2025-02-20', '16:45'),
('V00140', 'U00005', 'MA00004', '2025-02-20', '18:00'),
('V00141', 'U00006', 'MA00001', '2025-02-10', '09:30'),
('V00142', 'U00007', 'MA00002', '2025-02-10', '10:45'),
('V00143', 'U00001', 'MA00003', '2025-02-11', '12:00'),
('V00144', 'U00002', 'MA00004', '2025-02-11', '13:15'),
('V00145', 'U00003', 'MA00001', '2025-02-12', '14:30'),
('V00146', 'U00004', 'MA00002', '2025-02-12', '15:45'),
('V00147', 'U00005', 'MA00003', '2025-02-13', '17:00'),
('V00148', 'U00006', 'MA00004', '2025-02-13', '18:15'),
('V00149', 'U00007', 'MA00001', '2025-02-14', '09:45'),
('V00150', 'U00001', 'MA00002', '2025-02-14', '11:00'),
('V00151', 'U00002', 'MA00003', '2025-02-15', '12:15'),
('V00152', 'U00003', 'MA00004', '2025-02-15', '13:30'),
('V00153', 'U00004', 'MA00001', '2025-02-16', '14:45'),
('V00154', 'U00005', 'MA00002', '2025-02-16', '16:00'),
('V00155', 'U00006', 'MA00003', '2025-02-17', '17:15'),
('V00156', 'U00007', 'MA00004', '2025-02-17', '18:30'),
('V00157', 'U00001', 'MA00001', '2025-02-18', '09:00'),
('V00158', 'U00002', 'MA00002', '2025-02-18', '10:15'),
('V00159', 'U00003', 'MA00003', '2025-02-19', '11:30'),
('V00160', 'U00004', 'MA00004', '2025-02-19', '12:45'),
('V00161', 'U00005', 'MA00001', '2025-02-20', '14:00'),
('V00162', 'U00006', 'MA00002', '2025-02-20', '15:15'),
('V00163', 'U00007', 'MA00003', '2025-02-20', '16:30'),
('V00164', 'U00001', 'MA00004', '2025-02-20', '17:45'),
('V00165', 'U00002', 'MA00001', '2025-02-05', '09:15'),
('V00166', 'U00003', 'MA00002', '2025-02-05', '10:30'),
('V00167', 'U00004', 'MA00003', '2025-02-06', '11:45'),
('V00168', 'U00005', 'MA00004', '2025-02-06', '13:00'),
('V00169', 'U00006', 'MA00001', '2025-02-07', '14:15'),
('V00170', 'U00007', 'MA00002', '2025-02-07', '15:30'),
('V00171', 'U00001', 'MA00003', '2025-02-08', '16:45'),
('V00172', 'U00002', 'MA00004', '2025-02-08', '18:00'),
('V00173', 'U00003', 'MA00001', '2025-02-09', '09:30'),
('V00174', 'U00004', 'MA00002', '2025-02-09', '10:45'),
('V00175', 'U00005', 'MA00003', '2025-01-31', '12:00'),
('V00176', 'U00006', 'MA00004', '2025-01-31', '13:15'),
('V00177', 'U00007', 'MA00001', '2025-02-01', '14:30'),
('V00178', 'U00001', 'MA00002', '2025-02-01', '15:45'),
('V00179', 'U00002', 'MA00003', '2025-02-02', '17:00'),
('V00180', 'U00003', 'MA00004', '2025-02-02', '18:15'),
('V00181', 'U00004', 'MA00001', '2025-02-03', '09:45'),
('V00182', 'U00005', 'MA00002', '2025-02-03', '11:00'),
('V00183', 'U00006', 'MA00003', '2025-02-04', '12:15'),
('V00184', 'U00007', 'MA00004', '2025-02-04', '13:30'),
('V00185', 'U00001', 'MA00001', '2025-01-26', '14:45'),
('V00186', 'U00002', 'MA00002', '2025-01-26', '16:00'),
('V00187', 'U00003', 'MA00003', '2025-01-27', '17:15'),
('V00188', 'U00004', 'MA00004', '2025-01-27', '18:30'),
('V00189', 'U00005', 'MA00001', '2025-01-28', '09:00'),
('V00190', 'U00006', 'MA00002', '2025-01-28', '10:15'),
('V00191', 'U00001', 'MA00005', '2025-02-20', '09:30'),
('V00192', 'U00002', 'MA00006', '2025-02-20', '10:45'),
('V00193', 'U00003', 'MA00007', '2025-02-20', '11:15'),
('V00194', 'U00004', 'MA00008', '2025-02-20', '13:30'),
('V00195', 'U00005', 'MA00009', '2025-02-20', '14:45'),
('V00196', 'U00006', 'MA00010', '2025-02-20', '15:15'),
('V00197', 'U00001', 'MA00005', '2025-02-19', '10:00'),
('V00198', 'U00002', 'MA00006', '2025-02-19', '11:30'),
('V00199', 'U00003', 'MA00007', '2025-02-19', '13:00'),
('V00200', 'U00004', 'MA00008', '2025-02-19', '14:30'),
('V00201', 'U00005', 'MA00009', '2025-02-18', '09:45'),
('V00202', 'U00006', 'MA00010', '2025-02-18', '11:15'),
('V00203', 'U00007', 'MA00005', '2025-02-18', '13:45'),
('V00204', 'U00001', 'MA00006', '2025-02-17', '15:00'),
('V00205', 'U00002', 'MA00007', '2025-02-17', '16:30'),
('V00206', 'U00003', 'MA00008', '2025-02-16', '10:15'),
('V00207', 'U00004', 'MA00009', '2025-02-16', '11:45'),
('V00208', 'U00005', 'MA00010', '2025-02-16', '14:00'),
('V00209', 'U00006', 'MA00005', '2025-02-15', '15:30'),
('V00210', 'U00007', 'MA00006', '2025-02-15', '16:45'),
('V00211', 'U00001', 'MA00007', '2025-02-14', '09:15'),
('V00212', 'U00002', 'MA00008', '2025-02-14', '10:45'),
('V00213', 'U00003', 'MA00009', '2025-02-14', '13:15'),
('V00214', 'U00004', 'MA00010', '2025-02-13', '14:45'),
('V00215', 'U00005', 'MA00005', '2025-02-13', '16:00'),
('V00216', 'U00006', 'MA00006', '2025-02-12', '09:30'),
('V00217', 'U00007', 'MA00007', '2025-02-12', '11:00'),
('V00218', 'U00001', 'MA00008', '2025-02-11', '13:30'),
('V00219', 'U00002', 'MA00009', '2025-02-11', '15:00'),
('V00220', 'U00003', 'MA00010', '2025-02-10', '16:15'),
('V00221', 'U00001', 'MA00005', '2025-02-05', '10:30'),
('V00222', 'U00002', 'MA00006', '2025-02-05', '11:45'),
('V00223', 'U00003', 'MA00007', '2025-02-04', '13:15'),
('V00224', 'U00004', 'MA00008', '2025-02-04', '14:30'),
('V00225', 'U00005', 'MA00009', '2025-02-03', '15:45'),
('V00226', 'U00006', 'MA00010', '2025-02-03', '16:00'),
('V00227', 'U00007', 'MA00005', '2025-02-02', '09:15'),
('V00228', 'U00001', 'MA00006', '2025-02-02', '10:30'),
('V00229', 'U00002', 'MA00007', '2025-02-01', '11:45'),
('V00230', 'U00003', 'MA00008', '2025-02-01', '13:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`AdminID`);

--
-- Indexes for table `audio`
--
ALTER TABLE `audio`
  ADD PRIMARY KEY (`AudioID`);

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
  ADD KEY `fk_hotspotID` (`HotSpotID`),
  ADD KEY `fk_audioID` (`AudioID`);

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
  ADD CONSTRAINT `fk_audioID` FOREIGN KEY (`AudioID`) REFERENCES `audio` (`AudioID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `fk_hotspotID` FOREIGN KEY (`HotSpotID`) REFERENCES `hot_spot` (`HotSpotID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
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
