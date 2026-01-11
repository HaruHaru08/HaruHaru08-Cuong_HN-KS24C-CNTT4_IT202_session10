use social_network_pro;

select * from users;
select * from posts;
select * from friends;
create index IDX_username on users(username);

-- -----------
create view view_user_activity_2
as
select us.full_name,count(p.post_id) as 'Total posts',
count(f.friend_id) as 'Total friends'
from users us join posts p on us.user_id=p.user_id
join friends f on us.user_id = f.user_id
where f.status = 'accepted'
group by us.user_id;

-- -----------
create view view_user_activity
as
select us.full_name,count(p.post_id) as 'Total posts',
count(f.friend_id) as 'Total friends'
from users us join posts p on us.user_id=p.user_id
join friends f on us.user_id = f.user_id
group by us.user_id 
having count(p.post_id)>0
order by count(p.post_id) desc;

select * from view_user_activity;

-- ---------------------
alter view view_user_activity
as
select us.full_name,count(p.post_id) as 'Total posts',
count(f.friend_id) as 'Total friends',
case when count(f.friend_id)>5 then 'Nhiều bạn bè'
when count(f.friend_id)>=2 and count(f.friend_id)<=5 then 'Vừa đủ bạn bè'
when count(f.friend_id)<2 then 'Its bạn bè' end as 'friend_description',
case when count(p.post_id)>10 then count(p.post_id)*1.1
when count(p.post_id)>=5 and count(p.post_id)<=10 then count(p.post_id)
when count(p.post_id)<5 then count(p.post_id)*0.9 end as 'post_activity_score'
from users us join posts p on us.user_id=p.user_id
join friends f on us.user_id = f.user_id
group by us.user_id 
having count(p.post_id)>0
order by count(p.post_id) desc;