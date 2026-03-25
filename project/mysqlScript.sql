-- Hotel_db nertei database neeh
create database hotel_db;
-- hotel_db database ruuge oroh
use hotel_db;
-- guests nertei husnegt uusgeh ene in uilchluulegchdiin medeelel oroh ystoi uchir ner utasnii dugaar oruulaw
create table guests (
    guest_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    phone varchar(20) not null
);
-- ymr negen aldaa garwl ustgad dahin buteeh zorilgor husnegt ustgah comand bichiw
drop table guests;
-- rooms buyu uruunuud nertei husnegt uusgew uund uruunii dugaar mun tedniig 1es ehlen tooloh roomid oruulsan, neg udriin unenii utgig decimalar oruulsan uchir in butarhai too hadgaldag uchir
create table rooms (
    room_id int auto_increment primary key,
    room_number varchar(10) not null unique,
    price_per_night decimal(10, 2) not null
);
-- ymr negen aldaa garwl ustgad dahin buteeh zorilgor husnegt ustgah comand bichiw
drop table rooms;
-- bookings nertei husnegt uusgew ene in ali uilchluulegch ali uruund orsnig temdegleh zorilgotoi husnegt ym mun uund orson ognoo bolon garsan ognoog oruulsan guestid bolon roomid-g gadaad tulhuur ashiglan uur husnegtees awsn
create table bookings (
    booking_id int auto_increment primary key,
    guest_id int not null,
    room_id int not null,
    check_in_date date not null,
    check_out_date date not null,
    foreign key (guest_id) references guests(guest_id),
    foreign key (room_id) references rooms(room_id)
);
-- ymr negen aldaa garwl ustgad dahin buteeh zorilgor husnegt ustgah comand bichiw
drop table bookings;
-- payments husnegt uusgew ene in tulburiin husnegt buyu hezee tulsun ymr argaar tulsun geh zuilsiig temdeglne
create table payments (
    payment_id int auto_increment primary key,
    booking_id int not null,
    amount decimal(10, 2) not null,
    payment_date date,
    payment_method varchar(50),
    foreign key (booking_id) references bookings(booking_id)
);
-- ymr negen aldaa garwl ustgad dahin buteeh zorilgor husnegt ustgah comand bichiw
drop table payments;
-- guests husnegted utga oruulj baina
insert into guests (first_name, last_name, phone) values 
('bold', 'bat', '99112233'),
('saraa', 'suhee', '88112233'),
('dorj', 'gerel', '95112233');
-- rooms husnegted utga oruulj baina
insert into rooms (room_number, price_per_night) values 
('101', 120000.00),
('201', 180000.00),
('301', 250000.00);
-- bookings husnegted utga oruulj baina
insert into bookings (guest_id, room_id, check_in_date, check_out_date) values 
(1, 1, '2024-06-01', '2026-06-03'),
(2, 2, '2024-06-05', '2026-06-10'),
(3, 3, '2024-06-15', '2026-06-16');
-- payments husnegted utga oruulj baina
insert into payments (booking_id, amount, payment_date, payment_method) values 
(1, 240000.00, '2026-06-01', 'belen'),
(2, 900000.00, '2026-06-05', 'card'),
(3, 250000.00, '2026-06-15', 'shiljuulne');
-- Зочин, өрөө, захиалгын огноог хамтад нь харуулах
SELECT 
    g.first_name, 
    g.last_name, 
    r.room_number, 
    b.check_in_date
FROM bookings b
JOIN guests g ON b.guest_id = g.guest_id
JOIN rooms r ON b.room_id = r.room_id;
-- Өрөө бүр хэдэн удаа захиалагдсан
SELECT 
    r.room_number, 
    COUNT(b.booking_id) AS booking_count
FROM rooms r
LEFT JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_id, r.room_number;
--  Хамгийн их захиалагдсан өрөөг олох
SELECT 
    r.room_number, 
    COUNT(b.booking_id) AS total_bookings
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id
GROUP BY r.room_id, r.room_number
ORDER BY total_bookings DESC
LIMIT 1;
-- 2 ба түүнээс дээш удаа захиалга хийсэн зочид
SELECT 
    g.first_name, 
    g.last_name, 
    COUNT(b.booking_id) AS visit_count
FROM bookings b
JOIN guests g ON b.guest_id = g.guest_id
GROUP BY g.guest_id, g.first_name, g.last_name
HAVING COUNT(b.booking_id) >= 2;
-- admin_user nertei user uusgej baina mun password in Root@2026
create user 'admin_user'@'localhost' identified by 'Root@2026';
-- admin_usert buh erhiig olgoj baina.
grant all privileges on hotel_db.* to 'admin_user'@'localhost';
-- report_user nertei user uusgej baina mun password in Root@2027
create user 'report_user'@'localhost' identified by 'Root@2027';
-- mun tuund zuwhun select buyu harah erh l olgoj baina
grant select on hotel_db.* to 'report_user'@'localhost';
-- erh batlah
flush privileges;
-- admin_user ymr erhteig harj baina
show grants for 'admin_user'@'localhost';
-- report_user ymr erhteig harj baina
show grants for 'report_user'@'localhost';
