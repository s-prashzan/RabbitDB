CREATE TABLE farms (
  id     uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name   text NOT NULL,
  phone  text
);

CREATE TABLE cages (
  id       uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  farm_id  uuid NOT NULL REFERENCES farms (id),
  number   text NOT NULL CHECK (number = upper(number)),
  UNIQUE (farm_id, number)
);

CREATE TABLE rabbits (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  farm_id        uuid NOT NULL REFERENCES farms (id),
  cage_id        uuid REFERENCES cages (id),
  mother_id      uuid REFERENCES rabbits (id),
  father_id      uuid REFERENCES rabbits (id),
  number         text NOT NULL CHECK (number = upper(number)),
  name           text,
  sex            text NOT NULL CHECK (sex IN ('FEMALE', 'MALE')),
  status         text NOT NULL DEFAULT 'ACTIVE'
                 CHECK (status IN ('ACTIVE', 'SOLD', 'DECEASED')),
  birth_date     date CHECK (birth_date <= current_date),
  date_of_death  date,
  death_no       int
);

-- A number can be used by only one living or sold rabbit per farm
CREATE UNIQUE INDEX one_rabbit_per_number
  ON rabbits (farm_id, number)
  WHERE status <> 'DECEASED';