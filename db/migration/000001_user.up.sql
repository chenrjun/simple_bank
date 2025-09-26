CREATE TABLE users (
    id serial PRIMARY KEY,
    email varchar NOT NULL,
    hashed_passwd varchar NOT NULL,
    created timestamptz DEFAULT now() NULL,
    nick_name varchar NULL
);