create table user_account(
                             user_id int primary key,
                             user_name varchar(25),
                             full_name varchar(50),
                             gender varchar(10),
                             age integer,
                             phoneNumber integer,
                             nationality varchar(25)
);
insert into user_account(user_id,user_name,full_name,gender,age,phoneNumber,nationality)
values (1,'juliaineza1@gmail.com','INEZA TETA Julia','female',18,0788429954,'Rwandan'),
       (2,'umuhirenadia2@gmail.com','UMUHIRE CLAIRE Nadia','female',18,0788429964,'Rwandan'),
       (3,'soniauwase3@gmail.com','UMUTONI UWASE Sonia','female',18,0788429224,'Rwandan')
;
create table post(
    post_id int primary key,
    post_name varchar(25),
    caption varchar(50),
    bio varchar(50)
)
insert into post(post_id,post_name,caption,bio)
    values (1,'Daily Routine','#Swimming #Hiking','#newProfile'),
           (2,'Hair Routine','#Ingridients','#newProfile'),
            (3,'cooking Routine','#Ingridients #Spicies','#newProfile')
;











create table likes(
                      like_id int primary key,
                      user_id int,
                      post_id int,
                      foreign key (user_id)references user_account(user_id),
                      foreign key(post_id) references post(post_id)
);
insert into likes(like_id,user_id,post_id)
values(101,1,1)
    (102,2,2),
(103,3,3),
(104,4,4)
;



select user_name,post_name from user_account
                                    INNER JOIN likes ON user_account.user_id = likes.user_id
                                    INNER JOIN post ON post.post_id = likes.post_id;
SELECT
    user_account.user_name,
    COUNT(likes.like_id) AS total_likes,
    COUNT(DISTINCT post.post_id) AS total_posts
FROM user_account
         INNER JOIN likes ON user_account.user_id = likes.user_id
         INNER JOIN post ON post.post_id = likes.post_id
GROUP BY user_account.user_name;