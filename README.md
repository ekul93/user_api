# User API (Rails CRUD)

Beginner-friendly Rails API for managing users with these fields:

- `firstname`
- `lastname`
- `age`
- `occupation`
- `education_level`
- `address`

## Tech stack

- Ruby on Rails API mode
- SQLite database (`storage/development.sqlite3`)

## Setup

1. Install dependencies:

```bash
bundle install
```

2. Start the API:

```bash
bin/dev
```

`bin/dev` runs `bin/rails db:prepare` first, which is safe to run repeatedly:
- On first run, it creates the database and runs migrations.
- On later runs, it keeps existing data and only applies pending migrations.

## DBeaver connection (local)

Use SQLite in DBeaver and open this database file:

- `user_api/storage/development.sqlite3`

No re-initialization is required after first startup.

## API routes

Base URL (default):

- `http://localhost:3000`

CRUD endpoints:

- `GET /users` - list all users
- `GET /users/:id` - get one user
- `POST /users` - create a user
- `PATCH /users/:id` - update a user
- `DELETE /users/:id` - delete a user

## Example request body

For `POST /users` and `PATCH /users/:id`:

```json
{
  "user": {
    "firstname": "Luke",
    "lastname": "Blair",
    "age": 33,
    "occupation": "Developer",
    "education_level": "Bachelor's",
    "address": "123 Main St"
  }
}
```

## Validation rules

- All fields are required.
- `age` must be an integer `>= 0`.
