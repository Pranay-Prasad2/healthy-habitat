CREATE TABLE area (
    area_id INT AUTO_INCREMENT PRIMARY KEY,
    area_name VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    user_email VARCHAR(100) NOT NULL UNIQUE,
    user_password VARCHAR(255) NOT NULL,
    age INT,
    gender VARCHAR(10),
    interests TEXT,
    area_id INT,
    FOREIGN KEY (area_id) REFERENCES area(area_id) ON DELETE SET NULL
);

CREATE TABLE business(
    business_id INT AUTO_INCREMENT PRIMARY KEY,
    business_name VARCHAR(30) NOT NULL UNIQUE,
    business_email VARCHAR(100) NOT NULL UNIQUE,
    business_password VARCHAR(100) NOT NULL,
    business_description VARCHAR(500) NOT NULL,
    area_id INT,
    FOREIGN KEY (area_id) REFERENCES area(area_id) ON DELETE SET NULL
);

CREATE TABLE product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL UNIQUE,
    product_desc TEXT,
    quantity INT NOT NULL,
    health_benefits TEXT,
    product_price DECIMAL(10,2) NOT NULL,
    business_id INT,
    product_likes INT DEFAULT 0,
    product_type ENUM('product', 'service') NOT NULL,
    product_image VARCHAR(255),
    FOREIGN KEY (business_id) REFERENCES business(business_id)
);

CREATE TABLE vote (
    vote_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id),
    UNIQUE (user_id, product_id)
);

CREATE TABLE admin(
    admin_name VARCHAR(30) NOT NULL PRIMARY KEY,
    admin_password VARCHAR(30) NOT NULL
);

-- Insert Admin email and password
INSERT INTO admin VALUES ("team7@herts.ac.uk","123456");

-- Insert Areas
INSERT INTO area (area_name) VALUES
('London'),
('Manchester'),
('Birmingham'),
('Leeds'),
('Glasgow'),
('Liverpool'),
('Bristol'),
('Sheffield'),
('Edinburgh'),
('Cardiff');

-- Inserting some businesses into the business table
INSERT INTO business (business_name, business_email, business_password, business_description, area_id) 
VALUES 
('GreenLife Wellness Center', 'contact@greenlifewellness.com', 'password123', 'A wellness center focused on holistic health, yoga, and fitness.', 1),
('Purely Organic Foods', 'contact@purelyorganic.com', 'password123', 'An organic food business offering fresh, farm-to-table produce.', 2),
('Fit4Life Gym', 'info@fit4lifegym.com', 'password123', 'A modern gym with state-of-the-art equipment and personalized fitness plans.', 3),
('Healthy Habits Juice Bar', 'info@healthyhabitsjuice.com', 'password123', 'A juice bar specializing in fresh and nutritious smoothies and juices.', 4);

-- Inserting products for "GreenLife Wellness Center"
INSERT INTO product (product_name, product_desc, quantity, health_benefits, product_price, business_id, product_likes, product_type, product_image)
VALUES 
('Yoga Mat', 'A high-quality mat for yoga practitioners.', 50, 'Improves flexibility, reduces stress', 20.00, 1, 50, 'product', 'yoga_mat.jpg'),
('Meditation Cushion', 'Cushion for comfortable meditation sessions.', 30, 'Helps with posture during meditation, reduces discomfort', 35.00, 1, 100, 'product', 'meditation_cushion.jpg');

-- Inserting products for "Purely Organic Foods"
INSERT INTO product (product_name, product_desc, quantity, health_benefits, product_price, business_id, product_likes, product_type, product_image)
VALUES 
('Organic Apples', 'Fresh, locally grown organic apples.', 100, 'Rich in fiber, supports heart health', 3.50, 2, 195, 'product', 'organic_apples.jpg');

-- Inserting products for "Fit4Life Gym"
INSERT INTO product (product_name, product_desc, quantity, health_benefits, product_price, business_id, product_likes, product_type, product_image)
VALUES 
('Monthly Gym Membership', 'Access to gym facilities and group fitness classes.', 100, 'Improves cardiovascular health, builds strength', 40.00, 3, 63, 'service', 'monthly_gym_membership.jpg'),
('Personal Trainer Session', 'One-on-one fitness training with a certified personal trainer.', 50, 'Helps with weight loss, muscle building', 60.00, 3, 59, 'service', 'personal_trainer_session.jpg');

-- Inserting products for "Healthy Habits Juice Bar"
INSERT INTO product (product_name, product_desc, quantity, health_benefits, product_price, business_id, product_likes, product_type, product_image)
VALUES 
('Green Detox Smoothie', 'A smoothie made with kale, spinach, and lemon.', 100, 'Detoxifies the body, boosts energy', 6.00, 4, 156, 'product', 'green_detox_smoothie.jpg'),
('Acai Bowl', 'A bowl made with acai berries, granola, and fresh fruits.', 80, 'Rich in antioxidants, boosts metabolism', 8.00, 4, 10, 'product', 'acai_bowl.jpg');
