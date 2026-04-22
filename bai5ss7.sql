-- Bản chất của Scalar Subquery là một truy vấn con trả về đúng 1 giá trị
-- Khi đặt trong SELECT Database tính AVG(price) một lần sau đó dùng lại cho từng dòng
-- GROUP BY sẽ gộp dữ liệu gây mất chi tiết và Scalar Subquery sẽ giữ từng dòng nên vẫn có tổng quan

-- Câu lệnh đúng 
select avg(price)
from Courses;

select title, price, 
	price - (
        select avg(price)
		from Courses
    )as Price_Difference
from Courses;