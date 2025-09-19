CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    bio TEXT,
    birth_date DATE,
    UNIQUE(name)
);

CREATE TABLE Publishers (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    phone VARCHAR(20),
    email VARCHAR(255),
    UNIQUE(name)
);

-- Categories table
CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    UNIQUE(name)
);

-- Books table
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    publication_year INT,
    publisher_id INT,
    description TEXT,
    total_copies INT NOT NULL DEFAULT 1,
    available_copies INT NOT NULL DEFAULT 1,
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id) ON DELETE SET NULL
);

-- Book_Authors junction table (Many-to-Many: Books to Authors)
CREATE TABLE Book_Authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id) ON DELETE CASCADE
);

-- Book_Categories junction table (Many-to-Many: Books to Categories)
CREATE TABLE Book_Categories (
    book_id INT,
    category_id INT,
    PRIMARY KEY (book_id, category_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE CASCADE
);

-- Borrowers table
CREATE TABLE Borrowers (
    borrower_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    membership_date DATE NOT NULL 
);

-- Loans table
CREATE TABLE Loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    borrower_id INT NOT NULL,
    loan_date DATE NOT NULL  ,
    due_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (borrower_id) REFERENCES Borrowers(borrower_id) ON DELETE CASCADE,
    CHECK (due_date >= loan_date),
    CHECK (return_date IS NULL OR return_date >= loan_date)
);
INSERT INTO Authors (name, bio, birth_date) VALUES
('Jane Austen', 'English novelist known for her six major novels which interpret, critique and comment upon the British landed gentry at the end of the 18th century.', '1775-12-16'),
('Mark Twain', 'American writer, humorist, entrepreneur, publisher, and lecturer. He was lauded as the "greatest humorist the United States has produced".', '1835-11-30'),
('Charles Dickens', 'English writer and social critic. He created some of the world\'s best-known fictional characters and is regarded by many as the greatest novelist of the Victorian era.', '1812-02-07'),
('J.K. Rowling', 'British author, philanthropist, film producer, television producer and screenwriter, best known for writing the Harry Potter fantasy series.', '1965-07-31'),
('George Orwell', 'English novelist, essayist, journalist and critic, whose work is marked by lucid prose, awareness of social injustice, opposition to totalitarianism, and outspoken support of democratic socialism.', '1903-06-25'),
('Agatha Christie', 'English writer known for her 66 detective novels and 14 short story collections, particularly those revolving around fictional detectives Hercule Poirot and Miss Marple.', '1890-09-15'),
('Leo Tolstoy', 'Russian writer who is regarded as one of the greatest authors of all time. He received nominations for the Nobel Prize in Literature every year from 1902 to 1906.', '1828-09-09'),
('Ernest Hemingway', 'American novelist, short-story writer, and journalist. His economical and understated style—which he termed the iceberg theory—had a strong influence on 20th-century fiction.', '1899-07-21'),
('F. Scott Fitzgerald', 'American novelist and short story writer, whose works illustrate the Jazz Age. He is regarded as one of the greatest American writers of the 20th century.', '1896-09-24'),
('Haruki Murakami', 'Japanese writer. His works of fiction and non-fiction are noted for their surrealism and melancholic tone, and for drawing on themes of alienation and loneliness.', '1949-01-12'),
('Stephen King', 'American author of horror, supernatural fiction, suspense, crime, science-fiction, and fantasy novels. His books have sold more than 350 million copies.', '1947-09-21'),
('Toni Morrison', 'American novelist, essayist, editor, teacher, and professor emeritus at Princeton University. Her novels are known for their epic themes, vivid dialogue, and richly detailed African American characters.', '1931-02-18'),
('Gabriel García Márquez', 'Colombian novelist, short-story writer, screenwriter and journalist, known affectionately as Gabo or Gabito throughout Latin America.', '1927-03-06'),
('Margaret Atwood', 'Canadian poet, novelist, literary critic, essayist, inventor, teacher, and environmental activist. She has published eighteen books of poetry, eighteen novels, eleven books of non-fiction, nine collections of short fiction, eight children\'s books, and one graphic novel.', '1939-11-18'),
('Cormac McCarthy', 'American novelist, playwright, and screenwriter. He has written twelve novels, spanning genres including Southern Gothic, Western, and post-apocalyptic fiction.', '1933-07-20'),
('Zadie Smith', 'English novelist, essayist, and short-story writer. Her debut novel, White Teeth (2000), immediately became a best-seller and won a number of awards.', '1975-10-25'),
('Chimamanda Ngozi Adichie', 'Nigerian writer whose works range from novels to short stories to nonfiction. She was described in The Times Literary Supplement as "the most prominent" of a "procession of critically acclaimed young anglophone authors [who] is succeeding in attracting a new generation of readers to African literature".', '1977-09-15'),
('Sally Rooney', 'Irish novelist. She has published conversations, short stories, and novels. Her work has been translated into 41 languages.', '1991-02-20'),
('Yuval Noah Harari', 'Israeli public intellectual, historian and a professor in the Department of History at the Hebrew University of Jerusalem. He is the author of the international bestsellers Sapiens: A Brief History of Humankind, Homo Deus: A Brief History of Tomorrow, and 21 Lessons for the 21st Century.', '1976-02-24'),
('Michelle Obama', 'American lawyer, author, and former First Lady of the United States. She is a proponent of education and the arts, particularly for underserved communities.', '1964-01-17');

-- Insert Publishers 
INSERT INTO Publishers (name, address, phone, email) VALUES
('Penguin Random House', '1745 Broadway, New York, NY 10019', '+1-212-782-9000', 'info@penguinrandomhouse.com'),
('HarperCollins', '195 Broadway, New York, NY 10007', '+1-212-207-7000', 'webmaster@harpercollins.com'),
('Simon & Schuster', '1230 Avenue of the Americas, New York, NY 10020', '+1-212-698-7000', 'info@simonandschuster.com'),
('Hachette Book Group', '1290 Avenue of the Americas, New York, NY 10104', '+1-212-364-1100', 'info@hachettebookgroup.com'),
('Macmillan Publishers', '120 Broadway, New York, NY 10271', '+1-646-307-5151', 'info@macmillan.com'),
('Scholastic Corporation', '557 Broadway, New York, NY 10012', '+1-212-343-6100', 'permissions@scholastic.com'),
('Wiley', '111 River Street, Hoboken, NJ 07030', '+1-201-748-6000', 'info@wiley.com'),
('Oxford University Press', 'Great Clarendon Street, Oxford OX2 6DP, UK', '+44-1865-556767', 'web@oup.com'),
('Cambridge University Press', 'University Printing House, Cambridge CB2 8BS, UK', '+44-1223-312393', 'information@cambridge.org'),
('Pearson Education', '80 Strand, London WC2R 0RL, UK', '+44-20-7010-2000', 'info@pearson.com'),
('McGraw-Hill Education', '1325 Avenue of the Americas, New York, NY 10019', '+1-212-904-2000', 'info@mheducation.com'),
('Cengage Learning', '200 Pier 4 Boulevard, Boston, MA 02210', '+1-617-289-7700', 'info@cengage.com'),
('Elsevier', 'Radarweg 29, 1043 NX Amsterdam, Netherlands', '+31-20-485-3911', 'info@elsevier.com'),
('Springer Nature', 'Tiergartenstraße 17, 69121 Heidelberg, Germany', '+49-6221-345-0', 'info@springernature.com'),
('Taylor & Francis', '2 Park Square, Milton Park, Abingdon, OX14 4RN, UK', '+44-20-7017-6000', 'info@taylorandfrancis.com'),
('SAGE Publications', '2455 Teller Road, Thousand Oaks, CA 91320', '+1-805-499-0721', 'info@sagepub.com'),
('Routledge', '2 Park Square, Milton Park, Abingdon, OX14 4RN, UK', '+44-20-7017-6000', 'info@routledge.com'),
('W.W. Norton & Company', '500 Fifth Avenue, New York, NY 10110', '+1-212-354-5500', 'info@wwnorton.com'),
('Alfred A. Knopf', '1745 Broadway, New York, NY 10019', '+1-212-782-9000', 'info@knopf.com'),
('Farrar, Straus and Giroux', '120 Broadway, New York, NY 10271', '+1-646-307-5151', 'info@fsg.com');

-- Insert Categories 
INSERT INTO Categories (name, description) VALUES
('Fiction', 'Literary works invented by the imagination, such as novels or short stories.'),
('Non-Fiction', 'Factual content dealing with information, events, or real people.'),
('Mystery', 'Fiction dealing with the solution of a crime or the unraveling of secrets.'),
('Romance', 'Fiction focused on romantic relationships and love.'),
('Science Fiction', 'Fiction based on imagined future scientific or technological advances.'),
('Fantasy', 'Fiction involving magical or supernatural elements.'),
('Biography', 'An account of a person\'s life written by someone else.'),
('Autobiography', 'An account of a person\'s life written by that person.'),
('History', 'The study of past events, particularly in human affairs.'),
('Philosophy', 'The study of fundamental questions about existence, knowledge, values, reason, mind, and language.'),
('Psychology', 'The scientific study of mind and behavior.'),
('Self-Help', 'Books intended to help the reader solve personal problems.'),
('Cookbook', 'A book containing recipes and information about preparing food.'),
('Travel', 'Books about travel destinations and experiences.'),
('Health & Fitness', 'Books about physical and mental health and exercise.'),
('Business', 'Books about commerce, finance, and management.'),
('Technology', 'Books about computers, software, and digital technology.'),
('Art', 'Books about visual arts, painting, sculpture, etc.'),
('Music', 'Books about musical theory, history, and performance.'),
('Sports', 'Books about athletic activities and games.');

-- Insert Books 
INSERT INTO Books (title, isbn, publication_year, publisher_id, description, total_copies, available_copies) VALUES
('Pride and Prejudice', '978-0141439518', 1813, 1, 'A romantic novel of manners.', 5, 5),
('The Adventures of Huckleberry Finn', '978-0142437179', 1884, 1, 'A novel about a boy\'s journey down the Mississippi River.', 3, 3),
('Great Expectations', '978-0141439563', 1861, 1, 'A bildungsroman novel by Charles Dickens.', 4, 4),
('Harry Potter and the Philosopher\'s Stone', '978-0747532699', 1997, 2, 'The first novel in the Harry Potter series.', 10, 10),
('1984', '978-0451524935', 1949, 3, 'A dystopian social science fiction novel.', 6, 6),
('Murder on the Orient Express', '978-0062693662', 1934, 2, 'A detective novel featuring Hercule Poirot.', 4, 4),
('War and Peace', '978-0140447934', 1869, 1, 'An epic novel by Leo Tolstoy.', 2, 2),
('The Old Man and the Sea', '978-0684801223', 1952, 4, 'A short novel by Ernest Hemingway.', 3, 3),
('The Great Gatsby', '978-0743273565', 1925, 5, 'A novel by F. Scott Fitzgerald.', 5, 5),
('Kafka on the Shore', '978-1400079278', 2002, 6, 'A novel by Haruki Murakami.', 3, 3),
('The Shining', '978-0307743657', 1977, 7, 'A horror novel by Stephen King.', 4, 4),
('Beloved', '978-1400033416', 1987, 8, 'A novel by Toni Morrison.', 3, 3),
('One Hundred Years of Solitude', '978-0060883287', 1967, 9, 'A novel by Gabriel García Márquez.', 2, 2),
('The Handmaid\'s Tale', '978-0385490818', 1985, 10, 'A dystopian novel by Margaret Atwood.', 5, 5),
('The Road', '978-0307387899', 2006, 11, 'A novel by Cormac McCarthy.', 3, 3),
('White Teeth', '978-0375703867', 2000, 12, 'A novel by Zadie Smith.', 4, 4),
('Americanah', '978-0307455928', 2013, 13, 'A novel by Chimamanda Ngozi Adichie.', 3, 3),
('Conversations with Friends', '978-0451499059', 2017, 14, 'A novel by Sally Rooney.', 4, 4),
('Sapiens: A Brief History of Humankind', '978-0062316097', 2011, 15, 'A book by Yuval Noah Harari.', 6, 6),
('Becoming', '978-1524763138', 2018, 16, 'A memoir by Michelle Obama.', 8, 8);

-- Insert Book_Authors (linking books to authors)
INSERT INTO Book_Authors (book_id, author_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10),
(11, 11), (12, 12), (13, 13), (14, 14), (15, 15), (16, 16), (17, 17), (18, 18), (19, 19), (20, 20);

-- Insert Book_Categories (linking books to categories)
INSERT INTO Book_Categories (book_id, category_id) VALUES
(1, 1), (1, 4), (2, 1), (3, 1), (4, 1), (4, 6), (5, 1), (5, 5), (6, 1), (6, 3),
(7, 1), (8, 1), (9, 1), (9, 4), (10, 1), (10, 6), (11, 1), (12, 1), (13, 1), (13, 6),
(14, 1), (14, 5), (15, 1), (16, 1), (17, 1), (18, 1), (18, 4), (19, 2), (19, 9), (20, 2), (20, 7);

-- Insert Borrowers 
INSERT INTO Borrowers (first_name, last_name, email, phone, address, membership_date) VALUES
('John', 'Doe', 'john.doe@example.com', '+1-555-0101', '123 Main St, Anytown, USA', '2020-01-15'),
('Jane', 'Smith', 'jane.smith@example.com', '+1-555-0102', '456 Oak Ave, Somewhere, USA', '2020-02-20'),
('Michael', 'Johnson', 'michael.johnson@example.com', '+1-555-0103', '789 Pine Rd, Elsewhere, USA', '2020-03-10'),
('Emily', 'Williams', 'emily.williams@example.com', '+1-555-0104', '321 Elm St, Nowhere, USA', '2020-04-05'),
('David', 'Brown', 'david.brown@example.com', '+1-555-0105', '654 Maple Dr, Anywhere, USA', '2020-05-12'),
('Sarah', 'Jones', 'sarah.jones@example.com', '+1-555-0106', '987 Cedar Ln, Everywhere, USA', '2020-06-18'),
('Robert', 'Garcia', 'robert.garcia@example.com', '+1-555-0107', '147 Birch Blvd, Cityville, USA', '2020-07-22'),
('Lisa', 'Miller', 'lisa.miller@example.com', '+1-555-0108', '258 Spruce St, Townburg, USA', '2020-08-30'),
('William', 'Davis', 'william.davis@example.com', '+1-555-0109', '369 Fir Ave, Villagetown, USA', '2020-09-14'),
('Jennifer', 'Rodriguez', 'jennifer.rodriguez@example.com', '+1-555-0110', '741 Ash Rd, Hamlet, USA', '2020-10-25'),
('Christopher', 'Martinez', 'christopher.martinez@example.com', '+1-555-0111', '852 Willow Ln, Borough, USA', '2020-11-08'),
('Jessica', 'Hernandez', 'jessica.hernandez@example.com', '+1-555-0112', '963 Poplar Dr, County, USA', '2020-12-01'),
('Matthew', 'Lopez', 'matthew.lopez@example.com', '+1-555-0113', '159 Hickory St, Stateville, USA', '2021-01-17'),
('Ashley', 'Gonzalez', 'ashley.gonzalez@example.com', '+1-555-0114', '357 Sycamore Ave, Province, USA', '2021-02-28'),
('Joshua', 'Wilson', 'joshua.wilson@example.com', '+1-555-0115', '468 Dogwood Rd, Territory, USA', '2021-03-15'),
('Amanda', 'Anderson', 'amanda.anderson@example.com', '+1-555-0116', '579 Magnolia Blvd, Region, USA', '2021-04-20'),
('Daniel', 'Thomas', 'daniel.thomas@example.com', '+1-555-0117', '680 Redwood Ln, District, USA', '2021-05-10'),
('Stephanie', 'Taylor', 'stephanie.taylor@example.com', '+1-555-0118', '791 Sequoia Dr, Area, USA', '2021-06-05'),
('Andrew', 'Moore', 'andrew.moore@example.com', '+1-555-0119', '802 Palm St, Zone, USA', '2021-07-12'),
('Melissa', 'Jackson', 'melissa.jackson@example.com', '+1-555-0120', '913 Cypress Ave, Sector, USA', '2021-08-23');

-- Insert Loans 
INSERT INTO Loans (book_id, borrower_id, loan_date, due_date, return_date) VALUES
(1, 1, '2023-01-01', '2023-01-15', '2023-01-10'),
(2, 2, '2023-01-02', '2023-01-16', NULL),
(3, 3, '2023-01-03', '2023-01-17', '2023-01-14'),
(4, 4, '2023-01-04', '2023-01-18', NULL),
(5, 5, '2023-01-05', '2023-01-19', '2023-01-16'),
(6, 6, '2023-01-06', '2023-01-20', NULL),
(7, 7, '2023-01-07', '2023-01-21', '2023-01-18'),
(8, 8, '2023-01-08', '2023-01-22', NULL),
(9, 9, '2023-01-09', '2023-01-23', '2023-01-20'),
(10, 10, '2023-01-10', '2023-01-24', NULL),
(11, 11, '2023-01-11', '2023-01-25', '2023-01-22'),
(12, 12, '2023-01-12', '2023-01-26', NULL),
(13, 13, '2023-01-13', '2023-01-27', '2023-01-24'),
(14, 14, '2023-01-14', '2023-01-28', NULL),
(15, 15, '2023-01-15', '2023-01-29', '2023-01-26'),
(16, 16, '2023-01-16', '2023-01-30', NULL),
(17, 17, '2023-01-17', '2023-01-31', '2023-01-28'),
(18, 18, '2023-01-18', '2023-02-01', NULL),
(19, 19, '2023-01-19', '2023-02-02', '2023-01-30'),
(20, 20, '2023-01-20', '2023-02-03', NULL);
