-- PostgreSQL compatible DDL; run in telecom database.
CREATE TABLE branches (
    branch_id INTEGER PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(branch_id),
    full_name VARCHAR(80) NOT NULL,
    role VARCHAR(50) NOT NULL
);

CREATE TABLE subscribers (
    subscriber_id INTEGER PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(branch_id),
    full_name VARCHAR(80) NOT NULL,
    city VARCHAR(50) NOT NULL,
    registered_at DATE NOT NULL,
    status VARCHAR(20) NOT NULL CHECK(status IN ('active','inactive'))
);

CREATE TABLE sim_cards (
    sim_id INTEGER PRIMARY KEY,
    subscriber_id INTEGER NOT NULL REFERENCES subscribers(subscriber_id),
    phone VARCHAR(20) UNIQUE NOT NULL,
    iccid VARCHAR(25) UNIQUE NOT NULL,
    status VARCHAR(20) NOT NULL CHECK(status IN ('active','blocked'))
);

CREATE TABLE tariffs (
    tariff_id INTEGER PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    monthly_fee NUMERIC(12,2) NOT NULL CHECK(monthly_fee>=0),
    minutes_limit INTEGER NOT NULL CHECK(minutes_limit>=0),
    gb_limit INTEGER NOT NULL CHECK(gb_limit>=0),
    sms_limit INTEGER NOT NULL CHECK(sms_limit>=0)
);

CREATE TABLE subscriptions (
    subscription_id INTEGER PRIMARY KEY,
    sim_id INTEGER UNIQUE NOT NULL REFERENCES sim_cards(sim_id),
    tariff_id INTEGER NOT NULL REFERENCES tariffs(tariff_id),
    started_at DATE NOT NULL,
    remaining_minutes INTEGER NOT NULL CHECK(remaining_minutes>=0),
    remaining_mb INTEGER NOT NULL CHECK(remaining_mb>=0),
    remaining_sms INTEGER NOT NULL CHECK(remaining_sms>=0)
);

CREATE TABLE tariff_history (
    history_id INTEGER PRIMARY KEY,
    subscription_id INTEGER NOT NULL REFERENCES subscriptions(subscription_id),
    old_tariff_id INTEGER REFERENCES tariffs(tariff_id),
    new_tariff_id INTEGER NOT NULL REFERENCES tariffs(tariff_id),
    changed_at DATE NOT NULL
);

CREATE TABLE calls (
    call_id INTEGER PRIMARY KEY,
    subscription_id INTEGER NOT NULL REFERENCES subscriptions(subscription_id),
    called_at DATE NOT NULL,
    minutes INTEGER NOT NULL CHECK(minutes>0)
);

CREATE TABLE sms_usage (
    sms_id INTEGER PRIMARY KEY,
    subscription_id INTEGER NOT NULL REFERENCES subscriptions(subscription_id),
    used_at DATE NOT NULL,
    quantity INTEGER NOT NULL CHECK(quantity>0)
);

CREATE TABLE internet_usage (
    usage_id INTEGER PRIMARY KEY,
    subscription_id INTEGER NOT NULL REFERENCES subscriptions(subscription_id),
    used_at DATE NOT NULL,
    mb INTEGER NOT NULL CHECK(mb>0)
);

CREATE TABLE service_packages (
    package_id INTEGER PRIMARY KEY,
    name VARCHAR(60) UNIQUE NOT NULL,
    price NUMERIC(12,2) NOT NULL CHECK(price>=0),
    extra_mb INTEGER NOT NULL CHECK(extra_mb>=0)
);

CREATE TABLE subscriber_packages (
    subscriber_package_id INTEGER PRIMARY KEY,
    subscription_id INTEGER NOT NULL REFERENCES subscriptions(subscription_id),
    package_id INTEGER NOT NULL REFERENCES service_packages(package_id),
    purchased_at DATE NOT NULL
);

CREATE TABLE invoices (
    invoice_id INTEGER PRIMARY KEY,
    subscription_id INTEGER NOT NULL REFERENCES subscriptions(subscription_id),
    billing_month DATE NOT NULL,
    amount NUMERIC(12,2) NOT NULL CHECK(amount>=0),
    UNIQUE(subscription_id,billing_month)
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    invoice_id INTEGER NOT NULL REFERENCES invoices(invoice_id),
    paid_at DATE NOT NULL,
    amount NUMERIC(12,2) NOT NULL CHECK(amount>0),
    method VARCHAR(30) NOT NULL
);

CREATE TABLE complaints (
    complaint_id INTEGER PRIMARY KEY,
    subscriber_id INTEGER NOT NULL REFERENCES subscribers(subscriber_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    created_at DATE NOT NULL,
    subject VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL CHECK(status IN ('open','closed'))
);
