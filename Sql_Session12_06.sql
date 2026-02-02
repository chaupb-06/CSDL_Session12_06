drop table if exists accounts;

create table accounts (
    account_id serial primary key,
    account_name varchar(50),
    balance numeric
);

insert into accounts(account_name, balance) values
('nguyen van a', 1000),
('tran thi b', 500);

select * from accounts;


begin;

do $$
declare
    sender_balance numeric;
    transfer_amount numeric := 300;
begin
    select balance into sender_balance
    from accounts
    where account_name = 'nguyen van a';

    if sender_balance >= transfer_amount then
        update accounts
        set balance = balance - transfer_amount
        where account_name = 'nguyen van a';

        update accounts
        set balance = balance + transfer_amount
        where account_name = 'tran thi b';
    else
        raise exception 'not enough balance';
    end if;
end;
$$;

commit;

select * from accounts;

begin;

do $$
declare
    sender_balance numeric;
    transfer_amount numeric := 5000;
begin
    select balance into sender_balance
    from accounts
    where account_name = 'tran thi b';

    if sender_balance >= transfer_amount then
        update accounts
        set balance = balance - transfer_amount
        where account_name = 'tran thi b';

        update accounts
        set balance = balance + transfer_amount
        where account_name = 'nguyen van a';
    else
        raise exception 'not enough balance';
    end if;
end;
$$;

rollback;

select * from accounts;
