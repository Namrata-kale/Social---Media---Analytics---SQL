create database social_media_analytics;
use social_media_analytics;
select database();
create table users(
id int primary key,
username varchar(100),
created_at datetime );
create table photos(
id int primary key ,
image_url varchar(500),
user_id int,
created_dat datetime,
foreign key  (user_id) references users(id)
);
show tables;
create table comments(
id int primary key,
comment_text text,
user_id int,
photo_id int,
created_at datetime,
foreign key (user_id) references users(id),
foreign key (photo_id) references photos(id) 
);
create table likes(
user_id int ,
photo_id int,
created_at datetime,
likes int,
primary key(user_id, photo_id),
foreign key (user_id) references users(id),
foreign key (photo_id) references photos(id)
);
create table user_follows (
follower_id int,
followee_id int,
created_at datetime,
primary key (follower_id , followee_id),
foreign key(follower_id) references users(id)
);
show tables;
create table tags(
id int primary key,
tag_name varchar(100),
created_at datetime
);
create table photo_tags(
photo_id int,
tag_id int,
primary key (photo_id , tag_id),
foreign key (photo_id) references photos(id),
foreign key (tag_id) references tags(id)
);
use social_media_analytics;
show tables;
select count(*) as total_records
from users;
select *
from users;
select count(*) as total_records
from photos;
select * 
from photos;
select count(*) as total_comments
from comments;
select * 
from comments;
select count(*) as total_likes
from likes;
select * 
from likes;
select count(*) as total_user_follows
from user_follows;
select*
from user_follows;
select count(*) as total_tags
from tags;
select * 
from tags;
select count(*) as total_photo_tags
from photo_tags;
select * 
FROM photo_tags;
select count(*) as unmatched_photos
from photos p
left join users u
on p.user_id = u.id
where u.id is null;

select  count(*) as unmatched_comments       
from comments c
left join users u
on c.user_id = u.id
where u.id is null;

select count(*) as unmatched_comment_photos               
from comments c
left join photos p
on c.photo_id = p.id
where p.id is null;

select count(*) as unmatched_like_users            -----------likes_and_users---
from likes l
left join users u
on l.user_id = u.id
where u.id is null;

select count(*) as unmatched_likes_photos        
from likes l
left join photos p
on l.user_id = p.id
where p.id is null;

select count(*) as unamtched_follower       
from user_follows f
left join users u
on f.follower_id = u.id
where u.id is null;

select count(*) as unmacted_followers    
from user_follows f
left join users u
on f.followee_id = u.id
where u.id is null;


select count(*) as unmatche_tag_ids 
from photo_tags pt
left join tags t
on pt.tag_id = t.id
where t.id is null;

select * 
from photo_tags
limit 10;
select 
u.id,
u.username,
count(p.id) as total_photos
from users u
left join photos p
on u.id = p.user_id
group by u.id , u.username
order by total_photos desc 
limit 10;                      

select 
u.id ,
u.username,
count(f.follower_id) as total_followers
from users u
left join user_follows f
on u.id =f.followee_id
group by u.id , u.username
order by total_followers desc
limit 10 ;                       

SELECT
    p.id AS photo_id,
    u.username,
    COUNT(lk.user_id) AS total_likes
FROM photos p
JOIN users u
    ON p.user_id = u.id
LEFT JOIN likes lk
    ON p.id = lk.photo_id
GROUP BY p.id, u.username
ORDER BY total_likes DESC
LIMIT 10;                                     


describe likes;

select 
p.id as photo_id,
u.username,
count(c.id) as total_comments
from photos p
join users u
on p.user_id = u.id
left join comments c
on p.id = c.photo_id
group by p.id , u.username
order by total_comments desc
limit 10 ;                           

SELECT
    u.id,
    u.username
FROM users u
LEFT JOIN photos p
    ON u.id = p.user_id
WHERE p.id IS NULL;              

SELECT
    COUNT(*) AS users_without_photos
FROM users u
LEFT JOIN photos p
    ON u.id = p.user_id
WHERE p.id IS NULL;           

SELECT
    u.id,
    u.username
FROM users u
LEFT JOIN user_follows f
    ON u.id = f.follower_id
WHERE f.follower_id IS NULL;                     

SELECT
    COUNT(*) AS users_following_nobody
FROM users u
LEFT JOIN user_follows f
    ON u.id = f.follower_id
WHERE f.follower_id IS NULL;

SELECT
    t.tag_name,
    COUNT(pt.photo_id) AS total_usage
FROM tags t
LEFT JOIN photo_tags pt
    ON t.id = pt.tag_id
GROUP BY t.id, t.tag_name
ORDER BY total_usage DESC
LIMIT 10;                             

SELECT
    u.username,
    COUNT(c.id) AS total_comments
FROM users u
LEFT JOIN comments c
    ON u.id = c.user_id
GROUP BY u.id, u.username
ORDER BY total_comments DESC
LIMIT 10;                            

SELECT
    u.id,
    u.username
FROM users u
LEFT JOIN comments c
    ON u.id = c.user_id
WHERE c.id IS NULL;                   

SELECT
    COUNT(*) AS users_without_comments
FROM users u
LEFT JOIN comments c
    ON u.id = c.user_id
WHERE c.id IS NULL;     

SELECT
    u.username,
    COUNT(l.user_id) AS total_likes_given
FROM users u
LEFT JOIN likes l
    ON u.id = l.user_id
GROUP BY u.id, u.username
ORDER BY total_likes_given DESC
LIMIT 10;                     

SELECT
    p.id AS photo_id,
    u.username
FROM photos p
JOIN users u
    ON p.user_id = u.id
LEFT JOIN likes l
    ON p.id = l.photo_id
WHERE l.photo_id IS NULL;       

SELECT
    COUNT(*) AS photos_without_likes
FROM photos p
LEFT JOIN likes l
    ON p.id = l.photo_id
WHERE l.photo_id IS NULL;   

SELECT
    u.username,
    COUNT(l.photo_id) AS total_likes_received
FROM users u
JOIN photos p
    ON u.id = p.user_id
JOIN likes l
    ON p.id = l.photo_id
GROUP BY u.id, u.username
ORDER BY total_likes_received DESC
LIMIT 10;           

SELECT
    u.id,
    u.username
FROM users u
LEFT JOIN user_follows f
    ON u.id = f.followee_id
WHERE f.followee_id IS NULL;         

SELECT
    COUNT(*) AS users_without_followers
FROM users u
LEFT JOIN user_follows f
    ON u.id = f.followee_id
WHERE f.followee_id IS NULL;      

SELECT
    u.username,
    COUNT(p.id) AS total_photos,
    RANK() OVER (
        ORDER BY COUNT(p.id) DESC
    ) AS photo_rank
FROM users u
LEFT JOIN photos p
    ON u.id = p.user_id
GROUP BY u.id, u.username;      

WITH user_photo_count AS (
    SELECT
        u.id,
        u.username,
        COUNT(p.id) AS total_photos
    FROM users u
    LEFT JOIN photos p
        ON u.id = p.user_id
    GROUP BY u.id, u.username
)
SELECT
    ROUND(AVG(total_photos), 2) AS average_photos_per_user
FROM user_photo_count;                                    

WITH user_photo_count AS (
    SELECT
        u.id,
        u.username,
        COUNT(p.id) AS total_photos
    FROM users u
    LEFT JOIN photos p
        ON u.id = p.user_id
    GROUP BY u.id, u.username
)
SELECT
    username,
    total_photos
FROM user_photo_count
WHERE total_photos > (
    SELECT AVG(total_photos)
    FROM user_photo_count
)
ORDER BY total_photos DESC;          

WITH photo_comment_count AS (
    SELECT
        p.id AS photo_id,
        COUNT(c.id) AS total_comments
    FROM photos p
    LEFT JOIN comments c
        ON p.id = c.photo_id
    GROUP BY p.id
)
SELECT
    photo_id,
    total_comments
FROM photo_comment_count
WHERE total_comments > (
    SELECT AVG(total_comments)
    FROM photo_comment_count
)
ORDER BY total_comments DESC;   

SELECT
    DATE_FORMAT(created_at, '%Y-%m') AS registration_month,
    COUNT(*) AS new_users
FROM users
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY new_users DESC;                    

ROOT CAUSE ANALYSIS
DESCRIBE USERS;
 USE SOCIAL_MEDIA_ANALYTICS;
 
 SELECT                             
 u.id,
 u.username
 from users u
 left join photos p
 on u.id = p.user_id
 left join likes l
 on u.id = l.user_id
 left join comments c
 on u.id = c.user_id
 where p.user_id is null
 and l.user_id is null
 and c.user_id is null;
 
select count(*) as inactive_users
from (
select u.id
from users u
left join photos p on u.id = p.user_id
left join likes l on u.id = l.user_id
left join comments c on u.id = c.user_id
where p.user_id is null
and l.user_id is null
and c.user_id is null
) as inactive;                                      

SELECT
    u.id,
    u.username,
    u.created_at
FROM users u
WHERE NOT EXISTS (
    SELECT 1 FROM photos p
    WHERE p.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM likes l
    WHERE l.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM comments c
    WHERE c.user_id = u.id
)
ORDER BY u.created_at;

SELECT
    COUNT(*) AS inactive_users,
    MIN(u.created_at) AS oldest_account,
    MAX(u.created_at) AS newest_account
FROM users u
WHERE NOT EXISTS (
    SELECT 1 FROM photos p WHERE p.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM likes l WHERE l.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM comments c WHERE c.user_id = u.id
);

SELECT
    CASE
        WHEN created_at < '2016-10-01' THEN 'Before Oct 2016'
        ELSE 'Oct 2016 onwards'
    END AS registration_period,
    COUNT(*) AS inactive_users
FROM users u
WHERE NOT EXISTS (
    SELECT 1 FROM photos p WHERE p.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM likes l WHERE l.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM comments c WHERE c.user_id = u.id
)
GROUP BY registration_period;

SELECT
    CASE
        WHEN created_at < '2016-10-01' THEN 'Before Oct 2016'
        ELSE 'Oct 2016 onwards'
    END AS registration_period,
    COUNT(*) AS total_users
FROM users
GROUP BY registration_period;

select count(*) as total_users
from users;

select count(*) as missing_registration_dates
from users
where created_at is null;

SELECT
    COUNT(*) AS total_users,
    SUM(CASE
        WHEN created_at < '2016-10-01' THEN 1
        ELSE 0
    END) AS before_october,
    SUM(CASE
        WHEN created_at >= '2016-10-01' THEN 1
        ELSE 0
    END) AS october_onwards,
    SUM(CASE
        WHEN created_at IS NULL THEN 1
        ELSE 0
    END) AS missing_dates
FROM users;

describe user_follows;

SELECT COUNT(*) AS inactive_users_with_no_following
FROM users u
WHERE NOT EXISTS (
    SELECT 1 FROM photos p
    WHERE p.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM likes l
    WHERE l.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM comments c
    WHERE c.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM user_follows f
    WHERE f.follower_id = u.id
);                                          -----------check inactive users with no following activity-------


SELECT COUNT(*) AS inactive_users_with_no_followers
FROM users u
WHERE NOT EXISTS (
    SELECT 1 FROM photos p WHERE p.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM likes l WHERE l.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM comments c WHERE c.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM user_follows f
    WHERE f.follower_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM user_follows f
    WHERE f.followee_id = u.id
);                              ------------------- are they being followed by otheres-------------------------

SELECT
    u.id,
    u.username,
    COUNT(f.follower_id) AS total_followers
FROM users u
LEFT JOIN user_follows f
    ON u.id = f.followee_id
WHERE NOT EXISTS (
    SELECT 1 FROM photos p WHERE p.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM likes l WHERE l.user_id = u.id
)
AND NOT EXISTS (
    SELECT 1 FROM comments c WHERE c.user_id = u.id
)
GROUP BY u.id, u.username
ORDER BY total_followers DESC;   ----------------------check followers count indivitually

use social_media_analytics;

SELECT
    p.id AS photo_id,
    COALESCE(l.total_likes, 0) AS total_likes,
    COALESCE(c.total_comments, 0) AS total_comments
FROM photos p

LEFT JOIN (
    SELECT photo_id, COUNT(*) AS total_likes
    FROM likes
    GROUP BY photo_id
) l ON p.id = l.photo_id

LEFT JOIN (
    SELECT photo_id, COUNT(*) AS total_comments
    FROM comments
    GROUP BY photo_id
) c ON p.id = c.photo_id

ORDER BY total_likes ASC, total_comments ASC;    --------------analyse engegment for every photo

SELECT COUNT(*) AS photos_without_comments
FROM photos p
LEFT JOIN comments c ON p.id = c.photo_id
WHERE c.id IS NULL;                          ---------how many photis have zero comments-------

SELECT COUNT(*) AS photos_without_likes
FROM photos p
LEFT JOIN likes l ON p.id = l.photo_id
WHERE l.photo_id IS NULL;
select count(*) as total_photos
from photos;

select count(distinct photo_id)as 
potos_with_comments
from comments;                        photis with comments-----

SELECT
ROUND((35.0 / 257) * 100, 2) AS comment_engagement_percentage;           ----PERCENTAGE OF PHOTOS THAT RECIVED COMMMENTS-----

SELECT
    photo_id,
    COUNT(*) AS total_comments
FROM comments
GROUP BY photo_id
ORDER BY total_comments DESC
LIMIT 5;                            -----------HIGHEST COMMENTED PHOTOS--------

SELECT COUNT(*) AS TOTAL_COMMENTS
FROM COMMENTS;

SELECT
ROUND(1000.0 / 257, 2) AS avg_comments_per_photo;      --AVERAGE COMMMENTS PER PHOTOS--------

SELECT
    user_id,
    COUNT(*) AS photos_uploaded
FROM photos
GROUP BY user_id
ORDER BY photos_uploaded DESC
LIMIT 5;


