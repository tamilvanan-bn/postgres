-- pg_typeof

select
    pg_typeof(100::int8),
    pg_typeof(cast(100 as int4));

-- pg_column_size

select
    pg_column_size(100::int2),
    pg_column_size(100::int4),
    pg_column_size(100::int8),
    pg_column_size(100::numeric),
    pg_column_size(1000545435000.8923497241::numeric)