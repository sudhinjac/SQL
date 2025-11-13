
CREATE USER 'test' IDENTIFIED WITH plaintext_password BY '123456';

CREATE USER 'test_1' IDENTIFIED WITH plaintext_password BY '123456' DEFAULT ROLE ch_test;

CREATE USER 'test_2' IDENTIFIED WITH plaintext_password BY '123456' VALID UNTIL '2025-01-01'

CREATE USER 'test_3' IDENTIFIED WITH plaintext_password BY '123456' GRANTEES test

ALTER USER test_3 GRANTEES test_1;


DROP USER test, test_1, test_2, test_3


------- Role


CREATE ROLE 'test_role';

GRANT SELECT ON datasets.* TO test_role;

REVOKE INSERT ON datasets.* FROM test_role;

GRANT test_role TO test;

ALTER  ROLE test_role RENAME TO test_role_new;

DROP ROLE test_role_new;

SHOW ROLES;

----- Settings profile

CREATE SETTINGS PROFILE settings_profile_1 SETTINGS max_threads = 8;

CREATE ROLE settings_profile_1_role SETTINGS PROFILE settings_profile_1;

GRANT SELECT ON datasets.* TO settings_profile_1_role;

CREATE USER test_settings IDENTIFIED WITH PLAINTEXT_PASSWORD BY '123456'
DEFAULT ROLE settings_profile_1_role;

SELECT * FROM datasets.hits_v1 LIMIT 100;

DROP PROFILE settings_profile_1;

---------  Quotas

CREATE QUOTA example_quota FOR INTERVAL 15 minute MAX queries = 2 TO test;

--queries | query_selects | query_inserts | errors | result_rows | result_bytes | read_rows | read_bytes | execution_time

ALTER QUOTA IF EXISTS example_quota FOR INTERVAL 15 minute MAX queries = 20 TO test;

DROP QUOTA example_quota;

-- Admin user

CREATE ROLE 'admin';
GRANT ALL ON *.* TO admin WITH GRANT OPTION;

create user admin_user identified with plaintext_password by '123456';
GRANT admin to admin_user;

-- Data owner
CREATE ROLE 'data_owner';
GRANT ALL ON datasets.* TO data_owner;

CREATE
SETTINGS PROFILE async_insert_enable
SETTINGS async_insert = 1
TO data_owner;

create user data_owner_user identified with plaintext_password by '123456';
GRANT data_owner to data_owner_user;


--read only
CREATE ROLE 'dashboard';
GRANT SELECT  ON datasets.* TO dashboard;

CREATE QUOTA dashboard_quota FOR INTERVAL 10 minute MAX queries = 100, result_rows=1000 TO dashboard;


create user dashboard_user identified with plaintext_password by '123456';
GRANT dashboard to dashboard_user;


BACKUP TABLE employee  TO Disk('backup_disk', 'employee_2024.zip');

RESTORE TABLE employee AS employee_restored_2024 FROM Disk('backup_disk', 'employee_2024.zip');

SELECT * FROM employee;

INSERT INTO employee VALUES ('e', 'city5');

-- Backup and Restore

BACKUP TABLE employee TO Disk('backup_disk', 'employee_2024_v2.zip')
SETTINGS base_backup = Disk('backup_disk', 'employee_2024.zip')

RESTORE TABLE employee AS employee_restored_2024_v2 FROM Disk('backup_disk', 'employee_2024_v2.zip');

BACKUP TABLE data TO S3('<S3 endpoint>/<directory>', '<Access key ID>', '<Secret access key>')

BACKUP TABLE employee TO AzureBlobStorage('<connection string>/<url>', '<container>', '<path>', '<account name>', '<account key>')


--

clickhouse-local -q "SELECT * FROM file('iris_csv.csv') LIMIT 5"

clickhouse-local -q "DESCRIBE file('iris_csv.csv')"

clickhouse-benchmark --query "SELECT COUNT(DISTINCT WatchID) FROM datasets.hits_v1 hv WHERE UserAgentMajor=24" --password 123456 --timelimit 10






