CREATE TABLE public.categories (
    id uuid NOT NULL,
    color varchar(50),
    created_at timestamp(6) with time zone NOT NULL,
    name varchar(50) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    user_id uuid,
    CONSTRAINT categories_pkey PRIMARY KEY (id)
);

CREATE TABLE public.email_confirmation_tokens (
    id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    expires_at timestamp(6) with time zone NOT NULL,
    token_hash varchar(128) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    used boolean NOT NULL,
    user_id uuid NOT NULL,
    CONSTRAINT email_confirmation_tokens_pkey PRIMARY KEY (id),
    CONSTRAINT ukeacg8wl6bderg5puysnjm41jv UNIQUE (token_hash)
);

CREATE TABLE public.password_reset_tokens (
    id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    expires_at timestamp(6) with time zone NOT NULL,
    token_hash varchar(128) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    used boolean NOT NULL,
    user_id uuid NOT NULL,
    CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (id),
    CONSTRAINT ukajre85ybxavf1tt4omkrs5p6g UNIQUE (token_hash)
);

CREATE TABLE public.productivity_levels (
    id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    display_order integer NOT NULL,
    name varchar(80) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    user_id uuid NOT NULL,
    CONSTRAINT productivity_levels_pkey PRIMARY KEY (id)
);

CREATE TABLE public.profiles (
    id uuid NOT NULL,
    area_of_actuation varchar(120) NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    job_level varchar(120) NOT NULL,
    role varchar(120) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    CONSTRAINT profiles_pkey PRIMARY KEY (id)
);

CREATE TABLE public.refresh_tokens (
    id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    expires_at timestamp(6) with time zone NOT NULL,
    revoked boolean NOT NULL,
    token_hash varchar(128) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    user_id uuid NOT NULL,
    CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id),
    CONSTRAINT uko2mlirhldriil2y7krapq4frt UNIQUE (token_hash)
);

CREATE TABLE public.time_entries (
    id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    end_date timestamp(6) with time zone NOT NULL,
    note varchar(500),
    start_date timestamp(6) with time zone NOT NULL,
    title varchar(160) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    category_id uuid NOT NULL,
    productivity_level_id uuid,
    user_id uuid NOT NULL,
    CONSTRAINT time_entries_pkey PRIMARY KEY (id)
);

CREATE TABLE public.users (
    id uuid NOT NULL,
    birth_date date,
    created_at timestamp(6) with time zone NOT NULL,
    email varchar(160) NOT NULL,
    email_verified boolean NOT NULL,
    full_name varchar(160),
    password varchar(255) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    username varchar(80) NOT NULL,
    profile_id uuid,
    CONSTRAINT users_pkey PRIMARY KEY (id),
    CONSTRAINT uk6dotkott2kjsp8vw4d0m25fb7 UNIQUE (email),
    CONSTRAINT ukr43af9ap4edm43mmtq01oddj6 UNIQUE (username)
);

ALTER TABLE public.refresh_tokens
    ADD CONSTRAINT fk1lih5y2npsf8u5o3vhdb9y0os FOREIGN KEY (user_id) REFERENCES public.users(id);
ALTER TABLE public.time_entries
    ADD CONSTRAINT fk5oy4d9re28blktipmwp24smmu FOREIGN KEY (user_id) REFERENCES public.users(id);
ALTER TABLE public.time_entries
    ADD CONSTRAINT fkc1055jsydmb4vyqrbbn7xk9s FOREIGN KEY (category_id) REFERENCES public.categories(id);
ALTER TABLE public.email_confirmation_tokens
    ADD CONSTRAINT fkd0c4xldic0ye67yot4c22phlv FOREIGN KEY (user_id) REFERENCES public.users(id);
ALTER TABLE public.categories
    ADD CONSTRAINT fkghuylkwuedgl2qahxjt8g41kb FOREIGN KEY (user_id) REFERENCES public.users(id);
ALTER TABLE public.productivity_levels
    ADD CONSTRAINT fkj2kqbfnwu22x8riekybv42u55 FOREIGN KEY (user_id) REFERENCES public.users(id);
ALTER TABLE public.password_reset_tokens
    ADD CONSTRAINT fkk3ndxg5xp6v7wd4gjyusp15gq FOREIGN KEY (user_id) REFERENCES public.users(id);
ALTER TABLE public.time_entries
    ADD CONSTRAINT fkkndi7a6vbrasjceg0cyfp1ehl FOREIGN KEY (productivity_level_id) REFERENCES public.productivity_levels(id);
ALTER TABLE public.users
    ADD CONSTRAINT fkq2e6rj0p6p1gec2cslmaxugw1 FOREIGN KEY (profile_id) REFERENCES public.profiles(id);
