/*
We can also power up our sql procedures with parameters! 
Using parameters probably puts us one step closer to "real-life"
scenarios when updating data with constraints on MYSQL databases.

For instance, here we may want to add transactions to different customers
with different transaction_id and different description, keeping the constraint
that the transaction should only commit if the balance of the customer is higher
than the value being subtracted.
*/
# Setting our autocommit to 0;
set autocommit = 0;

DELIMITER //

CREATE PROCEDURE sandbox.argument_update_account(
	transaction_id int,
    customer int,
    transaction_value int,
    transaction_desc varchar(30)
)
    
	BEGIN
    
		START TRANSACTION;

		INSERT INTO sandbox.transactions (
			transaction_id, customer_id, transaction_value, transaction_desc
		) values (transaction_id, customer, transaction_value, transaction_desc);
		
		select balance
        INTO @starting_balance
        from sandbox.balance
        where customer_id = customer;
        
		IF (@starting_balance - transaction_value < 0) THEN
			ROLLBACK;
		ELSE 
			update sandbox.balance
            set balance = balance - transaction_value
            where customer_id = customer;
			COMMIT;
        END IF;

END //

DELIMITER ;

select * from sandbox.transactions;
select * from sandbox.balance;

# Adding a new transaction to customer 2 - notice how we put the arguments
# inside the parenthesis by order 
CALL sandbox.argument_update_account(
	4,
    2,
    100,
    "Food"
);

# Let's see the transactions and balance
select * from sandbox.transactions;
select * from sandbox.balance;

# Now let's try to add a transaction of 500 euros to customer 2
CALL sandbox.argument_update_account(
	5,
    2,
    500,
    "Food"
);

# Let's see the transactions and balance
select * from sandbox.transactions;
select * from sandbox.balance;

# Cool, nothing changed at all!
