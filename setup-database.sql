CREATE DATABASE IF NOT EXISTS cms;
USE cms;

CREATE TABLE IF NOT EXISTS Member (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    password VARCHAR(100) NOT NULL,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    phone VARCHAR(20),
    description TEXT,
    createdate DATETIME DEFAULT CURRENT_TIMESTAMP,
    updatetime DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Content (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    brief VARCHAR(500) NOT NULL,
    content TEXT NOT NULL,
    authorId INT NOT NULL,
    sort INT DEFAULT 0,
    createDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    updateTime DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (authorId) REFERENCES Member(id) ON DELETE CASCADE
);

INSERT INTO Member(username,email,password,firstname,lastname,phone)
VALUES
('admin','admin@gmail.com','123456','Admin','System','0123456789'),
('user1','user1@gmail.com','123456','Nguyen','An','0988888888');

INSERT INTO Content(title,brief,content,authorId)
VALUES
('Java Servlet Tutorial','Learn servlet basics','Servlet is a Java programming language class used to extend the capabilities of servers.',1),
('JSP Tutorial','Introduction to JSP','JavaServer Pages allows dynamic web pages.',1);
