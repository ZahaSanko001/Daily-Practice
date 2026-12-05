select contest_id, round(count(distinct user_id) * 100 / (select count(user_id) from Users)::numeric, 2) as percentage from Register group by contest_id order by percentage desc, contest_id asc;
-- postgres
select contest_id, round(count(distinct user_id) * 100 / (select count(user_id) from Users), 2) as percentage from Register group by contest_id order by percentage desc, contest_id asc;
-- mysql
select contest_id, round(count(distinct user_id) * 100 * 1.0/ (select count(user_id) from Users), 2) as percentage from Register group by contest_id order by percentage desc, contest_id asc;
-- sql server