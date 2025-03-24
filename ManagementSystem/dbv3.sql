-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: db:3306
-- Generation Time: Mar 23, 2025 at 10:44 AM
-- Server version: 9.1.0
-- PHP Version: 8.2.8

SET
SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET
time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fyp2024`
--
CREATE
DATABASE IF NOT EXISTS `fyp2024` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE
`fyp2024`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin`
(
    `AdminID`  char(6)      NOT NULL,
    `UserName` varchar(100) NOT NULL,
    `Email`    varchar(100) NOT NULL,
    `Password` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`AdminID`, `UserName`, `Email`, `Password`)
VALUES ('A00001', 'Admin_1', 'admin1@example.com',
        '93+FUkd+4F69FuRGoh8QeiUqvLZV9j3DfU9IyplKUd2BPEZfnah496jP4p3rwQGojxg='),
       ('A00002', 'Admin_2', 'admin2@example.com',
        'MTdfmUG6FkLfOAj6YLST/dGq9fBUOimJhniHQFcMH3URzwk9bc/Zz1UBA4t/S7hVwPg=');

-- --------------------------------------------------------

--
-- Table structure for table `audio`
--

CREATE TABLE `audio`
(
    `AudioID`     char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Title`       varchar(255)                                             NOT NULL,
    `FileName`    varchar(255)                                             NOT NULL,
    `FileSize`    int                                                      NOT NULL,
    `Duration`    int                                                      NOT NULL,
    `UploadDate`  datetime                                                 NOT NULL,
    `Description` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `audio`
--

INSERT INTO `audio` (`AudioID`, `Title`, `FileName`, `FileSize`, `Duration`, `UploadDate`, `Description`)
VALUES ('A00001', 'Audio 1', 'A00001_Audio 1.mp3', 1970259, 62, '2025-01-29 08:57:55', 'This is Audio 1'),
       ('A00002', 'Audio 2', 'A00002_Audio 2.mp3', 733645, 42, '2025-01-29 08:58:09', 'This is Audio 2'),
       ('A00003', 'HongKongDisneyland', 'A00003_HongKongDisneyland.mp3', 985920, 123, '2025-03-23 10:29:52',
        'Audio for hotspot HongKongDisneyland'),
       ('A00004', 'VictoriaPeak', 'A00004_VictoriaPeak.mp3', 1053120, 132, '2025-03-23 10:30:47',
        'Audio for hotspot VictoriaPeak'),
       ('A00005', 'AvenueofStars', 'A00005_AvenueofStars.mp3', 952320, 119, '2025-03-23 10:31:18',
        'Audio for hotspot AvenueofStars'),
       ('A00006', 'OceanPark', 'A00006_OceanPark.mp3', 1078272, 135, '2025-03-23 10:31:33',
        'Audio for hotspot OceanPark'),
       ('A00007', 'NgongPing360', 'A00007_NgongPing360.mp3', 1042560, 130, '2025-03-23 10:32:20',
        'Audio for hotspot NgongPing360'),
       ('A00008', 'WongTaiSinTemple', 'A00008_WongTaiSinTemple.mp3', 1301184, 163, '2025-03-23 10:32:36',
        'Audio for hotspot WongTaiSinTemple'),
       ('A00009', 'JumboKingdom', 'A00009_JumboKingdom.mp3', 1043136, 130, '2025-03-23 10:32:49',
        'Audio for hotspot JumboKingdom'),
       ('A00010', 'ShatinIVE', 'A00010_ShatinIVE.mp3', 964800, 121, '2025-03-23 10:32:59',
        'Audio for hotspot ShatinIVE');

-- --------------------------------------------------------

--
-- Table structure for table `hot_spot`
--

CREATE TABLE `hot_spot`
(
    `HotSpotID`   char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci        NOT NULL,
    `Name`        varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci    NOT NULL,
    `Description` varchar(10000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `CoverImage`  varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci   NOT NULL,
    `Status`      enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `latitude`    varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci   NOT NULL,
    `longitude`   varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci   NOT NULL,
    `altitude`    varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci   NOT NULL,
    `Scope`       varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci   NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hot_spot`
--

INSERT INTO `hot_spot` (`HotSpotID`, `Name`, `Description`, `CoverImage`, `Status`, `latitude`, `longitude`, `altitude`,
                        `Scope`)
VALUES ('H00001', 'Hong Kong Disneyland',
        'Nestled on Lantau Island, Hong Kong Disneyland is a magical escape that brings the enchantment of Disney to life in the heart of Asia. As the first Disney theme park in China, it holds a special place in the region’s cultural landscape, blending Disney’s timeless charm with unique Asian influences. Its iconic Sleeping Beauty Castle stands as a symbol of wonder, inviting visitors to step into a world where dreams come true. Whether you’re a Disney fan or a first-time visitor, the park offers an unforgettable experience for all ages.<br />\r\n<br />\r\nThree must-see attractions make Hong Kong Disneyland truly special. First, Mystic Point is a unique adventure where you can explore the mysterious manor of Lord Henry Mystic and his mischievous monkey, Albert. Second, the Iron Man Experience takes you on a thrilling ride through the streets of Hong Kong alongside Marvel’s Iron Man. Finally, don’t miss the dazzling “Disney in the Stars” fireworks show, which lights up the night sky above the castle, creating a magical finale to your day.<br />\r\n<br />\r\nBeyond the rides, the park offers a variety of activities to immerse yourself in the Disney magic. Meet beloved characters like Mickey Mouse and Elsa, enjoy live performances such as the “Festival of the Lion King,” and savor themed dining experiences that cater to every taste. Seasonal events like Halloween festivities and Christmas celebrations add an extra layer of excitement, making every visit unique.<br />\r\n<br />\r\nThe best time to visit is during the cooler months from October to March, when the weather is pleasant. Tickets start at around HK$639 for adults and HK$475 for children, with discounts available online. To avoid crowds, arrive early on weekdays and consider staying at one of the park’s themed hotels for a complete experience.<br />\r\n<br />\r\nHong Kong Disneyland is more than just a theme park—it’s a place where imagination takes flight and memories are made. Don’t miss the chance to experience the magic for yourself. Let your adventure begin where dreams come true!',
        'H00001_cover.jpg', 'active', '22.3129715', '114.0387016', '17', '100'),
       ('H00002', 'Victoria Peak',
        'Rising above the bustling city of Hong Kong, Victoria Peak, or simply The Peak, offers a breathtaking escape with its panoramic views and rich history. Located on the western half of Hong Kong Island, this iconic destination has been a symbol of prestige and natural beauty since the colonial era. Standing at 552 meters above sea level, it is the highest point on the island, offering unparalleled vistas of the city’s skyline, Victoria Harbour, and the surrounding lush greenery. A visit to The Peak is a journey into the heart of Hong Kong’s charm.<br />\r\n<br />\r\nThe Peak is home to several must-see attractions. Start at Sky Terrace 428, the highest viewing platform in Hong Kong, where you can take in 360-degree views of the city. Next, visit Madame Tussauds Hong Kong, a world-famous wax museum featuring lifelike figures of celebrities and historical icons. Finally, explore the Peak Circle Walk, a scenic trail that loops around the summit, offering serene spots to admire the natural beauty and cityscape.<br />\r\n<br />\r\nVisitors can enjoy a variety of activities at Victoria Peak. Take the historic Peak Tram, one of the world’s oldest funicular railways, for a thrilling ride up the steep slopes. For nature lovers, the leisurely Lugard Road hike provides stunning views and a peaceful retreat. Alternatively, indulge in fine dining at the Peak Tower’s restaurants while soaking in the sunset over the harbor.<br />\r\n<br />\r\nThe best time to visit is during autumn or spring when the weather is mild and the skies are clear. The Peak is accessible year-round, and while Sky Terrace 428 has an entry fee, many areas are free to explore. To avoid crowds, arrive early in the morning or late afternoon. The Peak Tram is the most convenient way to reach the summit, but buses and taxis are also available.<br />\r\n<br />\r\nVictoria Peak is a must-visit destination that captures the essence of Hong Kong’s beauty and energy. Whether you’re a nature enthusiast, history buff, or photography lover, The Peak promises an unforgettable experience. Don’t miss the chance to see the city from its most spectacular vantage point—Hong Kong awaits you at the top!',
        'H00002_cover.jpg', 'active', '22.2759027', '114.1352323', '15', '100'),
       ('H00003', 'Avenue of Stars',
        'Nestled along the stunning Victoria Harbour, the Avenue of Stars in Hong Kong is a glittering tribute to the city’s vibrant film industry and cultural heritage. Located in Tsim Sha Tsui, this iconic promenade pays homage to legendary stars like Bruce Lee and Jackie Chan, offering visitors a chance to stroll through Hong Kong’s cinematic history while enjoying breathtaking views of the skyline. It’s a must-visit destination for movie buffs and travelers alike.<br />\r\n<br />\r\nThe Avenue of Stars boasts several must-see attractions. The Bruce Lee statue is a highlight, capturing the martial arts legend in a dynamic pose. The handprint plaques of famous actors and directors line the walkway, allowing visitors to “touch the stars.” Don’t miss the Symphony of Lights show, a dazzling multimedia display that illuminates the harbor every evening, transforming the skyline into a canvas of light and color.<br />\r\n<br />\r\nVisitors can enjoy a variety of activities here. Take a leisurely walk along the waterfront, snap photos with the celebrity statues, or join a guided tour to learn about Hong Kong’s film history. The nearby Hong Kong Museum of Art and K11 Musea shopping mall offer additional cultural and retail experiences. In the evenings, the promenade comes alive with street performers and local vendors, creating a lively atmosphere.<br />\r\n<br />\r\nThe Avenue of Stars is open year-round and free to visit. The best time to go is during the cooler months from October to March, or in the evening to catch the Symphony of Lights. Easily accessible by MTR, ferry, or bus, it’s a convenient stop on any Hong Kong itinerary. Wear comfortable shoes and bring a camera to capture the unforgettable views.<br />\r\n<br />\r\nDon’t miss the chance to walk in the footsteps of legends and experience the magic of Hong Kong’s cinematic legacy. Whether you’re a film enthusiast or simply seeking a picturesque spot to unwind, the Avenue of Stars promises an unforgettable journey. Let the stars guide your way!',
        'H00003_cover.jpg', 'active', '22.2930095', '114.1715768', '17.65', '100'),
       ('H00004', 'Ocean Park',
        'Nestled on the southern side of Hong Kong Island, Ocean Park is a world-renowned marine-themed amusement park that combines thrilling rides, fascinating animal exhibits, and breathtaking ocean views. Since its opening in 1977, it has become an iconic destination, blending entertainment, education, and conservation. Its unique location, perched between lush mountains and the sparkling South China Sea, offers visitors an unforgettable experience that showcases the beauty of nature and the excitement of modern attractions.<br />\r\n<br />\r\nAmong the park’s must-see spots is the Grand Aquarium, home to over 5,000 fish and a stunning underwater tunnel that immerses you in marine life. The Summit, accessible via the iconic cable car or Ocean Express funicular, offers panoramic views of the sea and thrilling rides like the Hair Raiser roller coaster. Another highlight is the Giant Panda Adventure, where you can observe adorable giant pandas and red pandas in a habitat designed to mimic their natural environment.<br />\r\n<br />\r\nOcean Park is packed with activities for all ages. Thrill-seekers can enjoy adrenaline-pumping rides, while families can explore interactive exhibits like the Polar Adventure, featuring penguins and walruses. Animal lovers can attend educational shows and feeding sessions, and the park also hosts seasonal events like Halloween celebrations and light festivals. Don’t miss the chance to ride the cable car, which offers stunning views of the coastline and mountains.<br />\r\n<br />\r\nThe best time to visit is during weekdays or off-peak seasons to avoid crowds. The park is open year-round, with extended hours during holidays. Entry fees are approximately HK$498 for adults and HK$249 for children, with discounts available online. To get there, take the MTR to Ocean Park Station, or use the park’s shuttle buses from various locations in Hong Kong.<br />\r\n<br />\r\nOcean Park is more than just an amusement park—it’s an adventure that connects you with nature, wildlife, and culture. Whether you’re seeking thrills, family fun, or a deeper appreciation for marine conservation, this iconic destination promises an unforgettable experience. Don’t miss the chance to create memories that will last a lifetime!',
        'H00004_cover.jpg', 'active', '22.2393915', '114.1665905', '16', '100'),
       ('H00005', 'Ngong Ping 360',
        'Soaring above the lush green hills of Lantau Island, Ngong Ping 360 offers a breathtaking journey through Hong Kong’s natural and cultural wonders. This iconic cable car experience connects Tung Chung to the serene Ngong Ping Village, providing panoramic views of the South China Sea, Tian Tan Buddha, and the surrounding mountains. A symbol of harmony between nature and spirituality, Ngong Ping 360 is a must-visit destination for anyone seeking to explore Hong Kong’s rich heritage and stunning landscapes.  <br />\r\n<br />\r\nAt the heart of Ngong Ping lies the majestic Tian Tan Buddha, a 34-meter-tall bronze statue that radiates tranquility and grandeur. Nearby, the Po Lin Monastery offers a glimpse into Buddhist traditions with its ornate architecture and peaceful atmosphere. Don’t miss the Wisdom Path, a serene trail featuring 38 towering wooden pillars inscribed with verses from the Heart Sutra, creating a meditative and visually striking experience.  <br />\r\n<br />\r\nVisitors can immerse themselves in a variety of activities, from hiking the scenic Lantau Trail to joining guided tours that delve into the area’s history and culture. The Ngong Ping Village hosts vibrant cultural performances and interactive exhibits, while the cable car ride itself is an unforgettable experience, offering glass-bottomed cabins for thrill-seekers and standard cabins for those who prefer a gentler journey.  <br />\r\n<br />\r\nThe best time to visit Ngong Ping 360 is during the cooler months from October to March, when the weather is pleasant for outdoor exploration. Tickets for the cable car start at HKD 235 for a standard round-trip, with discounts available for children and seniors. Arrive early to avoid crowds and consider booking online to save time.  <br />\r\n<br />\r\nNgong Ping 360 is more than just a destination—it’s an adventure that connects you to the soul of Hong Kong. Whether you’re marveling at the Tian Tan Buddha, soaking in the views from the cable car, or simply enjoying the village’s charm, this experience promises memories that will last a lifetime. Don’t miss the chance to elevate your journey—literally and figuratively.',
        'H00005_cover.jpg', 'active', '22.271331', '113.8989441', '14', '100'),
       ('H00006', 'Wong Tai Sin Temple',
        'Nestled amidst the bustling cityscape of Hong Kong, the Wong Tai Sin Temple stands as a beacon of tranquility and spiritual solace. Located in the Kowloon district, this iconic temple is a testament to the citys rich cultural heritage and religious diversity. Known for its stunning architecture and the belief that every prayer gets answered here, the temple is a must-visit for anyone seeking to experience the spiritual side of Hong Kong.<br /><br />\r\n<br /><br />\r\nThe Wong Tai Sin Temple is home to several key attractions that captivate visitors with their beauty and significance. The first is the main altar, dedicated to Wong Tai Sin, a Taoist deity known for his healing powers. The altar is a vibrant spectacle of intricate carvings and colorful murals. The second must-see spot is the Good Wish Garden, a serene space filled with bonsai trees, babbling brooks, and traditional Chinese pavilions. Lastly, dont miss the Nine Dragon Wall, a replica of the famous wall in Beijing, adorned with beautifully painted dragons that symbolize power and good fortune in Chinese culture.<br /<br />\r\n<br /><br />\r\nVisiting the Wong Tai Sin Temple is not just about sightseeing, its about immersing yourself in a unique cultural experience. Participate in the age-old tradition of Kau Cim, where you shake a bamboo cylinder until a stick (each with a unique number) falls out. This stick is then exchanged for a piece of paper bearing the same number, which contains a fortune. During the Lunar New Year, the temple hosts vibrant celebrations filled with lion dances, dragon parades, and fireworks. For a deeper understanding of the temples history and significance, guided tours are available.<br /><br />\r\n<br /><br />\r\nThe best time to visit the Wong Tai Sin Temple is during the early morning hours when the temple is less crowded, and you can enjoy the serene ambiance. The temple is open all year round from 7:00 AM to 5:30 PM, and entry is free. However, donations are appreciated. As a sign of respect, visitors are advised to dress modestly. Also, while photography is allowed in most areas, there are certain sections where its prohibited, so keep an eye out for signs.<br /><br />\r\n<br /><br />\r\nVisiting the Wong Tai Sin Temple is a journey into the heart of Hong Kongs spiritual and cultural heritage. Its a place where you can find peace amidst the citys hustle and bustle, seek blessings, and gain insights into the rich tapestry of Chinese traditions. So, whether youre a spiritual seeker, a culture enthusiast, or a traveler looking for unique experiences, the Wong Tai Sin Temple awaits you with its timeless charm and divine tranquility. Remember, in the sacred halls of Wong Tai Sin, every prayer under the sun gets an answer.',
        'H00006_cover.jpg', 'active', '22.3419685', '114.1913873', '17', '100'),
       ('H00007', 'Jumbo Kingdom',
        'Floating majestically in the waters of Aberdeen Harbor, Jumbo Kingdom is a legendary floating restaurant and cultural icon that has captivated visitors since 1976. Known as the World’s Largest Floating Restaurant, this architectural marvel is a symbol of Hong Kong’s unique blend of tradition and modernity. Its striking design, inspired by ancient Chinese palaces, and its prime location make it a must-visit destination for travelers seeking an unforgettable experience.  <br />\r\n<br />\r\nThe heart of Jumbo Kingdom is the iconic Jumbo Floating Restaurant, a lavish dining venue adorned with intricate carvings, vibrant decor, and panoramic harbor views. Don’t miss the Tai Pak Floating Restaurant, another gem offering a more intimate dining experience with fresh seafood and traditional Cantonese dishes. For a touch of history, explore the Cultural Gallery, which showcases Chinese art and artifacts, giving visitors a glimpse into Hong Kong’s rich heritage.  <br />\r\n<br />\r\nBeyond dining, Jumbo Kingdom offers a range of activities to immerse yourself in its charm. Take a leisurely sampan ride around the harbor to admire the restaurant’s grandeur from the water. Join a guided tour to learn about its fascinating history and architectural details. In the evenings, enjoy cultural performances, including traditional Chinese music and lion dances, which bring the vibrant spirit of Hong Kong to life.  <br />\r\n<br />\r\nThe best time to visit Jumbo Kingdom is during the cooler months from October to March, when the weather is pleasant for outdoor activities. Entry to the restaurant is free, but dining reservations are recommended, especially during weekends and holidays. To get there, take a short ferry ride from Aberdeen Promenade or Central Pier, or hop on a sampan for a more authentic experience.  <br />\r\n<br />\r\nJumbo Kingdom is not just a restaurant; it’s a cultural landmark that offers a unique blend of history, cuisine, and entertainment. Whether you’re a food lover, a history enthusiast, or simply seeking a one-of-a-kind experience, Jumbo Kingdom promises to leave you with memories as vast as the ocean it floats on. Don’t miss the chance to dine on water and step into Hong Kong’s legendary charm!',
        'H00007_co.jpg', 'active', '22.2434774', '114.1591441', '17', '100'),
       ('H00008', 'Shatin IVE',
        'Nestled in the bustling district of Sha Tin in Hong Kong, the Sha Tin Institute of Vocational Education (IVE) stands as a modern beacon of innovation and learning. Located along the scenic Shing Mun River, this iconic institution is not just an educational hub but also a symbol of Hong Kongs commitment to vocational training and technological advancement. Its striking architecture and vibrant campus life make it a unique stop for visitors exploring the area.<br />\r\n<br />\r\nOne of the must-see spots at Sha Tin IVE is its state-of-the-art Innovation and Technology Centre, where cutting-edge research and creative projects come to life. The campus’s lush green spaces, including the serene riverside promenade, offer a peaceful retreat from the city’s hustle. Don’t miss the impressive Library and Learning Commons, a haven for knowledge seekers with its vast collection and modern facilities.<br />\r\n<br />\r\nVisitors can enjoy a leisurely stroll along the Shing Mun River, which runs adjacent to the campus, or participate in one of the many cultural and educational events hosted by the institute. Guided tours are available to explore the campus’s innovative facilities, and interactive workshops often provide hands-on experiences in technology and design. For those interested in local culture, the nearby Sha Tin Heritage Museum is just a short walk away.<br />\r\n<br />\r\nThe best time to visit Sha Tin IVE is during the cooler months from October to March when the weather is pleasant for outdoor activities. Entry to the campus is free, and it’s easily accessible via the MTR Sha Tin Station, with a short walk or bus ride to the institute. Wear comfortable shoes, as the campus is expansive and best explored on foot.<br />\r\n<br />\r\nSha Tin IVE is more than just an educational institution; it’s a gateway to innovation and inspiration. Whether you’re a tech enthusiast, a student, or simply curious, this vibrant campus offers a glimpse into Hong Kong’s future. Come and discover the creativity and energy that define Sha Tin IVE—where learning meets exploration.',
        'H00008_IVE.jpg', 'active', '22.390263', '114.198219', '17', '85');

-- --------------------------------------------------------

--
-- Table structure for table `model`
--

CREATE TABLE `model`
(
    `ModelID`             char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci     NOT NULL,
    `ModelName`           varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `ModelFileName`       varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
    `ModelFileNameForIos` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci  DEFAULT NULL,
    `PreviewImgName`      varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
    `description`         varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
    `Status`              enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model`
--

INSERT INTO `model` (`ModelID`, `ModelName`, `ModelFileName`, `ModelFileNameForIos`, `PreviewImgName`, `description`,
                     `Status`)
VALUES ('M00001', 'Balloon', 'M00001_Balloon.glb', 'M00001_Balloon.dae', 'M00001_Balloon.png',
        'Colorful inflatable balloon with string and shiny surface.', 'active'),
       ('M00002', 'AeroBoat', 'M00002_AeroBoat.glb', 'M00002_AeroBoat.dae', 'M00002_AeroBoat.png',
        'Sleek futuristic boat with aerodynamic design and advanced features.', 'active'),
       ('M00003', 'test001', 'M00003_test001.glb', 'M00003_test001.dae', 'M00003_test001.png', 'This is testing',
        'deleted'),
       ('M00004', 'Jumbo Kingdom(Night)', 'jumbo_ship_night.glb', 'jumbo_ship_night.scn', 'JumboFloatingRestaurant.png',
        'Rediscover the Jumbo Kingdom at night !', 'active'),
       ('M00005', 'Jumbo Kingdom(Day)', 'jumbo_ship_day.glb', 'jumbo_ship_day.dae', 'JumboFloatingRestaurant.jpg',
        'Jumbo Kingdom in daytimes.', 'active'),
       ('M00006', 'Star Ferry', 'M00006_Star Ferry.glb', 'M00006_Star Ferry.dae', 'M00006_Star Ferry.png',
        'Iconic green and white ferry with double decks.', 'active'),
       ('M00007', 'Neon Sign', 'M00007_Neon Sign.glb', 'M00007_Neon Sign.dae', 'M00007_Neon Sign.png',
        'Colorful glowing 3D neon sign design.', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `model_anchor`
--

CREATE TABLE `model_anchor`
(
    `ModelAnchorID` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci     NOT NULL,
    `ModelID`       char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci     NOT NULL,
    `HotSpotID`     char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci     NOT NULL,
    `AudioID`       char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
    `Status`        enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Latitude`      varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Longitude`     varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Altitude`      varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Tilt`          varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Roll`          varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Scale`         varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model_anchor`
--

INSERT INTO `model_anchor` (`ModelAnchorID`, `ModelID`, `HotSpotID`, `AudioID`, `Status`, `Latitude`, `Longitude`,
                            `Altitude`, `Tilt`, `Roll`, `Scale`)
VALUES ('MA00001', 'M00002', 'H00001', 'A00002', 'active', '22.313910', '114.045237', '93.0', '270', '90', '11'),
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

CREATE TABLE `user`
(
    `UserID`   char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci     NOT NULL,
    `UserName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Email`    varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `Password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
    `JoinDate` date                                                         NOT NULL,
    `Status`   enum('active','deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`UserID`, `UserName`, `Email`, `Password`, `JoinDate`, `Status`)
VALUES ('U00001', 'User1', 'user1@example.com', '123456', '2025-01-10', 'active'),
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

CREATE TABLE `user_visit_history`
(
    `RecordID`      char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci     NOT NULL,
    `UserID`        char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci     NOT NULL,
    `ModelAnchorID` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci     NOT NULL,
    `VisitDate`     date                                                         NOT NULL,
    `VisitTime`     varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_visit_history`
--

INSERT INTO `user_visit_history` (`RecordID`, `UserID`, `ModelAnchorID`, `VisitDate`, `VisitTime`)
VALUES ('V00001', 'U00004', 'MA00002', '2025-01-06', '13:30'),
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
  ADD CONSTRAINT `fk_hotspotID` FOREIGN KEY (`HotSpotID`) REFERENCES `hot_spot` (`HotSpotID`) ON
DELETE
RESTRICT ON
UPDATE RESTRICT,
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
