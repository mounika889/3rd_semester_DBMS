CREATE TABLE dep (
    dept_id NUMBER PRIMARY KEY,
    dept_name VARCHAR2(50) NOT NULL

);
drop table emp;

CREATE TABLE emp (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(50) NOT NULL,
    dept_id NUMBER,
    FOREIGN KEY (dept_id) REFERENCES dep(dept_id)
    ON DELETE SET NULL
);
