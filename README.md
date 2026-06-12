# IA Todo List

A simple todo list application built with Ruby on Rails 7.

> This project was 100% created using AI — [Claude](https://claude.ai) by Anthropic.

## Stack

- Ruby 3.2.2 / Rails 7.0
- SQLite3
- Bootstrap 5 (via CDN)
- Turbo + Stimulus (via importmap)

## Features

- Create and manage multiple lists
- Add items to each list with a title and optional description
- Toggle items as done/open without a full page reload (Turbo Streams)
- Completion progress bar per list

## Setup

```bash
bundle install
rails db:create db:migrate db:seed
rails server
```

Open [http://localhost:3000](http://localhost:3000).

## Running Tests

```bash
rails test
```

## Data Model

```
List  has_many :items, dependent: :destroy
Item  belongs_to :list
        - title (string, required)
        - description (text)
        - done (boolean, default: false)
```
