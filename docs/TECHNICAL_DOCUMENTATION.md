# Technical Documentation

## Table of Contents

1. [Overview](#overview)
2. [Prerequisites](#prerequisites)
3. [Local Development Setup](#local-development-setup)
4. [Database Configuration](#database-configuration)
5. [Google OAuth Setup](#google-oauth-setup)
6. [Running the Application](#running-the-application)
7. [Testing](#testing)
8. [Code Quality & Security](#code-quality--security)
9. [Deployment](#deployment)
10. [Architecture Reference](#architecture-reference)
11. [API & Routes Reference](#api--routes-reference)
12. [Troubleshooting](#troubleshooting)

---

## Overview

This is a Ruby on Rails 8.0 application that provides a course discussion platform for TAMU students. The application features:

- **Authentication**: Google OAuth restricted to `@tamu.edu` domain
- **User Roles**: Student, TA, Professor, and Admin roles
- **Course Management**: Create, join, and manage courses
- **Discussion Channels**: Course-specific discussion channels with posts and comments
- **Upvoting System**: Posts and comments can be upvoted

### Technology Stack

| Component | Technology |
|-----------|------------|
| Framework | Ruby on Rails 8.0.4 |
| Ruby Version | 3.4.5 |
| Database (Dev/Test) | SQLite3 |
| Database (Production) | PostgreSQL |
| Web Server | Puma |
| Authentication | OmniAuth (Google OAuth 2.0) |
| Testing | RSpec, Cucumber |
| Deployment | Heroku |

---

## Prerequisites

### Required Software

1. **Ruby 3.4.5**
   
   Using rbenv (recommended):
   ```bash
   # Install rbenv
   curl -fsSL https://github.com/rbenv/rbenv-installer/raw/HEAD/bin/rbenv-installer | bash
   
   # Add to shell
   echo 'eval "$(rbenv init -)"' >> ~/.bashrc
   source ~/.bashrc
   
   # Install Ruby
   rbenv install 3.4.5
   rbenv global 3.4.5
   ```
   
   Using RVM:
   ```bash
   curl -sSL https://get.rvm.io | bash -s stable
   source ~/.rvm/scripts/rvm
   rvm install 3.4.5
   rvm use 3.4.5 --default
   ```

2. **Bundler**
   ```bash
   gem install bundler
   ```

3. **SQLite3** (Development/Test)
   ```bash
   # Ubuntu/Debian
   sudo apt-get update && sudo apt-get install sqlite3 libsqlite3-dev
   
   # macOS
   brew install sqlite3
   
   # Fedora/RHEL
   sudo dnf install sqlite sqlite-devel
   ```

   ```

5. **GraphViz** (optional, for generating diagrams)
   ```bash
   # Ubuntu/Debian
   sudo apt-get install graphviz
   
   # macOS
   brew install graphviz
   ```

---

## Local Development Setup

### Step 1: Clone the Repository

```bash
git clone <repository-url>
cd 606-project3-group5
```

### Step 2: Install Dependencies

```bash
bundle install
```

### Step 3: Configure Environment Variables

Create a `.env` file in the project root:

```bash
touch .env
```

Add the following configuration:

```env
# Google OAuth Configuration
GOOGLE_CLIENT_ID=your_client_id_here
GOOGLE_CLIENT_SECRET=your_client_secret_here

# Optional: Restrict to specific email domains (default: tamu.edu)
ALLOWED_EMAIL_DOMAINS=tamu.edu

# Rails Configuration
RAILS_ENV=development
```

### Step 4: Setup Database

```bash
# Create database, run migrations, and seed data
bundle exec rails db:create db:migrate db:seed
```

### Step 5: Compile Assets

```bash
# Compile SCSS assets
bundle exec rails dartsass:build
```

---

## Database Configuration

### Development & Test (SQLite3)

The application uses SQLite3 for development and testing. Database files are stored in:
- Development: `storage/development.sqlite3`
- Test: `storage/test.sqlite3`

### Production (PostgreSQL)

For production deployment, PostgreSQL is used. Configure via environment variable:

```env
DATABASE_URL=postgres://user:password@host:5432/database_name
```

### Database Schema

The application has the following main tables:

| Table | Description |
|-------|-------------|
| `users` | User accounts with OAuth info and roles |
| `courses` | Course information (name, CRN, department) |
| `course_enrollments` | User-course relationships with roles |
| `channels` | Discussion channels within courses |
| `posts` | Discussion posts in channels |
| `comments` | Comments on posts |
| `post_upvotes` | Post upvote tracking |
| `comment_upvotes` | Comment upvote tracking |

For a visual representation, see the [Database ERD](#database-diagram).

### Common Database Commands

```bash
# Reset database (drop, create, migrate, seed)
bundle exec rails db:reset

# Run pending migrations
bundle exec rails db:migrate

# Rollback last migration
bundle exec rails db:rollback

# Create new migration
bundle exec rails generate migration AddFieldToTable field:type

# Open database console
bundle exec rails dbconsole
```

---

## Google OAuth Setup

### Step 1: Create Google Cloud Project

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable the **Google+ API** or **People API**

### Step 2: Configure OAuth Consent Screen

1. Navigate to **APIs & Services > OAuth consent screen**
2. Select **Internal** (for organizational use) or **External**
3. Fill in required fields:
   - App name: "TAMU Course Discussion Platform"
   - User support email: Your email
   - Developer contact: Your email

### Step 3: Create OAuth Credentials

1. Navigate to **APIs & Services > Credentials**
2. Click **Create Credentials > OAuth client ID**
3. Select **Web application**
4. Add authorized redirect URIs:
   - Development: `http://localhost:3000/auth/google_oauth2/callback`
   - Production: `https://your-domain.com/auth/google_oauth2/callback`
5. Copy the **Client ID** and **Client Secret**

### Step 4: Configure Application

Add credentials to your `.env` file:

```env
GOOGLE_CLIENT_ID=your_client_id.apps.googleusercontent.com
GOOGLE_CLIENT_SECRET=your_client_secret
```

### Domain Restriction

The application restricts authentication to `@tamu.edu` email addresses. This is configured in `config/initializers/omniauth.rb`.

---

## Running the Application

### Development Server

```bash
# Standard Rails server
bundle exec rails server

# Or use the development script (includes asset watching)
./bin/dev
```

Access the application at: http://localhost:3000

### Rails Console

```bash
bundle exec rails console
```

### Background Jobs (if applicable)

```bash
bundle exec rails jobs:work
```

---

## Testing

### Test Frameworks

| Framework | Purpose |
|-----------|---------|
| RSpec | Unit and integration tests |
| Cucumber | Behavior-driven development (BDD) |
| Capybara | System/integration tests |
| FactoryBot | Test data factories |
| SimpleCov | Code coverage |

### Running Tests

```bash
# Run all RSpec tests
bundle exec rspec

# Run specific test file
bundle exec rspec spec/controllers/admin/users_controller_spec.rb

# Run tests matching a pattern
bundle exec rspec --pattern "**/*admin*_spec.rb"

# Run Cucumber features
bundle exec cucumber

# Run specific feature
bundle exec cucumber features/admin_user_management.feature

# Run all tests with coverage
bundle exec rspec && bundle exec cucumber
```

### Code Coverage

After running tests, view coverage report at `coverage/index.html`.

---

## Code Quality & Security

### RuboCop (Code Style)

```bash
# Check code style
bundle exec rubocop

# Auto-fix issues
bundle exec rubocop -a

# Auto-fix with more aggressive corrections
bundle exec rubocop -A
```

### Brakeman (Security Analysis)

```bash
# Run security scan
bundle exec brakeman

# Generate HTML report
bundle exec brakeman -o brakeman_report.html
```

### Current Security Status

The application includes a `config/brakeman.ignore` file for documented security exceptions. Each exception includes justification for why it's safe.

---

## Deployment

### Option 1: Heroku Deployment

#### Prerequisites
- [Heroku CLI](https://devcenter.heroku.com/articles/heroku-cli) installed
- Heroku account

#### Deploy Steps

```bash
# Login to Heroku
heroku login

# Create Heroku app
heroku create your-app-name

# Add PostgreSQL addon
heroku addons:create heroku-postgresql:essential-0

# Set environment variables
heroku config:set RAILS_MASTER_KEY=$(cat config/master.key)
heroku config:set GOOGLE_CLIENT_ID=your_client_id
heroku config:set GOOGLE_CLIENT_SECRET=your_client_secret
heroku config:set RAILS_SERVE_STATIC_FILES=true
heroku config:set RAILS_LOG_TO_STDOUT=true

# Deploy
git push heroku main

# Run migrations
heroku run rails db:migrate

# Seed database (if needed)
heroku run rails db:seed
```

#### Heroku Configuration

The `app.json` file defines:
- PostgreSQL addon (essential-0)
- Required environment variables
- Build configuration
- Formation (web dyno)


```

### Environment Variables Reference

| Variable | Required | Description |
|----------|----------|-------------|
| `RAILS_MASTER_KEY` | Yes | Decrypts `config/credentials.yml.enc` |
| `GOOGLE_CLIENT_ID` | Yes | Google OAuth client ID |
| `GOOGLE_CLIENT_SECRET` | Yes | Google OAuth client secret |
| `DATABASE_URL` | Production | PostgreSQL connection URL |
| `RAILS_SERVE_STATIC_FILES` | Production | Enable static file serving |
| `RAILS_LOG_TO_STDOUT` | Production | Enable stdout logging |
| `ALLOWED_EMAIL_DOMAINS` | No | Comma-separated list of allowed email domains |

---

## Architecture Reference

For detailed architecture diagrams and system design documentation, see:

- **[Architecture Documentation](./ARCHITECTURE.md)** - Complete system architecture with Mermaid diagrams
- **[User Guide](./USER_GUIDE.md)** - End-user documentation

### Generated Diagrams

The following diagrams are available in the `docs/diagrams/` directory:

#### Database ERD
![Database ERD](./diagrams/database_erd.png)

The Entity-Relationship Diagram shows all database tables and their relationships.

#### Models Class Diagram
![Models Class Diagram](./diagrams/models.png)

The models diagram shows ActiveRecord model classes and their associations.

#### Controllers Class Diagram
![Controllers Class Diagram](./diagrams/controllers.png)

The controllers diagram shows all controller classes in the application.

### Regenerating Diagrams

```bash
# Database ERD (requires GraphViz)
bundle exec erd --filename=docs/diagrams/database_erd --filetype=png

# Model diagram
bundle exec railroady -M | dot -Tpng > docs/diagrams/models.png

# Controller diagram
bundle exec railroady -C | dot -Tpng > docs/diagrams/controllers.png
```

---

## API & Routes Reference

### Authentication Routes

| Method | Path | Controller#Action | Description |
|--------|------|-------------------|-------------|
| GET | `/auth/google_oauth2/callback` | sessions#create | OAuth callback |
| GET/DELETE | `/logout` | sessions#destroy | Logout |

### User Routes

| Method | Path | Controller#Action | Description |
|--------|------|-------------------|-------------|
| GET | `/dashboard` | dashboard#index | User dashboard |
| GET | `/role` | profiles#select_role | Role selection |
| PATCH | `/role` | profiles#update | Update role |
| GET | `/profile/edit` | profiles#edit | Edit profile |
| PATCH | `/profile` | profiles#update | Update profile |

### Course Routes

| Method | Path | Controller#Action | Description |
|--------|------|-------------------|-------------|
| GET | `/courses` | courses#index | List all courses |
| GET | `/courses/new` | courses#new | New course form |
| POST | `/courses` | courses#create | Create course |
| GET | `/courses/:id` | courses#show | Show course |
| GET | `/courses/:id/edit` | courses#edit | Edit course form |
| PATCH | `/courses/:id` | courses#update | Update course |
| DELETE | `/courses/:id` | courses#destroy | Delete course |
| POST | `/courses/:id/join` | courses#join | Join course |
| DELETE | `/courses/:id/leave` | courses#leave | Leave course |

### Admin Routes

| Method | Path | Controller#Action | Description |
|--------|------|-------------------|-------------|
| GET | `/admin/users` | admin/users#index | List all users |
| GET | `/admin/users/:id/edit` | admin/users#edit | Edit user role |
| PATCH | `/admin/users/:id` | admin/users#update | Update user role |

### View All Routes

```bash
bundle exec rails routes
```

---

## Troubleshooting

### Common Issues

#### Ruby Version Mismatch
```bash
rbenv install 3.4.5
rbenv local 3.4.5
bundle install
```

#### SQLite Issues
```bash
# Ubuntu/Debian
sudo apt-get update && sudo apt-get install sqlite3 libsqlite3-dev
bundle install
```

#### Bundle Install Failures
```bash
bundle clean --force
rm -rf .bundle
bundle install
```

#### OAuth Redirect Errors
1. Verify redirect URI in Google Cloud Console matches your environment
2. Ensure HTTPS for production callbacks
3. Check that `GOOGLE_CLIENT_ID` and `GOOGLE_CLIENT_SECRET` are set

#### Database Permission Issues
```bash
bundle exec rails db:drop db:create db:migrate db:seed
```

#### Asset Compilation Errors
```bash
bundle exec rails assets:clobber
bundle exec rails dartsass:build
bundle exec rails assets:precompile
```

### Debugging Tools

```bash
# Check logs
tail -f log/development.log

# Rails console
bundle exec rails console

# Database console
bundle exec rails dbconsole

# Check routes
bundle exec rails routes | grep <pattern>

# Check environment
bundle exec rails runner "puts Rails.env"
```

### Getting Help

1. Check the application logs: `log/development.log`
2. Review the [User Guide](./USER_GUIDE.md) for feature documentation
3. See [Architecture Documentation](./ARCHITECTURE.md) for system design
4. Open a GitHub issue for bugs or feature requests

---

## Quick Reference

### Development Commands

```bash
# Start server
bundle exec rails server

# Run tests
bundle exec rspec

# Check code style
bundle exec rubocop

# Security scan
bundle exec brakeman

# Database reset
bundle exec rails db:reset

# Console
bundle exec rails console
```

### Deployment Commands

```bash
# Heroku
git push heroku main
heroku run rails db:migrate

# Docker
docker build -t app .
docker run -p 80:80 app

# Kamal
kamal deploy
```

---
