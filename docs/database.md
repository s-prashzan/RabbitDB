# RabbitDB Database Design

```mermaid
erDiagram
    FARMS ||--o{ FARM_MEMBERS : has
    USERS ||--o{ FARM_MEMBERS : joins
    FARMS ||--o{ CAGES : owns
    FARMS ||--o{ RABBITS : owns
    CAGES |o--o{ RABBITS : houses
    RABBITS |o--o{ RABBITS : "is parent of"
    RABBITS ||--o{ WEIGHT_LOGS : "is weighed in"

    USERS {
        uuid id PK
        text email UK
        text password_hash
        text full_name
    }
    FARMS {
        uuid id PK
        text name
        text phone
    }
    FARM_MEMBERS {
        uuid farm_id PK, FK
        uuid user_id PK, FK
        text role
    }
    CAGES {
        uuid id PK
        uuid farm_id FK
        text number
    }
    RABBITS {
        uuid id PK
        uuid farm_id FK
        uuid cage_id FK
        uuid mother_id FK
        uuid father_id FK
        text number
        text name
        text breed
        text sex
        text status
        date birth_date
        date date_of_death
        int death_no
    }
    WEIGHT_LOGS {
        uuid id PK
        uuid rabbit_id FK
        decimal weight_kg
        date weighed_on
    }
```

## Design decisions

- `id` is the primary key. `number` (R-0001) can be reused after a rabbit dies.
- Age is not stored. It is calculated from `birth_date`.
- Every cage and rabbit has a `farm_id`, so each farm's data stays separate.
- Dead rabbits stay in the `rabbits` table, so family links are kept.
- The first dead rabbit that had R-0004 is shown as D1-0004, the second as D2-0004.
- `death_no` is saved when a death is recorded, so the label never changes.
- Each weighing is a new row, so old weights are never overwritten.