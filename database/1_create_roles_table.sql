
create TABLE roles(
  role_id INT auto_increment,
  role_name varchar(50) NOT NULL unique,
  role_description varchar(255) ,
  createdAt datetime default current_timestamp,
  Primary Key (role_id)
);