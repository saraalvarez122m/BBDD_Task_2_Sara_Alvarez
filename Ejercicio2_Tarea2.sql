use Gym;

/*1. Create a tier field in the EQUIPMENT table. Its domain is Free, Normal and
Premium. */

alter table Equipment ADD column tier ENUM('Free', 'Normal','Premium') NOT NULL;

/*2. The quantity field must be equal to or greater than 3*/

alter table Equipment ADD CHECK (quantity >= 3);

/*3. The registration date of a member must be later than March 13th, 2026. */

alter table Client ADD CHECK (registration_date > '2026-03-13');

/*4. A rental's start time must be between 6:00 AM and 9:00 PM.*/

alter table Rent ADD column start_time TIME;
alter table Rent ADD CHECK (start_time between '06:00:00' AND '21:00:00');

/*5.Remove the previous constraint quantity field*/

SHOW CREATE TABLE Equipment;
alter table Equipment DROP CHECK equipment_chk_2;

/*6. Delete the pone number column of the CLIENT table.*/

alter table Client DROP COLUMN phone_number;

/*7. Two equipments cannot have the same name*/

alter table Equipment ADD UNIQUE (name);

/*8. Change the rent table primary key to the combination of identifier fields. */

alter table Rent DROP primary key;
alter table Rent ADD primary key (client_id, equipment_id);

/*9. One client can only have one equipment on use at a time. Create a unique index to validate that*/

create UNIQUE INDEX idx_client ON Rent (client_id, end_date);

/* 10. Rename CLIENT table to MEMBER*/

RENAME table Client TO Member;

/*11. Remove the RENT table. */

DROP table Rent;

/*12. Create a user with your name and a password. Give SELECT and INSERT privileges on the EQUIPMENT table to that user*/

create user 'sara' identified by 'Task2';
GRANT SELECT, INSERT ON equipment TO 'sara';



