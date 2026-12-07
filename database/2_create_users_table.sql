
Create TABLE Users(
 user_id INT auto_increment,
 role_id INT ,
 first_name varchar(50) not null,
 last_name varchar(50) Not Null,
 email varchar(100)  NOT NULL unique,
 password  varchar(255) Not Null,
 phone varchar(15),
 isactive boolean default true,
 created_At datetime default current_timestamp,
 Primary Key (user_id),
 constraint fk_user_roles 
 foreign key (role_id) references roles(role_id) 
);
