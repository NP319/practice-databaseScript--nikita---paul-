START TRANSACTION;

DROP TABLE IF EXISTS greetings, posts, users;

CREATE TABLE users (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NULL DEFAULT 'N/A',
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE greetings (
    id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    post_id INT NOT NULL,
    greetings_text TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id)
);

INSERT INTO users (username, email, password) VALUES
('alice', 'alice@test.com', 'password123'),
('bob', 'bob@test.com', 'password456'),
('charlie', 'charlie@test.com', 'password789');

INSERT INTO posts (user_id, title, content) VALUES
(1, 'First Post', 'This is the content of the first post'),
(2, 'Second Post', 'This is the content of the second post'),
(3, 'Third Post', 'This is the content of the third post');

INSERT INTO greetings (post_id, greetings_text) VALUES
(1, 'Hi!'),
(1, 'Hello.'),
(2, 'Have a nice day.'),
(3, 'Bye-Bye.');

COMMIT;