select * from `workspace`.`default`.`bright_tv` limit 1000;


CREATE OR REPLACE TABLE bright_tv_complete AS
SELECT 
  v.*,
  u.Name,
  u.Surname,
  u.Email,
  u.Gender,
  u.Race,
  u.Age,
  u.Province,
  u.SocialMediaHandle,
  u.AgeGroup
FROM bright_tv_viewership v
LEFT JOIN `workspace`.`default`.`bright_tv` u
ON v.UserID0 = u.UserID
LIMIT 1000;


SELECT Channel2,
  COUNT(*) AS views
  FROM bright_tv_viewership
  GROUP BY Channel2
  ORDER BY views;



SELECT Gender,
  COUNT(*) AS total
FROM  `workspace`.`default`.`bright_tv`
GROUP BY Gender;


CREATE OR REPLACE TABLE `workspace`.`default`.`bright_tv` AS  
SELECT 
  UserID,
  Name,
  Surname,
  Email,
  Gender,
  Race,
  Age,
  Province,
  SocialMediaHandle,
  CASE
      WHEN Age < 18 THEN 'Under 18'
      WHEN Age BETWEEN 18 AND 25 THEN '18-25'
      WHEN Age BETWEEN 26 AND 35 THEN '26-35'
      WHEN Age BETWEEN 36 AND 50 THEN '36-50'
      ELSE '50+'
  END AS AgeGroup
FROM `workspace`.`default`.`bright_tv`;


CREATE OR REPLACE TABLE bright_tv_viewership AS 
  SELECT 
          UserID0,
          Channel2,
          RecordDate2,
          Duration2,
          userid4,
          DATE_FORMAT(RecordDate2, 'EEEE') AS Dayofweek,
          MONTH(RecordDate2) AS viewingmonth,
          YEAR(RecordDate2) AS viewingYear,
          (Duration2 * 1440) AS SessionMinutes,
          CASE 
              WHEN HOUR(RecordDate2) < 12 THEN 'Morning'
              WHEN HOUR(RecordDate2) < 18 THEN 'Afternoon'
              ELSE 'Evening'
          END AS PeakHourCategory,
          CASE
              WHEN DATE_FORMAT(RecordDate2, 'EEEE') IN ('Saturday', 'Sunday') THEN 'Weekend'
              ELSE 'Weekday'
          END AS DAYTYPE
       FROM bright_tv_viewership;



SELECT *,
      YEAR(RecordDate2) AS viewingYear
 FROM  bright_tv_viewership;

 

SELECT
      UserID0,
      COUNT(*) AS TotalSessions,
      CASE
          WHEN COUNT(*) >= 20 THEN 'High Activity'
          WHEN COUNT(*) BETWEEN 10 AND 19 THEN 'Medium Activity'
          ELSE 'Low Activity'
      END AS ActivityLevel
FROM bright_tv_viewership
GROUP BY UserID0;


WITH user_activity_summary AS (
    SELECT
          UserID0,
          COUNT(*) AS TotalSessions,
          CASE
              WHEN COUNT(*) >= 20 THEN 'High Activity'
              WHEN COUNT(*) BETWEEN 10 AND 19 THEN 'Medium Activity'
              ELSE 'Low Activity'
          END AS ActivityLevel
    FROM bright_tv_viewership
    GROUP BY UserID0
)
SELECT
     b.UserID,
     b.Name,
     b.Surname,
     b.Email,
     b.Gender,
     b.Race,
     b.Age,
     b.Province,
     b.SocialMediaHandle,
     b.AgeGroup,
     a.TotalSessions,
     a.ActivityLevel
FROM `workspace`.`default`.`bright_tv` b
LEFT JOIN user_activity_summary a
ON b.UserID = a.UserID0;


-- Query the transformed table with all columns
SELECT * FROM bright_tv_viewership;

 

SELECT
      UserID0,
      AVG(Duration2 * 1440) AS AvgSessionMinutes
FROM  bright_tv_viewership
GROUP BY UserID0;


WITH avg_watchtime_summary AS (
    SELECT
          UserID0,
          AVG(Duration2 * 1440) AS AvgSessionMinutes
    FROM bright_tv_viewership
    GROUP BY UserID0
)
SELECT
      b.*,
      w.AvgSessionMinutes
FROM  `workspace`.`default`.`bright_tv` b
LEFT JOIN avg_watchtime_summary w
ON b.UserID = w.UserID0;
