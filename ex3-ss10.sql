-- bảng khoa
create table departments (
    dept_id int primary key,
    dept_name varchar(100)
);

-- bảng hóa đơn (kết nối bệnh nhân và khoa)
-- lưu ý: bảng patients được giả định đã tồn tại từ các bài trước
create table invoices (
    invoice_id int primary key,
    patient_id int,
    dept_id int,
    amount decimal(10, 2),
    foreign key (dept_id) references departments(dept_id)
);

-- chèn dữ liệu mẫu
insert into departments values (1, 'nội'), (2, 'ngoại');
insert into invoices values 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);

create view department_revenue_view as
select 
    d.dept_name,
    count(distinct i.patient_id) as total_patients,
    sum(i.amount) as total_revenue
from departments d
left join invoices i on d.dept_id = i.dept_id
group by d.dept_name;

select * from department_revenue_view;

update department_revenue_view 
set total_revenue = 5000.00 
where dept_name = 'nội';