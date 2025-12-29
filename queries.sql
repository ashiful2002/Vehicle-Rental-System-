CREATE TABLE if not exists users (
  user_id SERIAL PRIMARY KEY,
  role VARCHAR(20) NOT NULL CHECK(role IN ('admin','customer')),
  name VARCHAR(50) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(100) NOT NULL,
  phone VARCHAR(20)
);

CREATE TABLE if not exists vehicles (
  vehicle_id SERIAL PRIMARY KEY,
  vehicle_name VARCHAR(50) NOT NULL,
  vehicle_type VARCHAR(20) NOT NULL CHECK(vehicle_type in ('car','bike','truck')),
  model VARCHAR(50),
  registration_number VARCHAR(50) UNIQUE NOT NULL,
  price_per_day NUMERIC(10,2) NOT NULL,
  availability_status VARCHAR(20) NOT NULL CHECk(availability_status IN ('available', 'rented', 'maintenance'))
);


CREATE TABLE if not exists bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(user_id),
  vehicle_id INT NOT NULL REFERENCES vehicles(vehicle_id),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  booking_status VARCHAR(20) NOT NULL CHECK(booking_status IN ('pending' ,'confirmed', 'completed','cancelled')),    -- pending / confirmed / completed / cancelled
  total_cost NUMERIC(10,2) NOT NULL
);

-- Users
INSERT INTO users (role, name, email, password, phone) VALUES
('customer','mukto','mukto@example.com','pass123','01759907907'),
('admin','nasim','nasim@example.com','pass123','0987654321'),
('customer','swadhin','swadhin@example.com','pass123','1122334455');

-- Vehicles
INSERT INTO vehicles (vehicle_name, vehicle_type, model, registration_number, price_per_day, availability_status) VALUES
('Toyota Corolla','car','2022','ABC-123',50,'available'),
('Honda Civic','car','2021','DEF-456',60,'rented'),
('Yamaha R15','bike','2023','GHI-789',30,'available'),
('Ford F-150','truck','2020','JKL-012',100,'maintenance');

-- Bookings
INSERT INTO bookings (user_id, vehicle_id, start_date, end_date, booking_status, total_cost) VALUES
(1,2,'2023-10-01','2023-10-05','completed',240),
(1,2,'2023-11-01','2023-11-03','completed',120),
(3,2,'2023-12-01','2023-12-02','confirmed',60),
(1,1,'2023-12-10','2023-12-12','pending',100);


select * from users




select
  b.booking_id,
  u.name as customer_name,
  v.vehicle_name as vehicle_name,
  b.start_date,
  b.end_date,
  b.booking_status
from
  bookings as b
  inner join users as u on b.user_id = u.user_id
  inner join vehicles as v on b.booking_id = v.vehicle_id

  -- query 2
select
  *
from
  vehicles as v
where
  not exists (
    select
      1
    from
      bookings as b
    where
  b.booking_id = v.vehicle_id
  )

  -- query 3

  select * from vehicles
  where vehicle_type = 'car' and availability_status = 'available'


-- query 4

select v.vehicle_name, count(*) as total_booking 
  from bookings as b 
inner join vehicles as v on b.vehicle_id = v.vehicle_id
group by v.vehicle_name 
having count(*) > 2









  








