-- Tạo bảng
create table order_detail
(
    id           serial primary key,
    order_id     int,
    product_name varchar(100),
    quantity     int,
    unit_price   numeric(10, 2)
);

-- Insert dữ liệu
insert into order_detail (order_id, product_name, quantity, unit_price)
values (1, 'Táo', 3,10000),
       (1, 'Lê', 5, 8000),
       (2, 'Mận', 10, 3000),
       (3, 'Hồng', 2, 12000);

-- Tạo thủ tục
create or replace procedure calculate_order_total(
    order_id_input int,
    out total numeric(10, 2)
)
    language plpgsql
as
$$
begin
    -- Tính tổng tiền theo order_id
    select sum(quantity * unit_price) into total from order_detail where order_id = order_id_input;
end;
$$;

call calculate_order_total(3, null);