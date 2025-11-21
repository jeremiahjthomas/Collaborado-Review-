# Local Setup Guide

This guide will help you set up and run this Rails application with Google OAuth authentication locally.

## Prerequisites

### 1. Ruby Installation
You need Ruby 3.4.5 or higher. Install using one of these methods:

**Using rbenv (Recommended):**
```bash
# Install rbenv
curl -fsSL https://github.com/rbenv/rbenv-installer/raw/HEAD/bin/rbenv-installer | bash

# Add to your shell profile (.bashrc, .zshrc, etc.)
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init -)"' >> ~/.bashrc
source ~/.bashrc

# Install Ruby 3.4.5
rbenv install 3.4.5
rbenv global 3.4.5
```

**Using RVM:**
```bash
# Install RVM
curl -sSL https://get.rvm.io | bash -s stable
source ~/.rvm/scripts/rvm

# Install Ruby
rvm install 3.4.5
rvm use 3.4.5 --default
```

### 2. Bundler Installation
```bash
gem install bundler
```

### 3. Node.js (Optional but recommended)
For asset compilation and JavaScript features:
```bash
# Using nvm (Node Version Manager)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
source ~/.bashrc
nvm install --lts
nvm use --lts
```

## Project Setup

### 1. Clone the Repository
```bash
git clone https://github.com/tamu-edu-students/606-project3-group5.git
cd 606-project3-group5
```

### 2. Install Dependencies
```bash
bundle install
```

If you encounter any gem installation issues, try:
```bash
bundle config set --local build.sqlite3 --with-sqlite3-include=/usr/include/sqlite3
bundle install
```

### 3. Google OAuth Configuration

#### Option A: Use Existing Test Credentials (Quick Start)
The repository includes test OAuth credentials that work for development. No additional setup needed for basic testing.

#### Option B: Set Up Your Own Google OAuth (Recommended for Development)

1. **Create a Google Cloud Project:**
   - Go to [Google Cloud Console](https://console.cloud.google.com/)
   - Create a new project or select an existing one

2. **Enable Google+ API:**
   - Go to "APIs & Services" → "Library"
   - Search for "Google+ API" and enable it

3. **Create OAuth Credentials:**
   - Go to "APIs & Services" → "Credentials"
   - Click "Create Credentials" → "OAuth 2.0 Client IDs"
   - Choose "Web application"
   - Add authorized redirect URI: `http://localhost:3000/auth/google_oauth2/callback`

4. **Update Environment Variables:**
   Create or update the `.env` file:
   ```bash
   GOOGLE_CLIENT_ID=your_client_id_here
   GOOGLE_CLIENT_SECRET=your_client_secret_here
   ALLOWED_EMAIL_DOMAINS=tamu.edu
   PORT=3000
   ```

### 4. Database Setup
```bash
# Create and migrate the database
bundle exec rails db:create
bundle exec rails db:migrate

# Optional: Seed with sample data
bundle exec rails db:seed
```

### 5. Start the Application
```bash
# Start the Rails server
bundle exec rails server

# Or use the development script
./bin/dev
```

The application will be available at [http://localhost:3000](http://localhost:3000)

## Testing the Setup

### 1. Run Tests
```bash
# Run RSpec tests
bundle exec rspec

# Run Cucumber features
bundle exec cucumber

# Run both with coverage
bundle exec rspec && bundle exec cucumber
```

### 2. Test Google Authentication
1. Visit [http://localhost:3000](http://localhost:3000)
2. Click "Sign in with Google"
3. Use a `@tamu.edu` email address to test the domain restriction
4. You should be redirected to the dashboard after successful authentication

## Common Issues and Solutions

### Ruby Version Issues
If you get Ruby version errors:
```bash
rbenv install 3.4.5
rbenv local 3.4.5
bundle install
```

### SQLite Issues on Ubuntu/Debian
```bash
sudo apt-get update
sudo apt-get install sqlite3 libsqlite3-dev
bundle install
```

### SQLite Issues on macOS
```bash
brew install sqlite3
bundle install
```

### Bundle Install Issues
```bash
# Clear bundle cache
bundle clean --force
rm -rf .bundle
bundle install
```

### OAuth Redirect Issues
Ensure your Google OAuth settings have the correct redirect URI:
- Development: `http://localhost:3000/auth/google_oauth2/callback`
- Make sure the port matches your Rails server port

### Database Permission Issues
```bash
# Reset database permissions
bundle exec rails db:drop db:create db:migrate
```

## Development Workflow

### 1. Code Style and Linting
```bash
# Run RuboCop for code style
bundle exec rubocop

# Auto-fix issues
bundle exec rubocop -a
```

### 2. Security Scanning
```bash
# Run Brakeman for security analysis
bundle exec brakeman
```

### 3. Asset Compilation
```bash
# Compile SCSS assets
bundle exec rails dartsass:build
```

### 4. Database Management
```bash
# Reset database
bundle exec rails db:reset

# Create migration
bundle exec rails generate migration CreateSomething

# Run migrations
bundle exec rails db:migrate

# Rollback migration
bundle exec rails db:rollback
```

## Production Deployment Notes

### Environment Variables Needed
- `GOOGLE_CLIENT_ID`: Your production Google OAuth client ID
- `GOOGLE_CLIENT_SECRET`: Your production Google OAuth client secret
- `ALLOWED_EMAIL_DOMAINS`: Comma-separated list of allowed email domains
- `RAILS_MASTER_KEY`: For encrypted credentials
- Database configuration (PostgreSQL for production)

### Google OAuth Production Setup
1. Add your production domain to OAuth redirect URIs
2. Update environment variables with production credentials
3. Ensure HTTPS is enabled for OAuth callback

## Features

### Authentication
- Google OAuth integration with domain restriction (@tamu.edu)
- Session management
- Protected routes requiring authentication

### User Management
- User creation from Google OAuth
- NetID extraction from email
- User profile management

### Testing
- RSpec for unit and integration tests
- Cucumber for behavior-driven development
- FactoryBot for test data
- SimpleCov for code coverage

## Getting Help

1. **Check logs:** `tail -f log/development.log`
2. **Rails console:** `bundle exec rails console`
3. **Database console:** `bundle exec rails dbconsole`
4. **Routes:** `bundle exec rails routes`

For OAuth-specific issues, check:
- Google Cloud Console for API quotas and errors
- Rails logs for OAuth callback details
- Browser network tab for redirect flows