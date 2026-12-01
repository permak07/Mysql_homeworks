-- 1. Год рождения каждого клиента
select id, name, lastname, dbirth, year(dbirth) as birth_year
from clients;


-- 2. Текущий возраст клиента на сегодняшнюю дату
-- А
select id, name, lastname, dbirth,
       timestampdiff(year, dbirth, curdate()) as age_now
from clients;

-- Б
select id, name, lastname, dbirth,
       year(curdate()) - year(dbirth) as age_at_year_end
from clients;


-- 3. Полных лет клиенту на заданную дату
-- А
select id, name, lastname, dbirth,
       timestampdiff(year, dbirth, '1992-12-08') as age_on_1992_12_08
from clients;

-- Б
select id, name, lastname, dbirth,
       timestampdiff(year, dbirth, '2024-07-15') as age_on_2024_07_15
from clients;


-- 4. Клиенты, у которых планируется день рождения
-- А
select *
from (
    select id, name, lastname, dbirth,
           case
               when date_add(dbirth, interval year(curdate()) - year(dbirth) year) >= curdate()
                   then date_add(dbirth, interval year(curdate()) - year(dbirth) year)
               else date_add(dbirth, interval year(curdate()) - year(dbirth) + 1 year)
           end as next_birthday
    from clients
) as clients_with_next_birthday
where next_birthday between curdate() and date_add(curdate(), interval 7 day);

-- Б
select *
from (
    select id, name, lastname, dbirth,
           case
               when date_add(dbirth, interval year(curdate()) - year(dbirth) year) >= curdate()
                   then date_add(dbirth, interval year(curdate()) - year(dbirth) year)
               else date_add(dbirth, interval year(curdate()) - year(dbirth) + 1 year)
           end as next_birthday
    from clients
) as clients_with_next_birthday
where next_birthday between curdate() and date_add(curdate(), interval 14 day);

-- В
select *
from (
    select id, name, lastname, dbirth,
           case
               when date_add(dbirth, interval year(curdate()) - year(dbirth) year) >= curdate()
                   then date_add(dbirth, interval year(curdate()) - year(dbirth) year)
               else date_add(dbirth, interval year(curdate()) - year(dbirth) + 1 year)
           end as next_birthday
    from clients
) as clients_with_next_birthday
where next_birthday between curdate() and last_day(curdate());
