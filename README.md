# Course Dashboard (Rails)

This repository contains a basic Ruby on Rails application scaffold with RSpec and Cucumber configured, RuboCop included, local SQLite for development/test, and PostgreSQL configured for production.

Tables created (via migrations): users, courses, course_enrollments, channels, posts, comments, post_upvotes, comment_upvotes.

Quick start (macOS / zsh):

1. Install Ruby and Bundler (use rbenv/rvm/chruby as you prefer).

2. Install gems:

```bash
cd /Users/htumu/Documents/606-project3-group5
bundle install
```

3. Create and migrate the development database (sqlite3 is used locally):

```bash
bundle exec rails db:create db:migrate
```

4. Run the Rails server:

```bash
bundle exec rails server
```

5. Run tests:

```bash
# RSpec
bundle exec rspec

# Cucumber
bundle exec cucumber
```

Coverage:
- SimpleCov is configured for the test suite. After running `bundle exec rspec` a coverage
	report will be created under the `coverage/` directory. Open `coverage/index.html` in a
	browser to view the detailed report.

Files under `coverage/` and the `.resultset.json` file are ignored by git (see `.gitignore`).

Notes:
- Development & test use SQLite (storage/*.sqlite3). Production is configured to use PostgreSQL; set POSTGRES_* env vars in your deployment.
- The `posts` table uses a `type` column per your schema; Rails STI is disabled in the `Post` model with `self.inheritance_column = :_type_disabled`.
- RuboCop is installed; run `bundle exec rubocop` to run the linter.

SCSS / Stylesheets
------------------

This app now uses Dart Sass via the `dartsass-rails` gem to compile SCSS files into CSS.

To manually compile SCSS files, run:

```bash
bundle exec rails dartsass:build
```

How to use:

- The main stylesheet is `app/assets/stylesheets/application.scss`.
- You can create partials (files starting with an underscore, e.g. `_buttons.scss`) and load
	them from `application.scss` using `@use "./partial_name"` or `@import` for simple cases.
- Example partial `_buttons.scss` is included with a `primary` mixin. Use it like:

```scss
.btn-primary { @include buttons.primary(); }
```