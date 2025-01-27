-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: db:3306
-- Generation Time: Jan 27, 2025 at 04:33 AM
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
-- Table structure for table `hot_spot`
--

CREATE TABLE `hot_spot` (
  `HotSpotID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Location` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Description` varchar(10000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `CoverImage` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Status` enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hot_spot`
--

INSERT INTO `hot_spot` (`HotSpotID`, `Name`, `Location`, `Description`, `CoverImage`, `Status`) VALUES
('H00001', 'Hong Kong Disneyland', 'Lantau Island', 'Hong Kong Disneyland, a magical kingdom nestled on Lantau Island, is a world of enchantment and wonder that brings Disney’s timeless stories to life. As the first Disney theme park in China, it holds a special place in the hearts of visitors from across Asia and beyond. Located just a short distance from the bustling city of Hong Kong, this iconic destination offers a perfect blend of fantasy, adventure, and cultural charm. With its iconic Sleeping Beauty Castle, thrilling rides, and immersive themed lands, Hong Kong Disneyland is a dream come true for families, Disney fans, and anyone seeking a touch of magic in their lives.<br />\r\n<br />\r\nAmong the park’s must-see attractions, Mystic Manor stands out as a unique and captivating experience. This dark ride takes guests on a journey through a mysterious mansion filled with enchanted artifacts and whimsical surprises. Another highlight is the Iron Man Experience, a high-tech motion simulator ride that immerses visitors in the action-packed world of Marvel’s Iron Man. For a classic Disney experience, don’t miss the Festival of the Lion King, a spectacular live show that brings the beloved story of Simba and his friends to life through vibrant costumes, music, and acrobatics. Each of these attractions showcases the creativity and innovation that make Hong Kong Disneyland truly special.<br />\r\n<br />\r\nBeyond the rides and shows, Hong Kong Disneyland offers a wide range of activities and experiences to delight visitors of all ages. Families can enjoy character meet-and-greets with beloved Disney icons like Mickey Mouse, Elsa, and Spider-Man. For a more immersive experience, consider joining a guided tour that provides behind-the-scenes insights into the park’s operations and history. Seasonal events, such as the Halloween and Christmas celebrations, add an extra layer of magic with themed decorations, parades, and exclusive merchandise. Whether you’re exploring the park’s lush gardens, indulging in themed dining experiences, or shopping for souvenirs, there’s always something new to discover.<br />\r\n<br />\r\nThe best time to visit Hong Kong Disneyland is during the cooler months from October to March, when the weather is pleasant and ideal for outdoor activities. The park is open year-round, but weekdays and non-holiday periods tend to be less crowded. Ticket prices vary depending on age and the type of pass, with discounts available for children and seniors. To make the most of your visit, arrive early to avoid long lines and consider purchasing a FastPass for popular attractions. Getting to the park is easy, with direct MTR train services from Hong Kong Island and Kowloon, as well as shuttle buses and taxis available for added convenience.<br />\r\n<br />\r\nHong Kong Disneyland is more than just a theme park—it’s a place where dreams come true and memories are made. Whether you’re reliving your favorite Disney stories, experiencing cutting-edge attractions, or simply soaking in the joyful atmosphere, this magical destination promises an unforgettable adventure for everyone. Don’t miss the chance to step into a world of wonder and create moments that will last a lifetime. Pack your bags, gather your loved ones, and get ready to experience the magic of Hong Kong Disneyland—where every visit is a happily ever after.', 'H00001_cover.jpg', 'active'),
('H00002', 'Victoria Peak', 'Hong Kong Island', 'Victoria Peak, often simply referred to as The Peak, is one of Hong Kongs most iconic and must-visit destinations. Located on the western half of Hong Kong Island, this majestic mountain stands at 552 meters (1,811 feet) above sea level, offering breathtaking panoramic views of the citys skyline, Victoria Harbour, and the surrounding islands. It is not only a natural wonder but also a symbol of Hong Kongs vibrant energy and cosmopolitan charm.<br />\r\n<br />\r\nThe journey to Victoria Peak is an experience in itself. The most popular way to reach the summit is by taking the historic Peak Tram, which has been in operation since 1888. This funicular railway is one of the oldest and steepest in the world, providing a thrilling ride as it ascends through lush greenery and towering skyscrapers. The tram ride offers a unique perspective of Hong Kongs urban landscape, blending nature and modernity seamlessly. Alternatively, visitors can opt for a scenic hike, drive, or take a bus to reach the top.<br />\r\n<br />\r\nOnce at the summit, visitors are greeted by the Peak Tower, a striking architectural landmark that houses a variety of attractions, dining options, and shopping outlets. The towers unique wok-shaped design is inspired by the Chinese cooking utensil, symbolizing the fusion of tradition and innovation. Inside, youll find the Sky Terrace 428, the highest viewing platform in Hong Kong. Standing at 428 meters above sea level, it provides unparalleled 360-degree views of the city, harbor, and beyond. On a clear day, you can see as far as the New Territories and even parts of mainland China.<br />\r\n<br />\r\nThe Peak is not just about the views; it is also a hub of activity and entertainment. The Peak Galleria, located adjacent to the Peak Tower, offers a range of shops, restaurants, and cafes where visitors can relax and enjoy a meal while soaking in the stunning scenery. For those interested in history, the Peak Tram Historical Gallery provides fascinating insights into the trams century-old legacy and its role in shaping Hong Kongs development.<br />\r\n<br />\r\nNature enthusiasts will appreciate the lush surroundings of Victoria Peak. The Peak Circle Walk, also known as the Lugard Road and Harlech Road loop, is a leisurely 3.5-kilometer trail that encircles the summit. This scenic walk takes you through shaded pathways, offering glimpses of Hong Kongs diverse flora and fauna. Along the way, youll encounter several lookout points, each providing a different perspective of the city and its natural beauty. The trail is suitable for all fitness levels and is a great way to escape the hustle and bustle of urban life.<br />\r\n<br />\r\nVictoria Peak is also steeped in history. During the colonial era, it was a prestigious residential area for British expatriates, who sought refuge from the summer heat in its cooler climate. Many of the grand mansions and colonial-style buildings from that era still stand today, adding a touch of old-world charm to the area. The Peak also played a strategic role during World War II, serving as a lookout point for military operations.<br />\r\n<br />\r\nFor photography enthusiasts, Victoria Peak is a paradise. The interplay of light and shadow, especially during sunrise and sunset, creates a magical atmosphere that is perfect for capturing stunning images. The citys skyline, illuminated by millions of lights at night, is particularly mesmerizing and has been featured in countless postcards and travel magazines.<br />\r\n<br />\r\nIn addition to its natural and historical attractions, Victoria Peak hosts various events and festivals throughout the year. From seasonal celebrations to cultural performances, there is always something happening at The Peak that adds to its vibrant atmosphere.<br />\r\n<br />\r\nWhether youre a first-time visitor or a seasoned traveler, Victoria Peak offers something for everyone. Its combination of natural beauty, historical significance, and modern amenities makes it a quintessential Hong Kong experience. A visit to The Peak is not just about seeing the city from above; its about immersing yourself in the essence of Hong Kong and creating memories that will last a lifetime. So, when in Hong Kong, dont miss the chance to ascend to Victoria Peak and witness the city in all its glory.', 'H00002_cover.jpg', 'active'),
('H00003', 'Avenue of Stars', 'Tsim Sha Tsui, Kowloon', 'The Avenue of Stars in Hong Kong is a glittering tribute to the city’s vibrant film industry and its legendary stars. Located along the stunning Victoria Harbour waterfront in Tsim Sha Tsui, this iconic promenade celebrates the achievements of Hong Kong cinema, which has captivated audiences worldwide. With its breathtaking skyline views, handprints of famous actors, and statues honoring cinematic icons like Bruce Lee, the Avenue of Stars is a must-visit destination for movie enthusiasts and travelers alike.<br />\r\n<br />\r\nAmong the must-see spots along the Avenue of Stars, the Bruce Lee statue stands out as a tribute to the martial arts legend who brought Hong Kong cinema to global fame. The handprints of renowned actors and directors, embedded in the walkway, offer a unique opportunity to connect with the stars of the silver screen. Don’t miss the Symphony of Lights show, a dazzling multimedia display that illuminates the harbor every evening, transforming the skyline into a mesmerizing spectacle.<br />\r\n<br />\r\nVisitors can enjoy a leisurely stroll along the waterfront, taking in the panoramic views of Victoria Harbour and the Hong Kong Island skyline. The Avenue of Stars also hosts cultural events and exhibitions that showcase the history and evolution of Hong Kong cinema. For a deeper dive into the city’s film heritage, consider joining a guided tour that highlights the stories behind the stars and their contributions to the industry.<br />\r\n<br />\r\nThe best time to visit the Avenue of Stars is during the evening, when the Symphony of Lights show takes place and the cityscape is at its most vibrant. Entry to the promenade is free, making it an accessible attraction for all travelers. To avoid crowds, visit on weekdays or early in the morning. The Avenue is easily accessible via the MTR, with the Tsim Sha Tsui or East Tsim Sha Tsui stations being the closest stops.<br />\r\n<br />\r\nExperience the magic of Hong Kong’s cinematic legacy and immerse yourself in the glamour of the Avenue of Stars. Whether you’re a film buff or simply seeking a picturesque spot to enjoy the city’s beauty, this iconic promenade promises an unforgettable experience. Come and walk in the footsteps of legends—where the stars of the screen meet the stars above.', 'H00003_cover.jpg', 'active'),
('H00004', 'Ocean Park', 'Aberdeen, Hong Kong Island', 'Ocean Park Hong Kong is one of the most iconic and beloved attractions in the city, offering a perfect blend of thrilling rides, captivating animal exhibits, and breathtaking ocean views. Nestled on the southern side of Hong Kong Island, this world-class marine-themed park spans over 915,000 square meters and is divided into two main areas: The Waterfront and The Summit. These areas are connected by a scenic cable car ride and a funicular railway, both of which provide stunning panoramic views of the South China Sea and the lush green mountains surrounding the park.<br />\r\n<br />\r\nThe Waterfront is the park’s main entrance area and is home to a variety of family-friendly attractions. Here, you’ll find the Grand Aquarium, one of the largest aquariums in Asia, housing over 5,000 fish from 400 species. The aquarium features a massive viewing dome and a 13-meter-wide viewing panel, allowing visitors to get up close with mesmerizing marine life, including sharks, rays, and colorful tropical fish. Nearby, the Amazing Asian Animals exhibit showcases some of Asia’s most unique wildlife, such as giant pandas, red pandas, and Chinese alligators. The Panda Village is a must-visit, where you can observe the adorable giant pandas in a habitat designed to mimic their natural environment.<br />\r\n<br />\r\nFor those seeking a more interactive experience, the Whiskers Theatre offers daily shows featuring sea lions and seals, while the Symbio! show combines water, fire, and light effects to create a dazzling performance. The Waterfront also features the Old Hong Kong street, a nostalgic recreation of the city’s streets from the 1950s to 1970s, complete with traditional shops, street food, and vintage decorations. It’s a great spot to take a break and immerse yourself in the city’s rich cultural heritage.<br />\r\n<br />\r\nThe Summit, located on the higher ground of the park, is where the adrenaline-pumping rides and attractions are concentrated. The Hair Raiser, a floorless roller coaster, is a favorite among thrill-seekers, offering heart-stopping drops and loops with stunning ocean views. The Abyss Turbo Drop is another exhilarating ride that plunges riders from a height of 62 meters at high speed. For a more relaxed experience, the Ferris wheel at The Summit provides a gentle ride with unparalleled views of the park and the surrounding seascape.<br />\r\n<br />\r\nAnimal lovers will be delighted by the South Pole Spectacular and the North Pole Encounter, two exhibits that bring you face-to-face with penguins, walruses, and Arctic foxes. The South Pole Spectacular features a massive indoor habitat for king and gentoo penguins, complete with a snow-covered landscape and a viewing tunnel that allows you to watch the penguins swim gracefully underwater. The North Pole Encounter, on the other hand, is home to playful Pacific walruses and Arctic foxes, offering a glimpse into the lives of these fascinating creatures.<br />\r\n<br />\r\nOne of the park’s most unique attractions is the Ocean Express, a funicular railway that transports visitors between The Waterfront and The Summit in just a few minutes. The train is designed to mimic a submarine, with porthole-style windows and special effects that create the illusion of diving underwater. It’s a fun and convenient way to travel between the two areas while enjoying a themed experience.<br />\r\n<br />\r\nOcean Park also places a strong emphasis on conservation and education. The park is actively involved in various wildlife conservation projects, including the protection of endangered species such as giant pandas, sea turtles, and sharks. The Hong Kong Marine Life Stranding and Education Centre, located within the park, is dedicated to rescuing and rehabilitating stranded marine animals, as well as educating the public about marine conservation. Throughout the park, you’ll find informative exhibits and interactive displays that highlight the importance of protecting our oceans and the creatures that inhabit them.<br />\r\n<br />\r\nDining options at Ocean Park are diverse, ranging from casual eateries to themed restaurants. The Neptune’s Restaurant, located next to the Grand Aquarium, offers a unique dining experience with floor-to-ceiling aquarium views, allowing you to enjoy your meal while surrounded by marine life. For a quick bite, there are numerous food stalls and kiosks serving everything from traditional Hong Kong street food to international favorites.<br />\r\n<br />\r\nShopping enthusiasts will find plenty to explore at the park’s various gift shops, which offer a wide range of souvenirs, including plush toys, clothing, and accessories featuring the park’s mascots and marine animals. The Ocean Park Official Shop is the largest and most comprehensive, offering exclusive merchandise that you won’t find anywhere else.<br />\r\n<br />\r\nOcean Park Hong Kong is more than just an amusement park; it’s a destination that combines entertainment, education, and conservation in a way that appeals to visitors of all ages. Whether you’re seeking thrilling rides, close encounters with exotic animals, or simply a day of fun and relaxation by the sea, Ocean Park has something for everyone. Its stunning', 'H00004_cover.jpg', 'active'),
('H00005', 'Ngong Ping 360', 'Lantau Island', 'Ngong Ping 360 is one of Hong Kongs most iconic and breathtaking attractions, offering visitors a unique and unforgettable experience that combines natural beauty, cultural heritage, and modern engineering. Located on Lantau Island, this world-class cable car ride and cultural village provide a perfect blend of adventure, relaxation, and exploration for travelers of all ages.<br />\r\n<br />\r\nThe journey begins at the Tung Chung Cable Car Terminal, where you board the Ngong Ping 360 cable car. As you ascend, you are immediately treated to panoramic views of the lush green landscapes of Lantau Island, the sparkling waters of the South China Sea, and the majestic peaks of the surrounding mountains. The 25-minute ride is a feast for the senses, offering a birds-eye view of Hong Kongs natural beauty that is rarely seen from the ground. On a clear day, you can even catch a glimpse of the Hong Kong International Airport and the iconic Tian Tan Buddha statue in the distance.<br />\r\n<br />\r\nThe cable car ride itself is an engineering marvel, spanning 5.7 kilometers and reaching heights of up to 580 meters above sea level. You can choose between the standard cabin or the Crystal Cabin, which features a glass bottom for an even more thrilling experience. As you glide smoothly through the air, youll feel a sense of tranquility and awe, making it a perfect way to escape the hustle and bustle of the city.<br />\r\n<br />\r\nUpon arriving at Ngong Ping Village, you are greeted by a charming cultural and entertainment hub designed to reflect the traditional architecture and heritage of the region. The village is a gateway to several key attractions, including the Tian Tan Buddha, Po Lin Monastery, and the Wisdom Path. Stroll through the villages cobblestone streets, where youll find a variety of shops, restaurants, and interactive exhibits that showcase the rich history and culture of Lantau Island.<br />\r\n<br />\r\nOne of the highlights of Ngong Ping 360 is the Tian Tan Buddha, also known as the Big Buddha. This colossal bronze statue stands at 34 meters tall and is one of the largest seated Buddha statues in the world. To reach the statue, youll need to climb 268 steps, but the effort is well worth it. At the top, youll be rewarded with stunning views of the surrounding mountains and the South China Sea. The serene atmosphere and spiritual significance of the site make it a must-visit for anyone seeking a moment of reflection and peace.<br />\r\n<br />\r\nAdjacent to the Big Buddha is the Po Lin Monastery, a sacred Buddhist site that has been a place of worship and pilgrimage for over a century. The monasterys ornate architecture, intricate carvings, and beautiful gardens provide a glimpse into the spiritual heart of Hong Kong. Inside, you can admire the grand Hall of the Ten Thousand Buddhas, which houses a collection of precious Buddhist relics and artifacts. The monastery also offers vegetarian meals prepared by the resident monks, providing a unique opportunity to savor traditional Buddhist cuisine.<br />\r\n<br />\r\nFor those interested in exploring further, the Wisdom Path is a short walk from the village. This outdoor attraction features a series of 38 wooden steles arranged in a figure-eight pattern, symbolizing infinity. Each stele is inscribed with verses from the Heart Sutra, one of the most well-known Buddhist scriptures. The path is a peaceful and contemplative space, perfect for meditation and quiet reflection.<br />\r\n<br />\r\nNgong Ping 360 also offers a range of interactive and educational experiences. The Ngong Ping Tea House provides an opportunity to learn about the art of Chinese tea-making and enjoy a traditional tea ceremony. The Motion 360 theater offers a 3D cinematic experience that takes you on a virtual journey through the history and culture of Lantau Island. Additionally, the VR 360 Experience allows you to immerse yourself in a virtual reality adventure, exploring the islands natural wonders and cultural landmarks in a whole new way.<br />\r\n<br />\r\nFor families and thrill-seekers, the Ngong Ping Adventureland is a fun-filled area with activities such as archery, a climbing wall, and a mini-golf course. Its a great place for kids to burn off some energy while parents relax and enjoy the scenic surroundings.<br />\r\n<br />\r\nAs the day comes to an end, dont miss the chance to witness the stunning sunset over Lantau Island. The changing colors of the sky, combined with the tranquil atmosphere of Ngong Ping, create a magical and unforgettable experience. Whether youre a nature lover, a history enthusiast, or simply looking for a unique adventure, Ngong Ping 360 offers something for everyone.<br />\r\n<br />\r\nIn summary, Ngong Ping 360 is more than just a cable car ride; its a journey into the heart of Hong Kongs natural and cultural heritage. From the awe-inspiring views of the cable car to the spiritual serenity of the Big Buddha and Po Lin Monastery, every moment spent here is a testament to the beauty and diversity of Lantau Island. Whether youre visiting for a day or just a few hours, Ngong Ping 360 promises an', 'H00005_cover.jpg', 'active'),
('H00006', 'Wong Tai Sin Temple', 'Wong Tai Sin, Kowloon', 'Nestled in the bustling heart of Kowloon, Wong Tai Sin Temple stands as a serene oasis of spirituality and tradition. This iconic Taoist temple, dedicated to the Great Immortal Wong Tai Sin, is renowned for its striking architecture, vibrant colors, and deep cultural significance. Located in the Wong Tai Sin District, the temple is not only a place of worship but also a symbol of Hong Kong’s rich heritage, drawing millions of visitors each year who seek blessings, guidance, and a glimpse into the city’s spiritual soul.<br />\r\n<br />\r\nThe temple complex is home to several must-see attractions. The Main Altar, with its intricate carvings and golden roof, is the spiritual centerpiece where devotees offer incense and prayers. The Good Wish Garden, a tranquil retreat within the temple grounds, features traditional Chinese pavilions, koi ponds, and lush greenery, perfect for quiet reflection. Another highlight is the Three Saints Hall, which honors Lü Dongbin, Guan Yin, and Confucius, showcasing the harmonious blend of Taoist, Buddhist, and Confucian beliefs under one roof.<br />\r\n<br />\r\nVisitors to Wong Tai Sin Temple can engage in a variety of enriching activities. Participate in the ancient practice of kau cim, or fortune-telling, where you shake a bamboo cylinder to receive a divination stick and have your fortune interpreted by a temple seer. Join a guided tour to learn about the temple’s history, architecture, and rituals, or simply wander the grounds to soak in the peaceful ambiance. During major festivals like Chinese New Year or the birthday of Wong Tai Sin, the temple comes alive with vibrant celebrations, lion dances, and traditional performances.<br />\r\n<br />\r\nThe temple is open year-round, but the best time to visit is during the cooler months from October to March, when the weather is pleasant for exploring. Entry to the temple is free, though donations are appreciated. To avoid crowds, arrive early in the morning or late afternoon. The temple is easily accessible via the MTR Wong Tai Sin Station, just a short walk away. Comfortable footwear is recommended, as you’ll be walking on uneven surfaces.<br />\r\n<br />\r\nWong Tai Sin Temple is more than just a religious site—it’s a living testament to Hong Kong’s cultural and spiritual identity. Whether you’re seeking blessings, cultural insights, or a moment of tranquility amidst the city’s chaos, this temple offers an unforgettable experience. Come and discover the magic of Wong Tai Sin Temple, where tradition and modernity coexist in perfect harmony.', 'H00006_cover.jpg', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `model`
--

CREATE TABLE `model` (
  `ModelID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ModelName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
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
  `ModelAnchorID` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ModelID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Status` enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Latitude` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `Longitude` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `Altitude` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model_anchor`
--

INSERT INTO `model_anchor` (`ModelAnchorID`, `ModelID`, `Status`, `Latitude`, `Longitude`, `Altitude`) VALUES
('MA00001', 'M00001', 'active', '22.3030900601675', '114.17527105023801', '1'),
('MA00002', 'M00001', 'active', '22.3030900601675', '114.17527105023801', '1'),
('MA00003', 'M00002', 'active', '22.27013117756885', '114.188617722381', '1'),
('MA00004', 'M00002', 'active', '22.390793979100643', '114.19849634931023', '1'),
('MA00005', 'M00002', 'active', '22.390793979100643', '114.19849634931023', '1');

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
('V00012', 'U00001', 'MA00004', '2025-01-23', '18:00');

--
-- Indexes for dumped tables
--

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
  ADD KEY `fk_model` (`ModelID`);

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
