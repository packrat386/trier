PRAGMA foreign_keys = ON;

create table board_config(
  config_key text primary key,
  config_value text
);

create table users(
  user_id bigint primary key,
  username text,
  password text,
  profile_content text,
  created_at bigint,
  updated_at bigint
);

create table roles(
  role_id bigint primary key,
  role_name text,
  created_at bigint,
  updated_at bigint
);

create table users_roles(
  users_roles_id bigint primary key,
  user_id bigint,
  role_id bigint,
  created_at bigint,
  updated_at bigint,
  foreign key(role_id) references roles(role_id),
  foreign key(user_id) references users(user_id)
);

create table categories(
  category_id bigint primary key,
  category_name text,
  description text,
  created_at bigint,
  updated_at bigint
);

create table permissions(
  permission_id bigint primary key,
  user_id bigint,
  category_id bigint,
  permission_code text,
  created_at bigint,
  updated_at bigint,
  foreign key(user_id) references users(user_id),
  foreign key(category_id) references categories(category_id)
);

create table topics(
  topic_id bigint primary key,
  user_id bigint not null,
  content text,
  created_at bigint,
  updated_at bigint,
  foreign key (user_id) references users(user_id)
);

create table posts(
  post_id bigint primary key,
  user_id bigint,
  topic_id bigint,
  content text,
  created_at bigint,
  updated_at bigint,
  foreign key(user_id) references users(user_id),
  foreign key(topic_id) references topics(topic_id)
);
