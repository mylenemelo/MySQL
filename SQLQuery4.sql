
CREATE PROCEDURE usp_LostTribe_Sharpstown
AS
BEGIN
SELECT LB.BranchName,
B.Title,
BC.Number_Of_Copies
FROM BOOK_COPIES BC
INNER JOIN BOOKS B ON BC.BookID = B.BookID
INNER JOIN LIBRARY_BRANCH LB ON BC.BranchID = LB.BranchID
WHERE B.Title = 'The Lost Tribe'
AND LB.BranchName = 'Sharpstown';
END;
GO


