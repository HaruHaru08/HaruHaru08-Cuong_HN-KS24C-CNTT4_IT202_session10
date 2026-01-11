use social_network_pro;

create index idx_hometown
on users (hometown);

select u.username,
       p.post_id,
       p.content
from users u
join posts p
  on u.user_id = p.user_id
where u.hometown = 'Hà Nội'
order by u.username desc
limit 10;

-- Trước khi có index
drop index idx_hometown
on users;

explain analyze
select u.username,
       p.post_id,
       p.content
from users u
join posts p
  on u.user_id = p.user_id
where u.hometown = 'Hà Nội'
order by u.username desc
limit 10;
-- Sau khi có index
create index idx_hometown
on users (hometown);

explain analyze
select u.username,
       p.post_id,
       p.content
from users u
join posts p
  on u.user_id = p.user_id
where u.hometown = 'Hà Nội'
order by u.username desc
limit 10;
