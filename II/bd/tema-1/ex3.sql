-- tabel pentru apartamentele din bloc
CREATE TABLE apartments (
    apt_id INT NOT NULL PRIMARY KEY,
    apt_num INT NOT NULL
);

-- categorisire cheltuieli
CREATE TABLE expense_cat (
    cat_id INT NOT NULL PRIMARY KEY,
    cat_name VARCHAR(255) NOT NULL
);

-- facturile emise catre apartamente
CREATE TABLE invoices (
    invoice_id INT NOT NULL PRIMARY KEY,
    apt_id INT NOT NULL,
    cat_id INT NOT NULL,
    amount INT NOT NULL,
    FOREIGN KEY (apt_id) REFERENCES apartments (apt_id),
    FOREIGN KEY (cat_id) REFERENCES expense_cat (cat_id)
);

-- platile facute de locatari pentru facturi
CREATE TABLE payments (
    payment_id INT NOT NULL PRIMARY KEY,
    invoice_id INT NOT NULL,
    amount_paid INT NOT NULL,
    FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id)
);

-- populam tabelele
INSERT INTO apartments (apt_id, apt_num) VALUES (1, 101);
INSERT INTO apartments (apt_id, apt_num) VALUES (2, 102);
INSERT INTO apartments (apt_id, apt_num) VALUES (3, 103);
INSERT INTO apartments (apt_id, apt_num) VALUES (4, 104);
INSERT INTO apartments (apt_id, apt_num) VALUES (5, 105);

-- adaugam categorii bazate pe nota de plata
INSERT INTO expense_cat (cat_id, cat_name) VALUES (1, 'AR bucatarie');
INSERT INTO expense_cat (cat_id, cat_name) VALUES (2, 'AR baie');
INSERT INTO expense_cat (cat_id, cat_name) VALUES (3, 'curent parti comune');
INSERT INTO expense_cat (cat_id, cat_name) VALUES (4, 'curatenie');
INSERT INTO expense_cat (cat_id, cat_name) VALUES (5, 'fond de rulment');

INSERT INTO invoices (invoice_id, apt_id, cat_id, amount) VALUES (101, 1, 1, 100);
INSERT INTO invoices (invoice_id, apt_id, cat_id, amount) VALUES (102, 1, 2, 150);
INSERT INTO invoices (invoice_id, apt_id, cat_id, amount) VALUES (103, 2, 1, 80);
INSERT INTO invoices (invoice_id, apt_id, cat_id, amount) VALUES (104, 3, 3, 40);
INSERT INTO invoices (invoice_id, apt_id, cat_id, amount) VALUES (105, 4, 4, 30);
INSERT INTO invoices (invoice_id, apt_id, cat_id, amount) VALUES (106, 2, 2, 200);

INSERT INTO payments (payment_id, invoice_id, amount_paid) VALUES (1001, 101, 100);
INSERT INTO payments (payment_id, invoice_id, amount_paid) VALUES (1002, 102, 100);
INSERT INTO payments (payment_id, invoice_id, amount_paid) VALUES (1003, 102, 50);
INSERT INTO payments (payment_id, invoice_id, amount_paid) VALUES (1004, 103, 80);
INSERT INTO payments (payment_id, invoice_id, amount_paid) VALUES (1005, 104, 40);

-- rezolvare propriu-zisa ex3

-- doar facturile care au o plata asociata
SELECT invoices.invoice_id, invoices.amount, payments.amount_paid
FROM invoices
INNER JOIN payments ON invoices.invoice_id = payments.invoice_id;

-- toate facturile, inclusiv cele neplatite
SELECT invoices.invoice_id, invoices.amount, payments.amount_paid
FROM invoices
LEFT JOIN payments ON invoices.invoice_id = payments.invoice_id;

-- toate categoriile de cheltuieli, inclusiv cele neplatite
SELECT invoices.invoice_id, expense_cat.cat_name, invoices.amount
FROM invoices
RIGHT JOIN expense_cat ON invoices.cat_id = expense_cat.cat_id;

-- toate inregistrarile
SELECT apartments.apt_num, invoices.invoice_id, invoices.amount
FROM apartments
FULL OUTER JOIN invoices ON apartments.apt_id = invoices.apt_id;