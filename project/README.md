# Database Project - Hotel_db
## Системийн тайлбар
Энэхүү төсөл нь Hotel_db системийн өгөгдлийн санг зохион байгуулсан болно.

Систем нь дараах үндсэн хүснэгтүүдээс бүрдэнэ:
- Guests
- Bookings
- Rooms
- Payments

Эдгээр хүснэгтүүд нь хоорондоо **Foreign Key** холбоотой бөгөөд бодит системийн өгөгдлийг хадгалах зориулалттай.
## Ашиглах заавар (Run Instructions)
Дараах дарааллаар ажиллуулна:
1. MySQL server ажиллаж байгаа эсэхийг шалгана
2. mysqlScript.sql файлыг нээнэ
3. Бүх кодыг нэг дор ажиллуулна

Үүний үр дүнд:
- Database үүснэ
- Хүснэгтүүд үүснэ
- Өгөгдөл орно
- Query-үүд ажиллана

## Файлын бүтэц
## 4-р хэсэг Онол (Security)
1. NOT NULL: Тухайн баганад заавал утга байх ёстойг заана. Хоосон (NULL) орхиж болохгүй.
UNIQUE: Тухайн баганын утгууд хоорондоо давхцах ёсгүйг заана. Гэхдээ NOT NULL гэж заагаагүй бол нэг удаа NULL утга авч болдог.
2. INNER JOIN: Зөвхөн хоёр хүснэгтэд хоёуланд нь байгаа, холбоотой өгөгдлүүдийг харуулна.
- Зөвхөн захиалгатай зочдыг харуулна
SELECT g.first_name, b.booking_id 
FROM guests g 
INNER JOIN bookings b ON g.guest_id = b.guest_id;
LEFT JOIN: Зүүн талын хүснэгтийн бүх өгөгдлийг харуулах бөгөөд баруун талын хүснэгтээс зөвхөн таарч байгаа өгөгдлийг харуулна. Таарахгүй бол NULL утга харуулна.
- Бүх өрөөг харуулна, захиалгагүй өрөөний ард NULL харагдана
SELECT r.room_number, b.booking_id 
FROM rooms r 
LEFT JOIN bookings b ON r.room_id = b.room_id;
3. Нэг хэрэглэгчид бүх эрхийг өгөх нь аюулгүй байдлын хувьд маш өндөр эрсдэлтэй:
Тухайн хэрэглэгч бүх өгөгдлийн санг устгах, эсвэл бүх хүснэгтийг цэвэрлэх эрсдэлтэй. Хэрэв тухайн хэрэглэгчийн нэвтрэх нэр, нууц үг хакеруудын гарт орвол тэд системд бүрэн хяналт тогтоож, мэдээллийг хулгайлах эсвэл өөрчлөх боломжтой болно. Системийн бүтцийг өөрчлөх эрхтэй тул бусад хэрэглэгчдийн эрхийг хасах эсвэл шинэ админ үүсгэх аюултай.
## 5-р хэсэг: Хэрэглэгч ба эрх (User & Privileges)
create user 'admin_user'@'localhost' identified by 'Root@2026';
grant all privileges on hotel_db.* to 'admin_user'@'localhost';

create user 'report_user'@'localhost' identified by 'Root@2026';
grant select on hotel_db.* to 'report_user'@'localhost';

flush privileges;

show grants for 'admin_user'@'localhost';
show grants for 'report_user'@'localhost';
## 6-р хэсэг: Backup & Restore
Terminal-аар орсон MySQL Command Line screenshot
![alt text](image.png)
![alt text](image-1.png)
![alt text](image-2.png)
![alt text](image-3.png)
![alt text](dro.png)
![alt text](restore.png)
## Оюутны мэдээлэл
- Нэр: Ч.Буянтхүү
- Код: B232270104
### GitHub Repository
Repository link:https://github.com/BuyantkhuuB232270104/Soril_1