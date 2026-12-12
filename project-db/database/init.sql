CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    google_id VARCHAR(255) DEFAULT NULL UNIQUE
) ENGINE=InnoDB;


CREATE TABLE user_profiles (
    id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL UNIQUE,

    profile_picture VARCHAR(500) DEFAULT NULL,
    imagekit_file_id VARCHAR(255) DEFAULT NULL,

    bio TEXT DEFAULT NULL,
    university VARCHAR(200) DEFAULT NULL,
    course VARCHAR(150) DEFAULT NULL,
    year_of_study VARCHAR(30) DEFAULT NULL,

    interests JSON DEFAULT NULL,
    location VARCHAR(150) DEFAULT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_profiles_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);





-- Migration: activities, marketplace_listings, user_reviews, and user_profiles settings

-- 1. Activities Table
CREATE TABLE IF NOT EXISTS activities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    date VARCHAR(100) NOT NULL,
    location VARCHAR(255) NOT NULL,
    companions_count INT DEFAULT 0,
    status ENUM('Upcoming', 'Active', 'Completed') DEFAULT 'Active',
    role VARCHAR(100) DEFAULT 'Created by you',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_activities_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,
    INDEX idx_activities_user_id (user_id)
);

-- 2. Marketplace Listings Table
CREATE TABLE IF NOT EXISTS marketplace_listings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    service VARCHAR(100) DEFAULT 'Student Marketplace',
    category VARCHAR(100) NOT NULL,
    price VARCHAR(100) NOT NULL,
    status ENUM('Active', 'In Progress', 'Completed') DEFAULT 'Active',
    image VARCHAR(500) DEFAULT NULL,
    link VARCHAR(255) DEFAULT '/marketplace',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_listings_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,
    INDEX idx_listings_user_id (user_id)
);

-- 3. User Reviews Table
CREATE TABLE IF NOT EXISTS user_reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    reviewer_id INT DEFAULT NULL,
    reviewer_name VARCHAR(150) NOT NULL,
    reviewer_dept VARCHAR(150) DEFAULT NULL,
    reviewer_avatar VARCHAR(500) DEFAULT NULL,
    rating TINYINT NOT NULL DEFAULT 5,
    service VARCHAR(100) DEFAULT 'CampusConnect',
    comment TEXT NOT NULL,
    date VARCHAR(100) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,
    INDEX idx_reviews_user_id (user_id)
);


-- Migration: Find Companions feature (activities and activity_requests)

-- 1. Create activity_requests table if it doesn't exist
CREATE TABLE IF NOT EXISTS activity_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    activity_id INT NOT NULL,
    requester_id INT NOT NULL,
    note TEXT DEFAULT NULL,
    status ENUM('pending', 'accepted', 'rejected', 'cancelled') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_actreq_activity FOREIGN KEY (activity_id) REFERENCES activities(id) ON DELETE CASCADE,
    CONSTRAINT fk_actreq_requester FOREIGN KEY (requester_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_actreq_activity (activity_id),
    INDEX idx_actreq_requester (requester_id)
);