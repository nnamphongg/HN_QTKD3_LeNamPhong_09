create database footballmanagement;
use footballmanagement;

create table players(
player_id varchar(10) primary key,
full_name varchar(100) not null,
dob date,
positon ENUM('ThuMon', 'HauVe', 'TienVe', 'TienDao'),
number int
);

create table matchs(
match_id varchar(10) primary key,
match_name varchar(100) not null,
match_date date,
stadium varchar(100)
);

create table matchperformance(
player_Id varchar(10), 
match_Id varchar(10),
minutes_played int,
goals int
);

alter table matchperformance
add foreign key(player_id) references players(player_id),
add foreign key(match_id) references matchs(match_id);

insert into players(player_id, full_name, dob, position, number)
values
('CT01', 'Dang Van Lam', '1993-08-13', 'ThuMon', 1),
('CT02', 'Que Ngoc Hai', '1993-05-15', 'HauVe', 3),
('CT03', 'Nguyen Quang Hai', '1997-04-12', 'TienVe', 19),
('CT04', 'Nguyen Tien Linh', '1997-10-20', 'TienDao', 22),
('CT05', 'Do Hung Dung', '1993-09-08', 'TienVe', 8);

insert into matchs(match_id, match_name, match_date, stadium)
values
('TD01', 'Viet Nam - Thai Lan', '2023-01-13', 'My Dinh'),
('TD02', 'Viet Nam - Indonesia', '2023-01-09', 'My Dinh'),
('TD03', 'Viet Nam - Malaysia', '2022-12-27', 'My Dinh');

insert into matchperformance(player_id, match_id, minutes_played, goals)
values
('CT01', 'TD01', 90, 0),
('CT03', 'TD01', 85, 1),
('CT04', 'TD01', 90, 1),
('CT02', 'TD02', 90, 0),
('CT04', 'TD02', 70, 2),
('CT03', 'TD03', 90, 1),
('CT05', 'TD03', 60, 0);

update matchs set match_id = 'TD01'
where stadium = 'Thammasat';
update matchperformance set player_id = 'CT04'
where match_id = 'TD02' and goals = '3';
delete from matchs
where player_id = 'CT05'
and match_id = 'TD03';

select player_id, full_name, position from players
where position = 'TienDao';
select match_name, match_date from matchs
where stadium = 'My Dinh';
select player_id, match_id, goals from matchperformance
where goals = '1';


