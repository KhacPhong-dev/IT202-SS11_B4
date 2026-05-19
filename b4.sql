-- IN: id, phone
-- OUT: debt, message
-- Cách 1: dùng if else kiểm tra id/phone
-- Cách 2: query linh hoạt dùng or

-- So sánh:
-- if else: dễ hiểu, code dài
-- or: ngắn gọn, khó đọc hơn
delimiter //

create procedure GetPatientDebt(
    in p_id int,
    in p_phone varchar(15),
    out p_debt decimal(10,2),
    out p_msg varchar(50)
)
begin
    if p_id is null and p_phone is null then
        set p_debt = 0;
        set p_msg = 'Lỗi: thiếu dữ liệu';

    else
        select ifnull(pi.total_due,0)
        into p_debt
        from Patients p
        join Patient_Invoices pi
        on p.patient_id = pi.patient_id
        where (p.patient_id = p_id or p.phone = p_phone)
        limit 1;

        if p_debt = 0 then
            set p_msg = 'Không tìm thấy';
        else
            set p_msg = 'Tra cứu thành công';
        end if;
    end if;
end //

delimiter ;

-- Test
call GetPatientDebt(1,null,@a,@b); select @a,@b;
call GetPatientDebt(null,'0901111222',@a,@b); select @a,@b;
call GetPatientDebt(null,null,@a,@b); select @a,@b;
call GetPatientDebt(999,null,@a,@b); select @a,@b;