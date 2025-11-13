# First we set autocommit to 0 

SET autocommit = OFF;

# Starting SQL Transaction
START TRANSACTION;

# Setting the money transaction value
SET @transaction_value = 100;

INSERT INTO sandbox.transactions (
	transaction_id, customer_id, transaction_value, transaction_desc
) values (1, 1, @transaction_value, "Food");

# If I do this my money transaction will not be inserted into the table
# because of autocommit

# if I reload my server in MYSQL - my changes weren't committed to the database.
select * from sandbox.transactions;

# To commit we need to explicitly use COMMIT as we see below
START TRANSACTION;

# Setting the money transaction value
SET @transaction_value = 100;

INSERT INTO sandbox.transactions (
	transaction_id, customer_id, transaction_value, transaction_desc
) values (1, 1, @transaction_value, "Food");

# Committing the data
COMMIT;

# Now if I reload my server, the money transaction is on the table
select * from sandbox.transactions;

# SQL Transactions open "windows" of SQL queries that will be either
# commited or rolledback when SQL encounters a COMMIT or a ROLLBACK statement.

START TRANSACTION; 

# Set money Transaction
SET @transaction_value = 100;

INSERT INTO sandbox.transactions (
	transaction_id, customer_id, transaction_value, transaction_desc
) values (1, 1, @transaction_value, "Food");

# If the update of the balance works out correctly, we can commit
# the transaction
UPDATE sandbox.balance 
SET balance = balance-@transaction_value
WHERE customer_id = 1;

COMMIT;

# What if the balance update ends out being incorrect? 
# For instance, imagine that a customer 2 would also 
# buy Food but for 50 dollars.

START TRANSACTION; 

SET @transaction_value = 50;

INSERT INTO sandbox.transactions (
	transaction_id, customer_id, transaction_value, transaction_desc
) values (2, 2, @transaction_value, "Food");

# This update on the balance will be wrong - we have a mistake
# on our balance calculation because we are subtracting a CHARACTER
# from a INTEGER
UPDATE sandbox.balance 
SET balance = balance-'A'
WHERE customer_id = 1;

# Rollback returns our Query to the point before we ran START TRANSACTION
ROLLBACK;


