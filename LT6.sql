CREATE TABLE accounts
(
    account_id   SERIAL PRIMARY KEY,
    account_name VARCHAR(50),
    balance      NUMERIC
);

INSERT INTO accounts (account_name, balance)
VALUES ('Nguyen Van Hung', 5000000.00),
       ('Tran Thi Thu', 12500000.50),
       ('Le Minh Duc', 3500000.00),
       ('Pham Van Tai', 870000.75),
       ('Hoang Thu Ha', 20000000.00);

DO
$$
    DECLARE
        sender_id       INT     := 1;
        receiver_id     INT     := 2;
        transfer_amount NUMERIC := 500000.00;
        sender_balance  NUMERIC;
    BEGIN

        SELECT balance
        INTO sender_balance
        FROM accounts
        WHERE account_id = sender_id FOR UPDATE;

        IF sender_balance >= transfer_amount THEN
            UPDATE accounts SET balance = balance - transfer_amount WHERE account_id = sender_id;
            UPDATE accounts SET balance = balance + transfer_amount WHERE account_id = receiver_id;

            COMMIT;
            RAISE NOTICE 'Chuyển tiền thành công';
        ELSE
            ROLLBACK;
            RAISE NOTICE 'Chuyển tiền thất bại';
        END IF;
    END
$$;