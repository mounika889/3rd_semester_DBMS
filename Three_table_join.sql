CREATE TABLE intern(
    intern_id NUMBER PRIMARY KEY,
    name VARCHAR2(30) NOT NULL,
    age NUMBER NOT NULL,
    email VARCHAR2(100) NOT NULL,
    p_id NUMBER REFERENCES project (project_id)
);

DROP TABLE intern;

CREATE TABLE project(
    project_id NUMBER PRIMARY KEY,
    project_name VARCHAR2(50) NOT NULL,
    deadline DATE NOT NULL,
    manager VARCHAR2(30) NOT NULL,
    c_id NUMBER REFERENCES client (client_id)
);

DROP TABLE project;

CREATE TABLE client(
    client_id NUMBER PRIMARY KEY,
    client_name VARCHAR2(50) NOT NULL,
    contact_no NUMBER NOT NULL
);

DROP TABLE client;

INSERT INTO intern VALUES (1,'Alice',17,'alice@gmail.com',101);
INSERT INTO intern VALUES (2,'Bob',18,'bob@gmail.com',102);
INSERT INTO intern VALUES (3,'Charlie',19,'charlie@gmail.com',101);
INSERT INTO intern VALUES (4,'David',21,'david@gmail.com',102);
INSERT INTO intern VALUES (5,'Emmy',20,'emmy@gmail.com',103);

INSERT INTO project VALUES (101,'Excel Clone',TO_DATE('27-11-2025','DD-MM-YYYY'),'XYZ',888);
INSERT INTO project VALUES (102,'Facebook Clone',TO_DATE('01-01-2027','DD-MM-YYYY'),'ABC',999);
INSERT INTO project VALUES (103,'Google Clone',TO_DATE('17-03-2025','DD-MM-YYYY'), 'PQR',111);
INSERT INTO project VALUES (104,'Word Clone',TO_DATE('16-12-2029','DD-MM-YYYY'),'XYZ',888);

INSERT INTO client VALUES (888,'Microsoft',123456789);
INSERT INTO client VALUES (999,'Meta',987654321);
INSERT INTO client VALUES (111, 'Google', 456789123);
select * from intern;
select * from client;
select * from project;
 
select * from
intern i
join
project p
on i.p_id=p.project_id
join
client c
on p.c_id=c.client_id;

select value from nls_session_parameters where parameter='NLS_TIME_FORMAT';