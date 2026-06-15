
-- Query 1
select match_id, fixture,base_ticket_price
from Matches
where tournament_category = 'Champions League' and match_status = 'Available'


-- Query 2
select user_id, full_name,email
from users
where full_name Ilike 'Tanvir%' or full_name Ilike '%Haque';


-- Query 3
select booking_id,user_id, match_id,
coalesce(payment_status,'Action Required') as systematic_status
from bookings
where payment_status is null;


-- Query 4
select booking_id, full_name, fixture, total_cost
from bookings
inner join users on bookings.user_id = users.user_id
inner join matches on bookings.match_id = matches.match_id;


-- Query 5
select Users.user_id, Users.full_name, Bookings.booking_id
from users
left join bookings on users.user_id = bookings.user_id;


-- Query 6
select booking_id, match_id, total_cost
from bookings
where total_cost > (
  select avg(total_cost) from bookings
)


-- Query 7
select match_id,fixture,base_ticket_price
from matches
order by base_ticket_price desc
limit 2 offset 1;