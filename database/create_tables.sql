-- ===================================
-- StreamIQ 
-- Create Tables
-- ===================================

USE streamiq;

# categorise table 
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

# Creators table 
CREATE TABLE creators (
    creator_id INT AUTO_INCREMENT PRIMARY KEY,
    creator_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    country VARCHAR(50),
    join_date DATE NOT NULL

);

# Users table 
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE NOT  NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    country VARCHAR(50),
    city VARCHAR(50),
    subscription_type ENUM('Free', 'Premium'),
    join_date DATE,
    device_type ENUM('Mobile', 'Desktop', 'Tablet', 'Smart TV')
);

# videos Table 
CREATE TABLE videos (
    video_id INT AUTO_INCREMENT PRIMARY KEY,
    creator_id INT NOT NULL,
    category_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    duration_minutes INT NOT NULL,
    language VARCHAR(30),
    upload_date DATE,

    CONSTRAINT fk_video_creator
        FOREIGN KEY (creator_id) 
        REFERENCES creators(creator_id),

    CONSTRAINT fk_videos_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

# Watch History 
CREATE TABLE watch_history (
    watch_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    video_id INT NOT NULL,
    watch_date DATETIME,
    watch_minutes DECIMAL(6,2),
    completion_percentage DECIMAL(5,2),

    CONSTRAINT fk_watch_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_watch_video
        FOREIGN KEY (video_id)
        REFERENCES videos(video_id)

);

# Likes

CREATE TABLE likes (
    like_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    video_id INT NOT NULL,
    like_date DATETIME,

    CONSTRAINT fk_like_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_like_video
        FOREIGN KEY (video_id)
        REFERENCES videos(video_id)

);

# Comments 

CREATE TABLE comments (
    comment_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    video_id INT NOT NULL,
    comment TEXT,
    sentiment ENUM('Positive', 'Neutral', 'Negative'),
    comment_date DATETIME,

    CONSTRAINT  fk_comment_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_comment_video
        FOREIGN KEY (video_id)
        REFERENCES videos(video_id)

);

# Subscription history 
CREATE TABLE subscriptions (
    subscription_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL, 
    plan_name ENUM('Monthly', 'Quarterly', 'Yearly'),
    price DECIMAL(10,2),
    status ENUM('Active', 'Expired', 'Cancelled'),
    
    CONSTRAINT fk_subscription_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)

);

# Sessions 
CREATE TABLE sessions (
    session_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    login_time DATETIME, 
    logout_time DATETIME,
    device_type ENUM('Mobile', 'Desktop', 'Tablet', 'Smart Tv'),

    CONSTRAINT fk_session_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)

);

# Advertisements
CREATE TABLE advertisements (
    ad_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    video_id INT NOT NULL,
    company_name VARCHAR(100),
    revenue DECIMAL(10, 2),
    ad_date DATE,

    CONSTRAINT fk_ad_video
        FOREIGN KEY (video_id)
        REFERENCES videos(video_id) 

);

# Create indexes 
CREATE INDEX idx_video_creator
ON videos(creator_id);

CREATE INDEX idx_video_category
ON videos(category_id);

CREATE INDEX idx_watch_user
ON watch_history(user_id);

CREATE INDEX idx_watch_video
ON watch_history(video_id);

CREATE INDEX idx_watch_date
ON watch_history(watch_date);

CREATE INDEX idx_like_video
ON likes(video_id);

CREATE INDEX idx_comment_video
ON comments(video_id);

CREATE INDEX idx_subscription_user
ON subscriptions(user_id);

SHOW TABLES;

