#1-Find the ProjectName and Budget for projects whose budget is greater than the average budget of 'In Progress' projects.
SELECT ProjectName, Budget
FROM projects
WHERE Budget > (
    SELECT AVG(Budget)
    FROM projects
    WHERE Status = 'In Progress');
# 2-List the ProjectName and EndDate for projects that are scheduled to end within the next 6 months from the current date 
SELECT ProjectName, EndDate
FROM projects
WHERE EndDate BETWEEN CURDATE() and INTERVAL 6 MONTH;
#3-Show the TeamName for teams that have worked on more than one project.
SELECT TeamName as T_teamName
FROM teams t JOIN project_assignments pa ON t.TeamId = pa.TeamId GROUP BY t.TeamId, t.TeamName HAVING COUNT(DISTINCT pa.ProjectId) > 1;
#4-Find projects that have a Budget but no ProjectDescription
SELECT *
FROM projects
WHERE Budget IS NOT NULL
AND ProjectDescription IS NULL;

#5-List all projects that started and ended in the same year.
SELECT *
FROM projects
WHERE YEAR(StartDate) = YEAR(EndDate);
#6-Calculate the total Budget for projects for each Status, but only include statuses where the total budget exceeds $100,000.
SELECT Status, SUM(Budget) AS TotalBudget
FROM projects
GROUP BY Status
HAVING SUM(Budget) > 100000;
#7-Determine the average Budget for projects managed by teams from the 'IT' department.
SELECT AVG(p.Budget) AS AverageBudget
FROM projects p
JOIN project_assignments pa
ON p.ProjectId = pa.ProjectId
JOIN teams t
ON pa.TeamId = t.TeamId
WHERE t.Department = 'IT';
#8-Find the department with the highest number of assigned projects.
SELECT t.Department,
       COUNT(DISTINCT pa.ProjectId) AS ProjectCount
FROM teams t
JOIN project_assignments pa
ON t.TeamId = pa.TeamId
GROUP BY t.Department
ORDER BY ProjectCount DESC
LIMIT 1;
#9-Count how many projects are in each Status.
SELECT Status, COUNT(*) AS ProjectCount
FROM projects
GROUP BY Status;
#10-Find the ProjectName and Status for projects that have been assigned a 'Lead Team' role.
SELECT DISTINCT p.ProjectName, p.Status
FROM projects p
JOIN project_assignments pa
ON p.ProjectId = pa.ProjectId
WHERE pa.Role = 'Lead Team';
#11-Show the TeamName and Department for teams that have an assignment with AssignmentId greater than 5.
SELECT DISTINCT t.TeamName, t.Department
FROM teams t
JOIN project_assignments pa
ON t.TeamId = pa.TeamId
WHERE pa.AssignmentId > 5;
#12-Find the ProjectName of all projects that have at least one assignment.
SELECT p.ProjectName
FROM projects p
WHERE EXISTS (
    SELECT 1
    FROM project_assignments pa
    WHERE pa.ProjectId = p.ProjectId
);
#13-List the TeamName of teams that are currently assigned to any project.
SELECT DISTINCT t.TeamName
FROM teams t
JOIN project_assignments pa
ON t.TeamId = pa.TeamId;
#14-Show the ProjectName of projects whose Budget is higher than the average budget of all projects.
SELECT ProjectName, Budget
FROM projects
WHERE Budget > (
    SELECT AVG(Budget)
    FROM projects
);
#15-Find the TeamName of teams that are in the 'IT' department but are not yet assigned to any project.
SELECT t.TeamName
FROM teams t
WHERE t.Department = 'IT'
AND NOT EXISTS (
    SELECT 1
    FROM project_assignments pa
    WHERE pa.TeamId = t.TeamId
);
#16-List projects that have a Status of 'Planning' and a Budget greater than any project with a Status of 'Completed'.
SELECT ProjectName, Budget
FROM projects
WHERE Status = 'Planning'
AND Budget > ANY (
    SELECT Budget
    FROM projects
    WHERE Status = 'Completed'
);
#17- Find the TeamName of the team that has the earliest AssignmentDate in the project_assignments table.
SELECT t.TeamName
FROM teams t
JOIN project_assignments pa
ON t.TeamId = pa.TeamId
WHERE pa.AssignmentDate = (
    SELECT MIN(AssignmentDate)
    FROM project_assignments
);
#18- List all projects where the EndDate is not yet set
SELECT *
FROM projects
WHERE EndDate IS NULL;
#19- Show the ProjectName and Budget for projects that have a Budget between 50,000 and 100,000 
SELECT ProjectName, Budget
FROM projects
WHERE Budget BETWEEN 50000 AND 100000;
#20- Find the TeamName of teams that belong to a Department that is not 'IT' and are assigned to a project.
SELECT DISTINCT t.TeamName
FROM teams t
JOIN project_assignments pa
ON t.TeamId = pa.TeamId
WHERE t.Department <> 'IT';
#Done