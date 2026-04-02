# Newsletter API Training Project

Minimum boilerplate Rails 6.0 app for Eresto's developer trainee.

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies ✅

* Configuration

* Database creation ✅

* Database initialization ✅

* How to run the test suite ✅

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

## System Dependencies

- [RVM](https://rvm.io/)
- Ruby 2.6.x
- [Docker](https://www.docker.com/get-started/)
- [Docker Compose](https://docs.docker.com/compose/) 

## Environment Variables

__Development & Test__
```yaml
RAILS_MASTER_KEY: 0e7287af91efbde28c7874ae69e29062
```

__Production__

```yaml
RAILS_MASTER_KEY: d30a0e37119627fdf489859b2e29d2ec
```

> Copy `application.yml.example` to `application.yml` and set each values 

## Run Tests

1. Run PostgreSQL, Redis, and Mailcatcher docker services using `docker compose`
```bash
$ POSTGRES_PASSWORD=secret docker compose up
```

2. Set up database
```bash
$ RAILS_ENV=test bundle exec rails db:create db:migrate
```

3. Run RSpec
```bash
$ bundle exec rspec spec/
```

## Run App

1. Run PostgreSQL, Redis, and Mailcatcher docker services using `docker compose`
```bash
$ POSTGRES_PASSWORD=secret docker compose up
```

2. Start server and delayed job worker using `foreman`

`$ bundle exec foreman start`

Or run on each CLI separately

`$ bundle exec rails s`

`$ bundle exec rails jobs:work`

## Project

### Overview

Build an API-only Rails application that allows users to:

- Register with their email.
- Subscribe/unsubscribe to a newsletter.
- Trigger newsletter sending asynchronously.

> This project is simple enough for juniors but covers key backend concepts.

### Core Features

**1. User Management (API endpoints)**

`POST /users` → Register a new user with email.

`DELETE /users/:id` → Unsubscribe.

**2. Newsletter Scheduling**

`POST /newsletter/send` → Queue a newsletter email to all subscribers.

> Uses Delayed Job to process sending in the background.

**3. Environment Variables with Figaro**

Store sensitive values like:

`SMTP_ADDRESS` and `SMTP_PORT` for email delivery.

`NEWSLETTER_SENDER_EMAIL`.

> Juniors learn how to configure and access secrets safely.

**4. Asynchronous Processing**

- Sending newsletters can be heavy if there are many subscribers.
- Use Delayed Job to enqueue the task and process it in the background.

> Juniors learn the difference between synchronous vs. async workflows.

**5. Simple API Key Authentication**

- Secure API endpoints by stored API key on environment variables.

> Juniors learn to secure API and request interceptor.

### Acceptance Criteria

```gherkin
Feature: API Key Authentication
  As a client
  I want to authenticate using an API key stored in environment variables
  So that only authorized requests can access the API

  Scenario: Access with valid API key
    Given I set the "X-API-KEY" header to a valid key
    When I send a request to /users
    Then I should receive a 200 OK response

  Scenario: Access with invalid API key
    Given I set the "X-API-KEY" header to an invalid key
    When I send a request to /users
    Then I should receive a 401 Unauthorized response

```

```gherkin
Feature: User Management
  As a client
  I want to register and unsubscribe users
  So that I can manage newsletter subscriptions

  Scenario: Register a new user with valid email
    Given I provide a valid email address
    When I send a POST request to /users
    Then I should receive a 201 Created response
    And the response should include the user’s email

  Scenario: Register a new user with invalid email
    Given I provide an invalid email address "not-an-email"
    When I send a POST request to /users
    Then I should receive a 422 Unprocessable Entity response
    And the response should include an error message about email format

  Scenario: Register a new user with duplicate email
    Given a user already exists with email "test@example.com"
    When I send a POST request to /users with the same email
    Then I should receive a 422 Unprocessable Entity response
    And the response should include an error message about email uniqueness

  Scenario: Unsubscribe a user
    Given a user exists with email "test@example.com"
    When I send a DELETE request to /users/:id
    Then I should receive a 200 OK response
    And the user should be removed from the system
```

```gherkin
Feature: Newsletter Scheduling
  As a client
  I want to send newsletters asynchronously
  So that subscribers receive emails without blocking the API

  Scenario: Queue newsletter sending with valid data
    Given a newsletter exists with subject "Weekly Update" and body "Hello subscribers"
    And there are users subscribed
    When I send a POST request to /newsletter/:id/send
    Then I should receive a 202 Accepted response
    And a newsletter job should be enqueued in Delayed Job
    And the newsletter status should change to "queued"

  Scenario: Create newsletter with missing subject
    Given I provide a body "Hello subscribers" but no subject
    When I send a POST request to /newsletters
    Then I should receive a 422 Unprocessable Entity response
    And the response should include an error message about subject presence

  Scenario: Create newsletter with missing body
    Given I provide a subject "Weekly Update" but no body
    When I send a POST request to /newsletters
    Then I should receive a 422 Unprocessable Entity response
    And the response should include an error message about body presence
```

### Data Schema

**User**
|Column|Type|Notes|
|:-----|:--:|:----|
|email|`string`|Must be unique, indexed|

**Newsletter**
|Column|Type|Notes|
|:-----|:--:|:----|
|subject|`string`|Subject line of the newsletter|
|body|`text`|Content of the newsletter|
|status|`string`|Enum: `pending`, `queued`, `sent`|
