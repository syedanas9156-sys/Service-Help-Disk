CREATE DATABASE ServiceHelpDeskDb;
GO
-- Run the API once; EF Core EnsureCreated creates Users and Tickets tables.
-- To grant admin access after registering the account:
-- UPDATE ServiceHelpDeskDb.dbo.Users SET Role='Admin' WHERE Email='admin@example.com';
