# Blog App - Rails Backend API

A RESTful Rails API for a blog application.

## Quick Start

```bash
# Install dependencies
bundle install

# Setup database (creates DB, runs migrations, loads seed data)
rails db:setup

# Start the server
rails server
```

The API will be available at `http://localhost:3000`

## Models

- **Author** - has many articles
- **Article** - belongs to an author
- **User** - platform users

## API Endpoints

### Articles
- `GET /articles` - List all articles
- `GET /articles/:id` - Get single article
- `POST /articles` - Create article
- `PATCH /articles/:id` - Update article
- `DELETE /articles/:id` - Delete article

### Authors
- `GET /authors` - List all authors
- `GET /authors/:id` - Get single author
- `POST /authors` - Create author
- `PATCH /authors/:id` - Update author
- `DELETE /authors/:id` - Delete author

### Users
- `GET /users` - List all users
- `GET /users/:id` - Get single user
- `POST /users` - Create user
- `PATCH /users/:id` - Update user
- `DELETE /users/:id` - Delete user

## Example Request

```bash
curl http://localhost:3000/articles
```

## Reset Database

```bash
rails db:reset
```
