-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: db:3306
-- Generation Time: Feb 20, 2025 at 08:39 AM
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
('A00001', 'Admin_1', 'admin1@example.com', '7xpjMklzTV+VQteWdLtKcXXf7kt5EO+jK54JpkikZyR4P1JkBsi1okHxfvlNE0XpPzU=');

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
('A00001', 'Audio 1', 'A00001_Audio 1.mp3', 1970259, 62, '2025-01-29 08:57:55', 'This is Audio 1\r\n'),
('A00002', 'Audio 2', 'A00002_Audio 2.mp3', 733645, 42, '2025-01-29 08:58:09', 'This is Audio 2\r\n');

-- --------------------------------------------------------

--
-- Table structure for table `hot_spot`
--

CREATE TABLE `hot_spot` (
  `HotSpotID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Description` varchar(10000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `CoverImage` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Status` enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hot_spot`
--

INSERT INTO `hot_spot` (`HotSpotID`, `Name`, `Description`, `CoverImage`, `Status`) VALUES
('H00001', 'Hong Kong Disneyland', 'Immerse yourself in a world of magic and wonder at Hong Kong Disneyland, a place where dreams come true. Located on Lantau Island in Hong Kong, this iconic theme park is a fusion of traditional Disney magic and the unique cultural diversity of this vibrant city. As the first Disney park in China, it has become a beloved destination for both locals and international visitors, offering a unique blend of East meets West.<br /><br />\r\nHong Kong Disneyland is home to seven themed lands, each offering its unique attractions. The first must-see spot is Sleeping Beauty Castle, the parks iconic centerpiece, which is inspired by various European castles and fairy tales. Next, head to Adventureland, the largest area in the park, where you can embark on a thrilling jungle river cruise or explore Tarzans Treehouse. Lastly, dont miss Toy Story Land, where you can join Woody, Buzz, and their friends for some larger-than-life fun.<br /><br /><br />\r\n<br /><br /><br />\r\nTheres no shortage of activities and experiences to enjoy at Hong Kong Disneyland. You can meet and greet your favorite Disney characters, watch spectacular live shows and parades, or even participate in Jedi training at Tomorrowland. For those seeking a cultural experience, the park offers a unique Chinese New Year celebration, featuring traditional lion dances, special food offerings, and themed decorations. And of course, no visit to Disneyland would be complete without experiencing the enchanting fireworks display over Sleeping Beauty Castle.<br /><br /><br />\r\n<br /><br /><br />\r\nThe best time to visit Hong Kong Disneyland is during the weekdays and outside of school holidays to avoid large crowds. The park opens at 10:30 am and closes at 8:00 pm, but hours may vary depending on the season. Entry fees vary depending on age, with discounts available for children and seniors. Its recommended to purchase tickets online in advance to avoid long queues. As for travel tips, make sure to wear comfortable shoes as theres a lot of walking involved, and dont forget to download the Hong Kong Disneyland app for easy navigation and real-time updates on wait times.<br /><br /><br />\r\n<br /><br /><br />\r\nIn conclusion, a visit to Hong Kong Disneyland is more than just a day at a theme park; its a journey into a world of fantasy and adventure where every moment is filled with magic. Whether youre a Disney fan, a thrill-seeker, or simply looking for a fun-filled day with family or friends, Hong Kong Disneyland promises an unforgettable experience. So why wait? Step into the magic and let your dreams come true at Hong Kong Disneyland. After all, as Walt Disney himself said, Disneyland will never be completed. It will continue to grow as long as there is imagination left in the world.', 'H00001_3.jpg', 'active'),
('H00002', 'Victoria Peak', 'Victoria Peak, often simply referred to as The Peak, is one of Hong Kongs most iconic and must-visit destinations. Located on the western half of Hong Kong Island, this majestic mountain stands at 552 meters (1,811 feet) above sea level, offering breathtaking panoramic views of the citys skyline, Victoria Harbour, and the surrounding islands. It is not only a natural wonder but also a symbol of Hong Kongs vibrant energy and cosmopolitan charm.<br />\r\n<br />\r\nThe journey to Victoria Peak is an experience in itself. The most popular way to reach the summit is by taking the historic Peak Tram, which has been in operation since 1888. This funicular railway is one of the oldest and steepest in the world, providing a thrilling ride as it ascends through lush greenery and towering skyscrapers. The tram ride offers a unique perspective of Hong Kongs urban landscape, blending nature and modernity seamlessly. Alternatively, visitors can opt for a scenic hike, drive, or take a bus to reach the top.<br />\r\n<br />\r\nOnce at the summit, visitors are greeted by the Peak Tower, a striking architectural landmark that houses a variety of attractions, dining options, and shopping outlets. The towers unique wok-shaped design is inspired by the Chinese cooking utensil, symbolizing the fusion of tradition and innovation. Inside, youll find the Sky Terrace 428, the highest viewing platform in Hong Kong. Standing at 428 meters above sea level, it provides unparalleled 360-degree views of the city, harbor, and beyond. On a clear day, you can see as far as the New Territories and even parts of mainland China.<br />\r\n<br />\r\nThe Peak is not just about the views; it is also a hub of activity and entertainment. The Peak Galleria, located adjacent to the Peak Tower, offers a range of shops, restaurants, and cafes where visitors can relax and enjoy a meal while soaking in the stunning scenery. For those interested in history, the Peak Tram Historical Gallery provides fascinating insights into the trams century-old legacy and its role in shaping Hong Kongs development.<br />\r\n<br />\r\nNature enthusiasts will appreciate the lush surroundings of Victoria Peak. The Peak Circle Walk, also known as the Lugard Road and Harlech Road loop, is a leisurely 3.5-kilometer trail that encircles the summit. This scenic walk takes you through shaded pathways, offering glimpses of Hong Kongs diverse flora and fauna. Along the way, youll encounter several lookout points, each providing a different perspective of the city and its natural beauty. The trail is suitable for all fitness levels and is a great way to escape the hustle and bustle of urban life.<br />\r\n<br />\r\nVictoria Peak is also steeped in history. During the colonial era, it was a prestigious residential area for British expatriates, who sought refuge from the summer heat in its cooler climate. Many of the grand mansions and colonial-style buildings from that era still stand today, adding a touch of old-world charm to the area. The Peak also played a strategic role during World War II, serving as a lookout point for military operations.<br />\r\n<br />\r\nFor photography enthusiasts, Victoria Peak is a paradise. The interplay of light and shadow, especially during sunrise and sunset, creates a magical atmosphere that is perfect for capturing stunning images. The citys skyline, illuminated by millions of lights at night, is particularly mesmerizing and has been featured in countless postcards and travel magazines.<br />\r\n<br />\r\nIn addition to its natural and historical attractions, Victoria Peak hosts various events and festivals throughout the year. From seasonal celebrations to cultural performances, there is always something happening at The Peak that adds to its vibrant atmosphere.<br />\r\n<br />\r\nWhether youre a first-time visitor or a seasoned traveler, Victoria Peak offers something for everyone. Its combination of natural beauty, historical significance, and modern amenities makes it a quintessential Hong Kong experience. A visit to The Peak is not just about seeing the city from above; its about immersing yourself in the essence of Hong Kong and creating memories that will last a lifetime. So, when in Hong Kong, dont miss the chance to ascend to Victoria Peak and witness the city in all its glory.', 'H00002_cover.jpg', 'active'),
('H00003', 'Avenue of Stars', 'Nestled along the vibrant Victoria Harbour waterfront in Tsim Sha Tsui, Hong Kong, the Avenue of Stars is a tribute to the citys century-old cinematic history. This iconic promenade, inspired by the Hollywood Walk of Fame, is a testament to Hong Kongs reputation as the Hollywood of the East. Its a place where the glitz and glamour of the silver screen come alive, offering visitors a unique opportunity to immerse themselves in the world of Hong Kong cinema.<br />\r\n<br />\r\nThe Avenue of Stars is home to several key attractions that are a must-see for any visitor. The first is the collection of over 100 commemorative plaques embedded in the promenade, each bearing the handprints and autographs of Hong Kongs film legends such as Jackie Chan, Bruce Lee, and Jet Li. The second attraction is the life-sized statue of Bruce Lee, a beloved icon of Hong Kong cinema. This bronze statue is a popular spot for photo ops. Lastly, dont miss the spectacular Symphony of Lights show, a Guinness World Record holder for the Worlds Largest Permanent Light and Sound Show. This nightly spectacle involves more than 40 buildings on both sides of the harbour, creating a stunning visual performance that is best viewed from the Avenue of Stars.<br />\r\n<br />\r\nVisiting the Avenue of Stars is not just about sightseeing; its about experiencing the rich cinematic culture of Hong Kong. You can take a leisurely stroll along the promenade, soaking in the breathtaking views of Victoria Harbour and the Hong Kong skyline. You can also participate in the various cultural events held here, such as film festivals and live performances. For movie buffs, there are guided tours that delve into the history of Hong Kong cinema, offering fascinating insights into the lives and works of the stars commemorated here.<br />\r\n<br />\r\nThe Avenue of Stars is open to the public 24 hours a day, seven days a week, and entry is free. The best time to visit is in the evening when the Symphony of Lights show takes place. This show starts at 8 pm every night and lasts for about 15 minutes. As for travel tips, wear comfortable shoes as youll be doing a lot of walking. Also, bring a camera to capture the stunning views and memorable moments.<br />\r\n<br />\r\nIn conclusion, the Avenue of Stars is more than just a tourist attraction; its a celebration of Hong Kongs cinematic heritage. It offers a unique blend of culture, history, and entertainment, all set against the stunning backdrop of Victoria Harbour. So, whether youre a movie buff, a culture enthusiast, or simply a traveler looking for a unique experience, the Avenue of Stars is a must-visit destination on your Hong Kong itinerary. As the saying goes, In Hong Kong, every day is a premiere. So, come and experience the magic of Hong Kong cinema at the Avenue of Stars.', 'H00003_cover.jpg', 'active'),
('H00004', 'Ocean Park', 'Ocean Park Hong Kong is one of the most iconic and beloved attractions in the city, offering a perfect blend of thrilling rides, captivating animal exhibits, and breathtaking ocean views. Nestled on the southern side of Hong Kong Island, this world-class marine-themed park spans over 915,000 square meters and is divided into two main areas: The Waterfront and The Summit. These areas are connected by a scenic cable car ride and a funicular railway, both of which provide stunning panoramic views of the South China Sea and the lush green mountains surrounding the park.<br />\r\n<br />\r\nThe Waterfront is the park’s main entrance area and is home to a variety of family-friendly attractions. Here, you’ll find the Grand Aquarium, one of the largest aquariums in Asia, housing over 5,000 fish from 400 species. The aquarium features a massive viewing dome and a 13-meter-wide viewing panel, allowing visitors to get up close with mesmerizing marine life, including sharks, rays, and colorful tropical fish. Nearby, the Amazing Asian Animals exhibit showcases some of Asia’s most unique wildlife, such as giant pandas, red pandas, and Chinese alligators. The Panda Village is a must-visit, where you can observe the adorable giant pandas in a habitat designed to mimic their natural environment.<br />\r\n<br />\r\nFor those seeking a more interactive experience, the Whiskers Theatre offers daily shows featuring sea lions and seals, while the Symbio! show combines water, fire, and light effects to create a dazzling performance. The Waterfront also features the Old Hong Kong street, a nostalgic recreation of the city’s streets from the 1950s to 1970s, complete with traditional shops, street food, and vintage decorations. It’s a great spot to take a break and immerse yourself in the city’s rich cultural heritage.<br />\r\n<br />\r\nThe Summit, located on the higher ground of the park, is where the adrenaline-pumping rides and attractions are concentrated. The Hair Raiser, a floorless roller coaster, is a favorite among thrill-seekers, offering heart-stopping drops and loops with stunning ocean views. The Abyss Turbo Drop is another exhilarating ride that plunges riders from a height of 62 meters at high speed. For a more relaxed experience, the Ferris wheel at The Summit provides a gentle ride with unparalleled views of the park and the surrounding seascape.<br />\r\n<br />\r\nAnimal lovers will be delighted by the South Pole Spectacular and the North Pole Encounter, two exhibits that bring you face-to-face with penguins, walruses, and Arctic foxes. The South Pole Spectacular features a massive indoor habitat for king and gentoo penguins, complete with a snow-covered landscape and a viewing tunnel that allows you to watch the penguins swim gracefully underwater. The North Pole Encounter, on the other hand, is home to playful Pacific walruses and Arctic foxes, offering a glimpse into the lives of these fascinating creatures.<br />\r\n<br />\r\nOne of the park’s most unique attractions is the Ocean Express, a funicular railway that transports visitors between The Waterfront and The Summit in just a few minutes. The train is designed to mimic a submarine, with porthole-style windows and special effects that create the illusion of diving underwater. It’s a fun and convenient way to travel between the two areas while enjoying a themed experience.<br />\r\n<br />\r\nOcean Park also places a strong emphasis on conservation and education. The park is actively involved in various wildlife conservation projects, including the protection of endangered species such as giant pandas, sea turtles, and sharks. The Hong Kong Marine Life Stranding and Education Centre, located within the park, is dedicated to rescuing and rehabilitating stranded marine animals, as well as educating the public about marine conservation. Throughout the park, you’ll find informative exhibits and interactive displays that highlight the importance of protecting our oceans and the creatures that inhabit them.<br />\r\n<br />\r\nDining options at Ocean Park are diverse, ranging from casual eateries to themed restaurants. The Neptune’s Restaurant, located next to the Grand Aquarium, offers a unique dining experience with floor-to-ceiling aquarium views, allowing you to enjoy your meal while surrounded by marine life. For a quick bite, there are numerous food stalls and kiosks serving everything from traditional Hong Kong street food to international favorites.<br />\r\n<br />\r\nShopping enthusiasts will find plenty to explore at the park’s various gift shops, which offer a wide range of souvenirs, including plush toys, clothing, and accessories featuring the park’s mascots and marine animals. The Ocean Park Official Shop is the largest and most comprehensive, offering exclusive merchandise that you won’t find anywhere else.<br />\r\n<br />\r\nOcean Park Hong Kong is more than just an amusement park; it’s a destination that combines entertainment, education, and conservation in a way that appeals to visitors of all ages. Whether you’re seeking thrilling rides, close encounters with exotic animals, or simply a day of fun and relaxation by the sea, Ocean Park has something for everyone. Its stunning', 'H00004_cover.jpg', 'active'),
('H00005', 'Ngong Ping 360', 'Ngong Ping 360 is one of Hong Kongs most iconic and breathtaking attractions, offering visitors a unique and unforgettable experience that combines natural beauty, cultural heritage, and modern engineering. Located on Lantau Island, this world-class cable car ride and cultural village provide a perfect blend of adventure, relaxation, and exploration for travelers of all ages.<br />\r\n<br />\r\nThe journey begins at the Tung Chung Cable Car Terminal, where you board the Ngong Ping 360 cable car. As you ascend, you are immediately treated to panoramic views of the lush green landscapes of Lantau Island, the sparkling waters of the South China Sea, and the majestic peaks of the surrounding mountains. The 25-minute ride is a feast for the senses, offering a birds-eye view of Hong Kongs natural beauty that is rarely seen from the ground. On a clear day, you can even catch a glimpse of the Hong Kong International Airport and the iconic Tian Tan Buddha statue in the distance.<br />\r\n<br />\r\nThe cable car ride itself is an engineering marvel, spanning 5.7 kilometers and reaching heights of up to 580 meters above sea level. You can choose between the standard cabin or the Crystal Cabin, which features a glass bottom for an even more thrilling experience. As you glide smoothly through the air, youll feel a sense of tranquility and awe, making it a perfect way to escape the hustle and bustle of the city.<br />\r\n<br />\r\nUpon arriving at Ngong Ping Village, you are greeted by a charming cultural and entertainment hub designed to reflect the traditional architecture and heritage of the region. The village is a gateway to several key attractions, including the Tian Tan Buddha, Po Lin Monastery, and the Wisdom Path. Stroll through the villages cobblestone streets, where youll find a variety of shops, restaurants, and interactive exhibits that showcase the rich history and culture of Lantau Island.<br />\r\n<br />\r\nOne of the highlights of Ngong Ping 360 is the Tian Tan Buddha, also known as the Big Buddha. This colossal bronze statue stands at 34 meters tall and is one of the largest seated Buddha statues in the world. To reach the statue, youll need to climb 268 steps, but the effort is well worth it. At the top, youll be rewarded with stunning views of the surrounding mountains and the South China Sea. The serene atmosphere and spiritual significance of the site make it a must-visit for anyone seeking a moment of reflection and peace.<br />\r\n<br />\r\nAdjacent to the Big Buddha is the Po Lin Monastery, a sacred Buddhist site that has been a place of worship and pilgrimage for over a century. The monasterys ornate architecture, intricate carvings, and beautiful gardens provide a glimpse into the spiritual heart of Hong Kong. Inside, you can admire the grand Hall of the Ten Thousand Buddhas, which houses a collection of precious Buddhist relics and artifacts. The monastery also offers vegetarian meals prepared by the resident monks, providing a unique opportunity to savor traditional Buddhist cuisine.<br />\r\n<br />\r\nFor those interested in exploring further, the Wisdom Path is a short walk from the village. This outdoor attraction features a series of 38 wooden steles arranged in a figure-eight pattern, symbolizing infinity. Each stele is inscribed with verses from the Heart Sutra, one of the most well-known Buddhist scriptures. The path is a peaceful and contemplative space, perfect for meditation and quiet reflection.<br />\r\n<br />\r\nNgong Ping 360 also offers a range of interactive and educational experiences. The Ngong Ping Tea House provides an opportunity to learn about the art of Chinese tea-making and enjoy a traditional tea ceremony. The Motion 360 theater offers a 3D cinematic experience that takes you on a virtual journey through the history and culture of Lantau Island. Additionally, the VR 360 Experience allows you to immerse yourself in a virtual reality adventure, exploring the islands natural wonders and cultural landmarks in a whole new way.<br />\r\n<br />\r\nFor families and thrill-seekers, the Ngong Ping Adventureland is a fun-filled area with activities such as archery, a climbing wall, and a mini-golf course. Its a great place for kids to burn off some energy while parents relax and enjoy the scenic surroundings.<br />\r\n<br />\r\nAs the day comes to an end, dont miss the chance to witness the stunning sunset over Lantau Island. The changing colors of the sky, combined with the tranquil atmosphere of Ngong Ping, create a magical and unforgettable experience. Whether youre a nature lover, a history enthusiast, or simply looking for a unique adventure, Ngong Ping 360 offers something for everyone.<br />\r\n<br />\r\nIn summary, Ngong Ping 360 is more than just a cable car ride; its a journey into the heart of Hong Kongs natural and cultural heritage. From the awe-inspiring views of the cable car to the spiritual serenity of the Big Buddha and Po Lin Monastery, every moment spent here is a testament to the beauty and diversity of Lantau Island. Whether youre visiting for a day or just a few hours, Ngong Ping 360 promises an', 'H00005_cover.jpg', 'active'),
('H00006', 'Wong Tai Sin Temple', 'Nestled amidst the bustling cityscape of Hong Kong, the Wong Tai Sin Temple stands as a beacon of tranquility and spiritual solace. Located in the Kowloon district, this iconic temple is a testament to the citys rich cultural heritage and religious diversity. Known for its stunning architecture and the belief that every prayer gets answered here, the temple is a must-visit for anyone seeking to experience the spiritual side of Hong Kong.<br /><br />\r\n<br /><br />\r\nThe Wong Tai Sin Temple is home to several key attractions that captivate visitors with their beauty and significance. The first is the main altar, dedicated to Wong Tai Sin, a Taoist deity known for his healing powers. The altar is a vibrant spectacle of intricate carvings and colorful murals. The second must-see spot is the Good Wish Garden, a serene space filled with bonsai trees, babbling brooks, and traditional Chinese pavilions. Lastly, dont miss the Nine Dragon Wall, a replica of the famous wall in Beijing, adorned with beautifully painted dragons that symbolize power and good fortune in Chinese culture.<br /<br />\r\n<br /><br />\r\nVisiting the Wong Tai Sin Temple is not just about sightseeing, its about immersing yourself in a unique cultural experience. Participate in the age-old tradition of Kau Cim, where you shake a bamboo cylinder until a stick (each with a unique number) falls out. This stick is then exchanged for a piece of paper bearing the same number, which contains a fortune. During the Lunar New Year, the temple hosts vibrant celebrations filled with lion dances, dragon parades, and fireworks. For a deeper understanding of the temples history and significance, guided tours are available.<br /><br />\r\n<br /><br />\r\nThe best time to visit the Wong Tai Sin Temple is during the early morning hours when the temple is less crowded, and you can enjoy the serene ambiance. The temple is open all year round from 7:00 AM to 5:30 PM, and entry is free. However, donations are appreciated. As a sign of respect, visitors are advised to dress modestly. Also, while photography is allowed in most areas, there are certain sections where its prohibited, so keep an eye out for signs.<br /><br />\r\n<br /><br />\r\nVisiting the Wong Tai Sin Temple is a journey into the heart of Hong Kongs spiritual and cultural heritage. Its a place where you can find peace amidst the citys hustle and bustle, seek blessings, and gain insights into the rich tapestry of Chinese traditions. So, whether youre a spiritual seeker, a culture enthusiast, or a traveler looking for unique experiences, the Wong Tai Sin Temple awaits you with its timeless charm and divine tranquility. Remember, in the sacred halls of Wong Tai Sin, every prayer under the sun gets an answer.', 'H00006_cover.jpg', 'active'),
('H00007', 'Jumbo Kingdom', 'Jumbo Kingdom, an iconic floating restaurant in Hong Kong, is a culinary and cultural landmark that has captivated both locals and tourists since its opening in 1976. Nestled in the picturesque Aberdeen Harbour, this strikingly ornate vessel showcases traditional Chinese architecture, adorned with intricate carvings and vibrant decorations, offering a unique dining experience on water.\n\nWith a capacity to accommodate over 2,300 guests, Jumbo Kingdom serves a diverse array of Cantonese cuisine, celebrated for its exquisite dim sum, fresh seafood, and sumptuous banquets. The restaurant\'s opulent interior and outdoor terraces provide stunning views of the harbor, making it a perfect venue for special occasions or a leisurely meal.\n\nIn addition to its gastronomic offerings, Jumbo Kingdom is a testament to Hong Kong\'s rich maritime history and cultural heritage. Visitors can explore its vibrant surroundings, where traditional fishing boats and local markets create a lively ambiance. \n\nThough Jumbo Kingdom faced challenges and temporary closures in recent years, it remains a beloved symbol of Hong Kong\'s culinary landscape. A visit to this enchanting floating restaurant promises an unforgettable blend of tradition, taste, and stunning scenery, embodying the charm of this dynamic city.', 'H00006_cover.jpg', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `model`
--

CREATE TABLE `model` (
  `ModelID` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ModelName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ModelFileName` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `PreviewImgName` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `Description` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `Status` enum('active','deleted') COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model`
--

INSERT INTO `model` (`ModelID`, `ModelName`, `ModelFileName`, `PreviewImgName`, `Description`, `Status`) VALUES
('M00001', 'Balloon', 'M00001_Balloon.glb', 'M00001_Balloon.png', 'Colorful inflatable balloon with string and shiny surface.', 'active'),
('M00002', 'AeroBoat', 'M00002_AeroBoat.glb', 'M00002_AeroBoat.png', 'Sleek futuristic boat with aerodynamic design and advanced features.', 'active'),
('M00003', 'test001', 'M00003_test001.glb', 'M00003_test001.png', 'This is testing', 'deleted'),
('M00004', 'Jumbo Kingdom(Night)', 'jumbo_ship_night.glb', 'JumboFloatingRestaurant.jpg', 'Rediscover the Jumbo Kingdom at night !', 'active'),
('M00005', 'Jumbo Kingdom(Day)', 'jumbo_ship_day.glb', 'JumboFloatingRestaurant.jpg', 'Jumbo Kingdom in daytimes.', 'active'),
('M00006', 'Star Ferry', 'M00006_Star Ferry.glb', 'M00006_Star Ferry.png', 'Iconic green and white ferry with double decks.', 'active'),
('M00007', 'Neon Sign', 'M00007_Neon Sign.glb', 'M00007_Neon Sign.png', 'Colorful glowing 3D neon sign design.', 'active');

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
  `Latitude` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `Longitude` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `Altitude` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `Tilt` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `Roll` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `Scale` varchar(10) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model_anchor`
--

INSERT INTO `model_anchor` (`ModelAnchorID`, `ModelID`, `HotSpotID`, `AudioID`, `Status`, `Latitude`, `Longitude`, `Altitude`, `Tilt`, `Roll`, `Scale`) VALUES
('MA00001', 'M00001', 'H00001', 'A00002', 'active', '22.313910', '114.045267', '96.0', '270', '90', '11'),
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
