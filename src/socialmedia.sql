--STEP 1: CREATE TABLES
create table instagram_user(
                               user_id int primary key,
                               username varchar(20)
);
create table post(
                     post_id int primary key not null,
                     content varchar(50) not null,
                     user_id int,
                     foreign key (user_id) references instagram_user(user_id)
);

create table likes(
                      comment varchar(50) not null,
                      user_id int,
                      post_id int,
                      foreign key (user_id) references instagram_user(user_id),
                      foreign key (post_id) references post(post_id)
)




-- STEP 2: Inserting data
insert into instagram_user values
                               (1,'delucie_lynx'),
                               (2,'guesslucie'),
                               (3,'nerli_mich'),
                               (4,'iliza_.'),
                               (5,'celci_e.')

insert into post values
    (1,'green dress',4),
    (2,'flower garden',5),
    (3,'blue pants',4),
    (4,'baby girl',1),
    (5,'girl standing',2),
    (6,'men shirts',4),
    (7,'ferrari car',3)


insert into likes values
    ('beatiful!',1,5),
    ('nice',3,2),
    ('pretty!',4,3),
    ('magnificent!',1,1),
    ('jaw drop!',1,4),
    ('pwettyyy!',2,5),
    ('magnificent!',5,5),
    ('OMGG!',4,4),
    ('woow!',2,4)


-- STEP 3:  displaying Total Likes Per Post
select
    instagram_user.username as account_owner,
    post.content post_content,
    count(likes.post_id) as total_likes
from post
         join instagram_user on post.user_id = instagram_user.user_id
         left join likes on post.post_id = likes.post_id
group by post.post_id, instagram_user.username, post.content;
