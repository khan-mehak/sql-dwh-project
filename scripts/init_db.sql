use master;

if exists (
  select 1 from sys.databases
  where name='DWH'
)
begin
	alter database dwh set single_user with rollback immediate;
	drop database dwh;
end;
go

create database dwh;
go

use dwh;
go

create schema bronze;
go
create schema silver;
go
create schema gold;
