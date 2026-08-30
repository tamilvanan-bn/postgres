select * from generate_series(1, 20) num;

select sum(num :: float8 / (num + 1)) :: float8
from generate_series(1, 20000000) num;

select sum(num :: numeric / (num + 1)) :: numeric
from generate_series(1, 20000000) num;