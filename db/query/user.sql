-- name: CreateUser :exec
insert into users (
    email,
    hashed_passwd,
    created,
    nick_name
) values (
    $1,$2,$3,$4
) returning *;

-- name: getUser :one
select * from users where email=$1;