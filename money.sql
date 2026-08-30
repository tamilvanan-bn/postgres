create table money_example (
    item_name text,
    price money
);

insert into money_example (item_name, price)
values
    ('laptop', 1999.99),
    ('iPhone', '$999.99'),
    ('pen', 0.25),
    ('gaming console', 759.50),
    ('iWatch', 599);

select * from money_example;

-- Output: $199.99 (note that the precision is lost)
select 199.987::money;


show lc_monetary;
set lc_monetary = 'en_GB.UTF-8'; -- this is how we change the currency code

select 1000::money;

-- Usually money is not recommended due to precision loss...

-- Alternatives:

-- here, note that the money is multiplied by 100 to store them in cents and when we retrieve that money,
-- we can divide that by 100 to get the actual value back. (This is the way that Stripe does their APIs)
select (100.78 * 100)::int4 as cents;

-- use numeric
select (100.78)::numeric(10, 2) as money;

-- when we have multiple currencies, it is advisable to store them as a separate column