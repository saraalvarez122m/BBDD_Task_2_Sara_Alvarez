
use Gym;

/*Creación de la primera tabla 'Client'*/

create table CLIENT (
 client_id int PRIMARY KEY,
 first_name VARCHAR(25) NOT NULL,
 last_name VARCHAR(25) NOT NULL,
 registration_date DATE NOT NULL,
 email VARCHAR(100) UNIQUE NOT NULL,
 phone_number VARCHAR(20) NOT NULL
);

/*Creación de la segunda tabla 'Equipment'*/

create table EQUIPMENT (
 equipment_id int PRIMARY KEY,
 name VARCHAR(25) NOT NULL,
 brand VARCHAR(25) NOT NULL,
 category ENUM('Free Weight', 'Cardio', 'Strength') NOT NULL,
 availability boolean DEFAULT true NOT NULL,
 quantity int NOT NULL CHECK (quantity > 0)
); 

/*Creación de la última tabla 'Rent'*/

create table RENT (

 rent_id int PRIMARY KEY,
 client_id int NOT NULL,
 equipment_id int NOT NULL,
 start_date DATE NOT NULL,
 end_date DATE,
 FOREIGN KEY (client_id) REFERENCES CLIENT(client_id),
 FOREIGN KEY (equipment_id) REFERENCES EQUIPMENT(equipment_id)

);