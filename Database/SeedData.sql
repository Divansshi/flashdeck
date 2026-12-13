-- FlashDeck test data. Every account's password is Test1234!
-- Run after Schema.sql.

INSERT INTO Users (Username, Email, PasswordHash, Salt, Role, FullName, Country) VALUES
(N'admin', N'admin@flashdeck.test', N'+jcGzMw4zAZELvj72OadIAHl2RxMKztF8l09TiVFNfM=', N'g1dg+TOPwhZPpH3Lgj/X/A==', N'Admin', N'FlashDeck Admin', N'Malaysia'),
(N'alice', N'alice@flashdeck.test', N'iuSqnSfrNCN1S9fjeA9wltoVXOwAVtRBmvCWE4Xh+oY=', N'LyTedcZ0E9OhHDRRJvzGEw==', N'User', N'Alice Tan', N'Malaysia'),
(N'bob', N'bob@flashdeck.test', N'onE3jhsTaWspg7t+y6Ns2SN31tJV0/zV1xfWgZt/isM=', N'Tf351XGc1D1ZOF7oFWmjEg==', N'User', N'Bob Lee', N'Malaysia');

DECLARE @d INT;

INSERT INTO Decks (OwnerId, Title, Description, Tags, Status, CoverColour) VALUES (2, N'Cell Biology Revision', N'Organelles, membranes and cell division for the biology exam.', N'biology,cells,exam', N'Approved', N'#2e7d4f');
SET @d = SCOPE_IDENTITY();
INSERT INTO Cards (DeckId, Question, Answer, Position) VALUES
(@d, N'What do lysosomes do?', N'They break down waste and old cell parts.', 1),
(@d, N'What does the mitochondrion do?', N'It produces energy (ATP) for the cell through respiration.', 2),
(@d, N'What is the function of the ribosome?', N'It builds proteins by joining amino acids together.', 3),
(@d, N'Which organelle contains the DNA?', N'The nucleus. It holds the DNA of the cell in chromosomes.', 4),
(@d, N'What surrounds the cell?', N'The cell membrane.', 5),
(@d, N'What does the chloroplast do?', N'Photosynthesis.', 6);

INSERT INTO Decks (OwnerId, Title, Description, Tags, Status, CoverColour) VALUES (2, N'Spanish Verbs', N'Common verbs for beginners.', N'spanish,language', N'Private', N'#1f7a7a');
SET @d = SCOPE_IDENTITY();
INSERT INTO Cards (DeckId, Question, Answer, Position) VALUES
(@d, N'to eat', N'comer', 1),
(@d, N'to drink', N'beber', 2),
(@d, N'to live', N'vivir', 3),
(@d, N'to speak', N'hablar', 4);

INSERT INTO Decks (OwnerId, Title, Description, Tags, Status, CoverColour) VALUES (3, N'History Dates', N'Important dates for the midterm.', N'history', N'Pending', N'#8c2f6b');
SET @d = SCOPE_IDENTITY();
INSERT INTO Cards (DeckId, Question, Answer, Position) VALUES
(@d, N'Fall of the Berlin Wall', N'1989', 1),
(@d, N'Start of World War I', N'1914', 2),
(@d, N'Moon landing', N'1969', 3),
(@d, N'Malaysian independence', N'1957', 4);

INSERT INTO Upvotes (DeckId, UserId) VALUES (1, 3);
INSERT INTO Threads (DeckId, UserId, Title, Body) VALUES (1, 3, N'Great deck for the exam', N'The mitochondrion card helped a lot. Could you add one on cell division?');
INSERT INTO Comments (ThreadId, UserId, Body) VALUES (1, 2, N'Thanks! I will add mitosis and meiosis cards this week.');
