/*
SQL Transactions are powered up when combined with SQL Procedures.
While SQL transactions enable us to create "windows" of multiple queries
blocks of text - the ROLLBACK concept
is more relevant when combined with IF statements

In the code below,
we are also looking into an alternative syntax on setting variables
using data coming from tables.
*/
# Setting our autocommit to 0;
set autocommit = 0;

DELIMITER //

CREATE PROCEDURE sandbox.update_account()
    
	BEGIN
    
		START TRANSACTION;

		SET @transaction_value = 100;

		INSERT INTO sandbox.transactions (
			transaction_id, customer_id, transaction_value, transaction_desc
		) values (1, 1, @transaction_value, "Food");
		
		select balance
        INTO @starting_balance
        from sandbox.balance
        where customer_id = 1;
        
		IF (@starting_balance - @transaction_value < 0) THEN
			ROLLBACK;
		ELSE 
			update sandbox.balance
            set balance = balance - @transaction_value
            where customer_id = 1;
			COMMIT;
        END IF;

END //

DELIMITER ;

# Calling our Stored Procedure
CALL sandbox.update_account();

# Confirming the update of our transactions
select * from sandbox.transactions;
select * from sandbox.balance;

# Let's now run an alternative Stored Procedure 
# where the balance will be negative

DELIMITER //

CREATE PROCEDURE sandbox.new_update_account()
    
	BEGIN
    
		START TRANSACTION;

		SET @transaction_value = 5000;

		INSERT INTO sandbox.transactions (
			transaction_id, customer_id, transaction_value, transaction_desc
		) values (3, 1, @transaction_value, "Car");
		
		select balance
        INTO @starting_balance
        from sandbox.balance
        where customer_id = 1;
        
		IF (@starting_balance - @transaction_value < 0) THEN
			ROLLBACK;
		ELSE 
			update sandbox.balance
            set balance = balance - @transaction_value
            where customer_id = 1;
			COMMIT;
        END IF;

END //

DELIMITER ;

# Calling our New Stored Procedure
CALL sandbox.new_update_account();

# Notice we had an error on the calculation where our balance went to negative - this was expected.
# But.. were our tables updates?
# No! 

select * from sandbox.transactions;
select * from sandbox.balance;