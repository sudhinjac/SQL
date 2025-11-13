 /* A SQL Transaction is a single or a set of instructions 
that is only executed and committed if all the intructions
are executed successfully.

Mostly, transactions end up in two commands: 
- COMMIT -> The SQL transactions worked and all changes are committed
to the database.
- ROLLBACK -> Something went amiss during the transaction and all changes
are rolled back.

MYSQL Transactions are compliant with ACID properties - don't need
to know this right now but make sure you understand them by reading
the link in the course resources.

- Atomicity
- Consistency
- Isolation
- Durability

Everything we've done so far in MYSQL workbench has auto-commit set.
This means that all the code we've executed was doing changes in the 
database. If you SET autocommit = 0, the code you execute will 
not be effective on your databases until you explicitly state that 
you want to commit those changes.

Let's build two tables to exemplify a transaction example. 
*/

create table sandbox.balance (
	customer_id integer primary key,
    balance numeric(19,4)
    );
    
create table sandbox.transactions (
	transaction_id integer primary key,
    customer_id integer,
    transaction_value numeric(19,4),
    transaction_desc text
    );
    
insert into sandbox.balance (
	customer_id, balance
    ) values (1, 100),
			 (2, 340),
			 (3, 515),
			 (4, 124),
			 (5, 236),
			 (6, 86);
    
# On the next lecture, we are going to add some transactions
# and update the balances of our customer's accounts.
