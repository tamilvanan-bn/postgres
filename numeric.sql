drop table if exists smallint_example;

create table smallint_example (
    person_name text,
    age int2
);

insert into smallint_example (person_name, age)
values
    ('Alice', 27),
    ('Bob', 26),
    ('Janice', 26),
    ('John', 33),
    ('Anton', 27);

select * from smallint_example;

insert into smallint_example (person_name, age)
values
    ('Robot', 273424);

-- 2 smallint (int2) -32,768 - 32,767
-- 4 integer (int4) -2,147,483,648 - 2,147,483,647
-- 8 bigint (int8) -9,223,372,036,854,775,808 - 9,223,372,036,854,775,807

create table numeric_example(
    description text,
    interest_rate numeric
);
-- numeric/decimal are used for exact, precise representation of numbers
-- and can store very large numbers, with optional decimal places
-- numeric(precision, scale)
-- precision - number of digits
-- scale = how many numbers that can go on the right side of the decimal point

select 123456789098765432112345::numeric;

select 12.345::numeric(5, 2);