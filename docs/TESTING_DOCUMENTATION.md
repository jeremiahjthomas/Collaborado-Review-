# Testing Documentation

> A comprehensive guide to setting up and running the test suites (RSpec, Cucumber) and generating coverage reports for **Collaborado**.

---

## Table of Contents

- [Overview](#overview)
- [One-time Setup](#one-time-setup)
- [Running Tests](#running-tests)
  - [Full Test Suite](#full-test-suite)
  - [RSpec Tests](#rspec-tests)
  - [Cucumber Tests](#cucumber-tests)
- [Code Coverage](#code-coverage)
- [Database & Environment](#database--environment)
- [External Services in Tests](#external-services-in-tests)
- [SCSS Compilation](#scss-compilation-optional-during-dev)
- [Troubleshooting](#troubleshooting)

---

## Overview

Collaborado uses a comprehensive testing strategy with multiple frameworks:

| Test Type | Framework | Location | Purpose |
|-----------|-----------|----------|---------|
| Unit/Integration | RSpec | `spec/` | Model, controller, and helper tests |
| Acceptance/BDD | Cucumber | `features/` | End-to-end feature validation |
| Coverage | SimpleCov | `coverage/index.html` | Test coverage reporting |

---

## One-time Setup

Before running tests for the first time, ensure your environment is properly configured:

```bash
# Install all dependencies
bundle install

# Set up the development database
bundle exec rails db:create db:migrate

# Set up the test database
RAILS_ENV=test bundle exec rails db:create db:migrate
```

---

## Running Tests

### Full Test Suite

Run all tests (RSpec + Cucumber) with a single command:

```bash
bundle exec rspec && bundle exec cucumber
```

### RSpec Tests

RSpec handles unit and integration testing. Here are common usage patterns:

```bash
# Run all RSpec tests with detailed output
bundle exec rspec --format documentation

# Run tests for a specific file
bundle exec rspec spec/models/post_spec.rb

# Run a specific test by line number
bundle exec rspec spec/models/post_spec.rb:12

# Run tests matching a pattern
bundle exec rspec --example "creates a new post"

# Run only failed tests from last run
bundle exec rspec --only-failures
```

### Cucumber Tests

Cucumber enables behavior-driven development (BDD) with human-readable feature files:

```bash
# Run all Cucumber scenarios
bundle exec cucumber

# Run a specific feature file
bundle exec cucumber features/course_management.feature

# Run scenarios with a specific tag
bundle exec cucumber --tags @wip

# Run with verbose output
bundle exec cucumber --format pretty
```

---

## Code Coverage

SimpleCov automatically generates coverage reports when running tests:

```bash
# Run full suite to generate comprehensive coverage
bundle exec rspec && bundle exec cucumber

# Open the coverage report
open coverage/index.html      # macOS
xdg-open coverage/index.html  # Linux
start coverage/index.html     # Windows
```

> 💡 **Tip:** Aim for at least 80% code coverage to ensure adequate test protection.

---

## Database & Environment

| Setting | Value |
|---------|-------|
| Test Database | SQLite (`storage/test.sqlite3`) |
| Seeding | Not required - factories/fixtures handle test data |
| Isolation | Each test runs in a transaction that rolls back |

**Note:** Automated tests do not require seed data. Factories (FactoryBot), fixtures, and step definitions create their own test data as needed.

---

## External Services in Tests

| Service | Test Behavior |
|---------|---------------|
| **Google OAuth** | Uses OmniAuth test mode/mocks; real credentials not required |
| **Email** | No external calls; use `ActionMailer::Base.deliveries` for verification |
| **File Storage** | Uses local test storage |
| **Background Jobs** | Jobs run inline (synchronously) unless configured otherwise |

---

## SCSS Compilation (optional during dev)

If you need to compile stylesheets during development:

```bash
# One-time build
bin/rails dartsass:build

# Watch mode (auto-recompile on changes)
bin/rails dartsass:watch
```

---

## Troubleshooting

### Common Issues and Solutions

| Issue | Solution |
|-------|----------|
| Missing gems | Run `bundle install` |
| SQLite missing (macOS) | `brew install sqlite3` then `bundle install` |
| SQLite missing (Linux) | `sudo apt-get install libsqlite3-dev` then `bundle install` |
| Stale test database | `RAILS_ENV=test bundle exec rails db:drop db:create db:migrate` |
| Pending migrations | `RAILS_ENV=test bundle exec rails db:migrate` |
| Asset compilation errors | `bundle exec rails assets:precompile` |

### Debugging Tips

```bash
# Run tests with full backtrace
bundle exec rspec --backtrace

# Run Cucumber in verbose mode
bundle exec cucumber --backtrace --verbose

# Check for pending migrations
bundle exec rails db:migrate:status
```

---

## Additional Resources

- [RSpec Documentation](https://rspec.info/documentation/)
- [Cucumber Documentation](https://cucumber.io/docs/cucumber/)
- [SimpleCov Documentation](https://github.com/simplecov-ruby/simplecov)
- [FactoryBot Documentation](https://github.com/thoughtbot/factory_bot)


