create database SQLDDl;
use SQLDDl;

create table sessions(
	session_id int primary key not null,
    session_title varchar(150) not null,
    session_description varchar(255),
	session_status tinyint default 0
);

create table lessons(
	lesson_id int primary key,
    lesson_title varchar(150) not null,
    lesson_content text,
    lesson_status tinyint not null,
    session_id int,
	foreign key(session_id) references sessions(session_id)
);

-- câu 1 tạo 2 bảng, thêm cột duration, chỉnh kiểu dữ liệu lesson_content
alter table lessons
add column duration int ;

-- câu 2 thêm dữ liệu 
insert into  sessions(session_id, session_title, session_description, session_status)
values
	(1, 'lập trình', ' mô tả1', default),
	(2, 'quản trị', ' mô tả2', 1);
    
insert into  lessons(lesson_id, lesson_title, lesson_content, lesson_status, session_id,duration)
values
	(1, 'SQl', 'một hai ba',  1,1, 45),
    (2, 'cơ sở dữ liệu ', 'bốn năm sáu',  0,2, 45),
    (3, 'Js', 'JavaScript là một trong những ngôn ngữ lập trình quan trọng và phổ biến nhất hiện nay, đặc biệt trong lĩnh vực phát triển web. Đây là ngôn ngữ giúp tạo ra sự tương tác cho các trang web, từ những hiệu ứng đơn giản như hiển thị thông báo đến các ứng dụng phức tạp như quản lý dữ liệu hay trò chơi trực tuyến. Khi học JavaScript, người học không chỉ cần nắm vững cú pháp mà còn phải hiểu cách tư duy logic và xử lý vấn đề.
Ban đầu, JavaScript có thể gây khó khăn vì có nhiều khái niệm như biến, hàm, mảng, đối tượng hay sự kiện. Tuy nhiên, nếu luyện tập thường xuyên và áp dụng vào các bài toán thực tế, người học sẽ dần quen và cải thiện kỹ năng. Ngoài ra, việc kết hợp JavaScript với HTML và CSS sẽ giúp tạo ra các trang web hoàn chỉnh, thân thiện với người dùng.
Một điểm quan trọng khi học JavaScript là không nên chỉ học lý thuyết mà cần thực hành nhiều, ví dụ như xây dựng các dự án nhỏ như form đăng nhập, quản lý danh sách hay lịch học. Bên cạnh đó, việc đọc code của người khác và tìm hiểu tài liệu trên internet cũng giúp nâng cao trình độ nhanh chóng. Tóm lại, JavaScript là một môn học cần sự kiên trì và thực hành liên tục để đạt kết quả tốt.',  1,2, 45);

-- câu 3 lấy dữ liệu 
-- lấy tất cả lession ko dùng *
select lesson_id, lesson_title, lesson_content, lesson_status
from lessons;

-- lấy lession teo seasion_id
select lesson_id, lesson_title, lesson_content, lesson_status
from lessons
where session_id = 1;

-- lấy leesion trạng thái 1
select lesson_id, lesson_title, lesson_content, lesson_status
from lessons
where lesson_status = 1;

-- lấy danh sách lesson_title
select lesson_title
from lessons;
    
-- câu 4 cập nhật update
-- cập nhật tên
update lessons
set lesson_title = 'HTML cơ bản'
where lesson_id = 1;

-- cập nhật trạng thái theo session
update lessons
set lesson_status = 0
where session_id = 2;


-- câu 5 xóa 
delete from lessons where session_id = 1;

delete from sessions where session_id = 1;
-- nếu xóa seasion sẽ làm mất hết dữ liệu ở bảng con là lession bởi bảng con đang tồn tại và phụ thuộc vào bảng chính


