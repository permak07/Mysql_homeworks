-- Упражнение 1

-- 1. Подсчет количества клиентов

-- а) общее количество клиентов
select count(*) as total_clients
from clients;

-- +---------------+
-- | total_clients |
-- +---------------+
-- |           378 |
-- +---------------+

-- б) количество клиентов старше 1990 года рождения
select count(*) as clients_before_1990
from clients
where year(dbirth) < 1990;

-- +---------------------+
-- | clients_before_1990 |
-- +---------------------+
-- |                 332 |
-- +---------------------+

-- в) количество клиентов с именами thomas, barbara, willie
select count(*) as thomas_count
from clients
where name = 'thomas';

-- +--------------+
-- | thomas_count |
-- +--------------+
-- |            5 |
-- +--------------+

select count(*) as barbara_count
from clients
where name = 'barbara';

-- +---------------+
-- | barbara_count |
-- +---------------+
-- |             2 |
-- +---------------+

select count(*) as willie_count
from clients
where name = 'willie';

-- +--------------+
-- | willie_count |
-- +--------------+
-- |            1 |
-- +--------------+

-- 2. Подсчет количества клиентов по годам рождения

-- а) количество клиентов по каждому году рождения
select year(dbirth) as birth_year, count(*) as clients_count
from clients
group by year(dbirth)
order by birth_year;

-- +------------+---------------+
-- | birth_year | clients_count |
-- +------------+---------------+
-- |       1930 |             6 |
-- |       1931 |             1 |
-- |       1932 |             6 |
-- |       1933 |             3 |
-- |       1934 |             5 |
-- |       1935 |             9 |
-- |       1936 |             6 |
-- |       1937 |             7 |
-- |       1938 |             2 |
-- |       1939 |             4 |
-- |       1940 |             4 |
-- |       1941 |             5 |
-- |       1942 |             5 |
-- |       1943 |             5 |
-- |       1944 |             3 |
-- |       1945 |             5 |
-- |       1947 |             6 |
-- |       1948 |             4 |
-- |       1949 |             7 |
-- |       1950 |             3 |
-- |       1951 |             8 |
-- |       1952 |             5 |
-- |       1953 |             4 |
-- |       1954 |             5 |
-- |       1955 |            10 |
-- |       1956 |             5 |
-- |       1957 |             6 |
-- |       1958 |             5 |
-- |       1959 |             4 |
-- |       1960 |             2 |
-- |       1961 |             7 |
-- |       1962 |             5 |
-- |       1963 |             6 |
-- |       1964 |             5 |
-- |       1965 |             8 |
-- |       1966 |             4 |
-- |       1967 |            12 |
-- |       1968 |            10 |
-- |       1969 |             4 |
-- |       1970 |             6 |
-- |       1971 |             5 |
-- |       1972 |            12 |
-- |       1973 |             9 |
-- |       1974 |             5 |
-- |       1975 |             6 |
-- |       1976 |             5 |
-- |       1977 |             5 |
-- |       1978 |             4 |
-- |       1979 |             7 |
-- |       1980 |             3 |
-- |       1981 |             8 |
-- |       1982 |             9 |
-- |       1983 |             4 |
-- |       1984 |             4 |
-- |       1985 |             7 |
-- |       1986 |             7 |
-- |       1987 |             3 |
-- |       1988 |             6 |
-- |       1989 |             6 |
-- |       1990 |             2 |
-- |       1991 |             4 |
-- |       1992 |             5 |
-- |       1993 |             6 |
-- |       1994 |             2 |
-- |       1995 |             2 |
-- |       1996 |            10 |
-- |       1997 |             6 |
-- |       1998 |             5 |
-- |       1999 |             4 |
-- +------------+---------------+

-- б) количество клиентов по году рождения среди мужчин и женщин
select year(dbirth) as birth_year, gender, count(*) as clients_count
from clients
group by year(dbirth), gender
order by birth_year, gender;

-- +------------+--------+---------------+
-- | birth_year | gender | clients_count |
-- +------------+--------+---------------+
-- |       1930 | M      |             5 |
-- |       1930 | F      |             1 |
-- |       1931 | M      |             1 |
-- |       1932 | M      |             3 |
-- |       1932 | F      |             3 |
-- |       1933 | M      |             1 |
-- |       1933 | F      |             2 |
-- |       1934 | M      |             3 |
-- |       1934 | F      |             2 |
-- |       1935 | M      |             3 |
-- |       1935 | F      |             6 |
-- |       1936 | M      |             4 |
-- |       1936 | F      |             2 |
-- |       1937 | M      |             4 |
-- |       1937 | F      |             3 |
-- |       1938 | M      |             1 |
-- |       1938 | F      |             1 |
-- |       1939 | F      |             4 |
-- |       1940 | M      |             3 |
-- |       1940 | F      |             1 |
-- |       1941 | M      |             1 |
-- |       1941 | F      |             4 |
-- |       1942 | M      |             3 |
-- |       1942 | F      |             2 |
-- |       1943 | M      |             4 |
-- |       1943 | F      |             1 |
-- |       1944 | M      |             3 |
-- |       1945 | M      |             2 |
-- |       1945 | F      |             3 |
-- |       1947 | M      |             2 |
-- |       1947 | F      |             4 |
-- |       1948 | M      |             2 |
-- |       1948 | F      |             2 |
-- |       1949 | M      |             6 |
-- |       1949 | F      |             1 |
-- |       1950 | M      |             2 |
-- |       1950 | F      |             1 |
-- |       1951 | M      |             4 |
-- |       1951 | F      |             4 |
-- |       1952 | M      |             3 |
-- |       1952 | F      |             2 |
-- |       1953 | M      |             2 |
-- |       1953 | F      |             2 |
-- |       1954 | M      |             3 |
-- |       1954 | F      |             2 |
-- |       1955 | M      |             6 |
-- |       1955 | F      |             4 |
-- |       1956 | M      |             2 |
-- |       1956 | F      |             3 |
-- |       1957 | M      |             2 |
-- |       1957 | F      |             4 |
-- |       1958 | M      |             3 |
-- |       1958 | F      |             2 |
-- |       1959 | M      |             1 |
-- |       1959 | F      |             3 |
-- |       1960 | M      |             1 |
-- |       1960 | F      |             1 |
-- |       1961 | M      |             7 |
-- |       1962 | M      |             2 |
-- |       1962 | F      |             3 |
-- |       1963 | M      |             5 |
-- |       1963 | F      |             1 |
-- |       1964 | M      |             5 |
-- |       1965 | M      |             4 |
-- |       1965 | F      |             4 |
-- |       1966 | M      |             2 |
-- |       1966 | F      |             2 |
-- |       1967 | M      |             7 |
-- |       1967 | F      |             5 |
-- |       1968 | M      |             4 |
-- |       1968 | F      |             6 |
-- |       1969 | M      |             2 |
-- |       1969 | F      |             2 |
-- |       1970 | M      |             3 |
-- |       1970 | F      |             3 |
-- |       1971 | M      |             2 |
-- |       1971 | F      |             3 |
-- |       1972 | M      |             5 |
-- |       1972 | F      |             7 |
-- |       1973 | M      |             5 |
-- |       1973 | F      |             4 |
-- |       1974 | M      |             3 |
-- |       1974 | F      |             2 |
-- |       1975 | M      |             1 |
-- |       1975 | F      |             5 |
-- |       1976 | M      |             1 |
-- |       1976 | F      |             4 |
-- |       1977 | M      |             3 |
-- |       1977 | F      |             2 |
-- |       1978 | M      |             2 |
-- |       1978 | F      |             2 |
-- |       1979 | M      |             5 |
-- |       1979 | F      |             2 |
-- |       1980 | M      |             2 |
-- |       1980 | F      |             1 |
-- |       1981 | M      |             4 |
-- |       1981 | F      |             4 |
-- |       1982 | M      |             4 |
-- |       1982 | F      |             5 |
-- |       1983 | M      |             3 |
-- |       1983 | F      |             1 |
-- |       1984 | M      |             4 |
-- |       1985 | M      |             4 |
-- |       1985 | F      |             3 |
-- |       1986 | M      |             5 |
-- |       1986 | F      |             2 |
-- |       1987 | M      |             2 |
-- |       1987 | F      |             1 |
-- |       1988 | M      |             4 |
-- |       1988 | F      |             2 |
-- |       1989 | M      |             2 |
-- |       1989 | F      |             4 |
-- |       1990 | F      |             2 |
-- |       1991 | M      |             1 |
-- |       1991 | F      |             3 |
-- |       1992 | M      |             4 |
-- |       1992 | F      |             1 |
-- |       1993 | M      |             5 |
-- |       1993 | F      |             1 |
-- |       1994 | M      |             1 |
-- |       1994 | F      |             1 |
-- |       1995 | F      |             2 |
-- |       1996 | M      |             6 |
-- |       1996 | F      |             4 |
-- |       1997 | M      |             4 |
-- |       1997 | F      |             2 |
-- |       1998 | M      |             2 |
-- |       1998 | F      |             3 |
-- |       1999 | M      |             1 |
-- |       1999 | F      |             3 |
-- +------------+--------+---------------+

-- 3. Подсчет количества клиентов по месяцам рождения
select month(dbirth) as birth_month, count(*) as clients_count
from clients
group by month(dbirth)
order by birth_month;

-- +-------------+---------------+
-- | birth_month | clients_count |
-- +-------------+---------------+
-- |           1 |            33 |
-- |           2 |            28 |
-- |           3 |            31 |
-- |           4 |            36 |
-- |           5 |            39 |
-- |           6 |            27 |
-- |           7 |            36 |
-- |           8 |            37 |
-- |           9 |            27 |
-- |          10 |            27 |
-- |          11 |            31 |
-- |          12 |            26 |
-- +-------------+---------------+

-- 4. Подсчет возраста клиентов

-- а) средний возраст всех клиентов
select avg(timestampdiff(year, dbirth, curdate())) as average_age
from clients;

-- +-------------+
-- | average_age |
-- +-------------+
-- |     60.6508 |
-- +-------------+

-- б) минимальный возраст
select min(timestampdiff(year, dbirth, curdate())) as min_age
from clients;

-- +---------+
-- | min_age |
-- +---------+
-- |      27 |
-- +---------+

-- в) максимальный возраст
select max(timestampdiff(year, dbirth, curdate())) as max_age
from clients;

-- +---------+
-- | max_age |
-- +---------+
-- |      96 |
-- +---------+

-- 5. Уникальные имена клиентов по периодам рождения

-- а) с 1960 по 1969 год
select distinct name
from clients
where year(dbirth) between 1960 and 1969
order by name;

-- +-------------+
-- | name        |
-- +-------------+
-- | Ahti        |
-- | Alan        |
-- | Alec        |
-- | Amos        |
-- | Arthur      |
-- | Barbara     |
-- | Bennie      |
-- | Betty       |
-- | Beverly     |
-- | Bryan       |
-- | Carrie      |
-- | Cheryl      |
-- | Christopher |
-- | Clark       |
-- | Clinton     |
-- | David       |
-- | Donna       |
-- | Douglas     |
-- | Elidia      |
-- | Elizabeth   |
-- | Enid        |
-- | Ethel       |
-- | Francine    |
-- | Irene       |
-- | Jeff        |
-- | Jeffrey     |
-- | Jim         |
-- | John        |
-- | Jonas       |
-- | Joseph      |
-- | Juri        |
-- | Kenneth     |
-- | Kevin       |
-- | Kristel     |
-- | Kurt        |
-- | Lewis       |
-- | Linda       |
-- | Loretta     |
-- | Michael     |
-- | Michelle    |
-- | Nicholas    |
-- | Olive       |
-- | Phyllis     |
-- | Ronald      |
-- | Rosemary    |
-- | Ruth        |
-- | Sharon      |
-- | Sirje       |
-- | Sten        |
-- | Steven      |
-- | Susan       |
-- | Terry       |
-- | Thomas      |
-- | Walter      |
-- +-------------+

-- б) с 1970 по 1979 год
select distinct name
from clients
where year(dbirth) between 1970 and 1979
order by name;

-- +-------------+
-- | name        |
-- +-------------+
-- | Allison     |
-- | Amy         |
-- | Anne        |
-- | Austin      |
-- | Brandon     |
-- | Carol       |
-- | Charles     |
-- | Christine   |
-- | Christopher |
-- | Clarissa    |
-- | Cora        |
-- | Corinna     |
-- | Daniel      |
-- | Dennis      |
-- | Devin       |
-- | Dianne      |
-- | Eddie       |
-- | Erica       |
-- | Ester       |
-- | Ethel       |
-- | Inge        |
-- | Jan         |
-- | Janet       |
-- | Janice      |
-- | Jean        |
-- | Jeffrey     |
-- | Jennifer    |
-- | Jessica     |
-- | Jesus       |
-- | Kaarel      |
-- | Kaja        |
-- | Karen       |
-- | Kati        |
-- | Kellie      |
-- | Kelly       |
-- | Krista      |
-- | Lawrence    |
-- | Marcus      |
-- | Mari        |
-- | Maria       |
-- | Mart        |
-- | Michael     |
-- | Micheal     |
-- | Nancy       |
-- | Nicholas    |
-- | Patrick     |
-- | Peep        |
-- | Priit       |
-- | Randy       |
-- | Rick        |
-- | Ricky       |
-- | Robert      |
-- | Ruby        |
-- | Scott       |
-- | Shirley     |
-- | Siret       |
-- | Tammy       |
-- | Tara        |
-- | Terry       |
-- | Tom         |
-- | Whitney     |
-- +-------------+

-- в) с 1980 по 1989 год
select distinct name
from clients
where year(dbirth) between 1980 and 1989
order by name;

-- +-----------+
-- | name      |
-- +-----------+
-- | Alan      |
-- | Arthur    |
-- | Beverly   |
-- | Brandi    |
-- | Carly     |
-- | Charles   |
-- | Chase     |
-- | Cindy     |
-- | David     |
-- | Dawn      |
-- | Donna     |
-- | Douglas   |
-- | Eric      |
-- | Frank     |
-- | Glenda    |
-- | Guillermo |
-- | Humberto  |
-- | Irving    |
-- | Janet     |
-- | Jason     |
-- | Jennifer  |
-- | Jerry     |
-- | Jesus     |
-- | Joan      |
-- | Jodie     |
-- | John      |
-- | Kimberly  |
-- | Korey     |
-- | Linda     |
-- | Lucile    |
-- | Lupe      |
-- | Mary      |
-- | Michael   |
-- | Miranda   |
-- | Ray       |
-- | Raymond   |
-- | Renae     |
-- | Richard   |
-- | Rick      |
-- | Robert    |
-- | Ronald    |
-- | Rosemary  |
-- | Sam       |
-- | Samuel    |
-- | Sandra    |
-- | Stephen   |
-- | Steven    |
-- | Thomas    |
-- | Tom       |
-- | Tomasa    |
-- | Willie    |
-- | Zenaida   |
-- +-----------+

-- г) с 1990 по 1999 год
select distinct name
from clients
where year(dbirth) between 1990 and 1999
order by name;

-- +-----------+
-- | name      |
-- +-----------+
-- | Alphonso  |
-- | Anthony   |
-- | Betsy     |
-- | Booker    |
-- | Brandy    |
-- | Carl      |
-- | Christian |
-- | Christine |
-- | Clarice   |
-- | Connie    |
-- | Curtis    |
-- | Deborah   |
-- | Edward    |
-- | Elise     |
-- | Elsie     |
-- | Emily     |
-- | Evelyn    |
-- | Fred      |
-- | George    |
-- | Goldie    |
-- | James     |
-- | Janet     |
-- | Jeffrey   |
-- | Jodie     |
-- | johanna   |
-- | Jonathan  |
-- | Jose      |
-- | Keith     |
-- | Laura     |
-- | Lowell    |
-- | Marie     |
-- | Merlin    |
-- | Morgan    |
-- | Peggy     |
-- | Penny     |
-- | Rae       |
-- | Raymond   |
-- | Reina     |
-- | Richard   |
-- | Robert    |
-- | Salvatore |
-- | Sherrie   |
-- | Stephen   |
-- | Tom       |
-- +-----------+

-- 6. Подсчет количества мужчин и женщин по периодам рождения

-- а) с 1940 по 1949 год
select gender, count(*) as clients_count
from clients
where year(dbirth) between 1940 and 1949
group by gender;

-- +--------+---------------+
-- | gender | clients_count |
-- +--------+---------------+
-- | M      |            26 |
-- | F      |            18 |
-- +--------+---------------+

-- б) с 1950 по 1959 год
select gender, count(*) as clients_count
from clients
where year(dbirth) between 1950 and 1959
group by gender;

-- +--------+---------------+
-- | gender | clients_count |
-- +--------+---------------+
-- | M      |            28 |
-- | F      |            27 |
-- +--------+---------------+

-- в) с 1960 по 1969 год
select gender, count(*) as clients_count
from clients
where year(dbirth) between 1960 and 1969
group by gender;

-- +--------+---------------+
-- | gender | clients_count |
-- +--------+---------------+
-- | F      |            24 |
-- | M      |            39 |
-- +--------+---------------+

-- г) с 1970 по 1979 год
select gender, count(*) as clients_count
from clients
where year(dbirth) between 1970 and 1979
group by gender;

-- +--------+---------------+
-- | gender | clients_count |
-- +--------+---------------+
-- | F      |            34 |
-- | M      |            30 |
-- +--------+---------------+

-- Упражнение 2

-- 2. Подсчет суммы хитов и загрузок

-- а) сумма хитов и загрузок по каждому дню
select date, sum(hits) as total_hits, sum(loads) as total_loads
from stats
group by date
order by date;

-- б) сумма хитов и загрузок по каждой стране
select country, sum(hits) as total_hits, sum(loads) as total_loads
from stats
group by country
order by country;

-- в) сумма хитов и загрузок по каждому дню по каждой стране
select date, country, sum(hits) as total_hits, sum(loads) as total_loads
from stats
group by date, country
order by date, country;


-- 3. Среднее значение хитов

-- а) среднее количество хитов по дням
select date, avg(hits) as average_hits
from stats
group by date
order by date;

-- б) среднее количество хитов по странам
select country, avg(hits) as average_hits
from stats
group by country
order by country;


-- 4. Среднее значение загрузок

-- а) среднее количество загрузок по дням
select date, avg(loads) as average_loads
from stats
group by date
order by date;

-- б) среднее количество загрузок по странам
select country, avg(loads) as average_loads
from stats
group by country
order by country;


-- 5. Максимальное и минимальное значение загрузок

-- а) максимальное и минимальное количество загрузок по дням
select date, max(loads) as max_loads, min(loads) as min_loads
from stats
group by date
order by date;

-- б) максимальное и минимальное количество загрузок по странам
select country, max(loads) as max_loads, min(loads) as min_loads
from stats
group by country
order by country;


-- 6. Конверсия по каждому дню
select date, sum(hits) as total_hits, sum(loads) as total_loads,
       round(sum(hits) / sum(loads), 2) as conversion
from stats
group by date
order by date;


-- 7. День с максимальной конверсией
select date, sum(hits) as total_hits, sum(loads) as total_loads,
       round(sum(hits) / sum(loads), 2) as conversion
from stats
group by date
order by conversion desc
limit 1;


-- 8. Топ-5 стран с максимальной конверсией
select country, sum(hits) as total_hits, sum(loads) as total_loads,
       round(sum(hits) / sum(loads), 2) as conversion
from stats
group by country
order by conversion desc
limit 5;