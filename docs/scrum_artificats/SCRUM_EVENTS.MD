# Scrum Events - Minutes of Meetings

## 11/10/24
### Initial Planning
* Discussed course discussion platform concept for TAMU students
* Decided on Collaborado name and core features
* Team agreed on Rails 8 as the framework
* Planned Google OAuth integration with domain restriction to @tamu.edu

---

## 11/12/24
### Ideas Discussed
* **Authentication Flow**: Google OAuth with role selection (student/TA/professor)
* **Course Structure**: Courses → Channels → Posts → Comments hierarchy
* **Upvoting System**: Points for contributing helpful content
* **Role Permissions**: Professors create courses, students join courses, all can post/comment

### Next Steps
* Set up boilerplate Rails application
* Configure Google OAuth credentials
* Implement basic authentication flow
* Create database schema for users, courses, enrollments

---

## 11/14/24
### Progress
* Google OAuth login implemented successfully
* Role selection page created
* User model with TAMU domain validation working
* Initial database migrations completed

### Next Steps
* Start work on course management features
* Design course listing UI
* Implement department filtering
* Create seed data for TAMU courses

---

## 11/17/24
### Progress
* Course CRUD operations implemented
* Course listing page with search functionality
* Department filtering working
* Join/leave course functionality added

### Discussion
* Decided to auto-create "General" channel for each course
* Agreed on channel naming conventions
* Discussed post types: questions vs notes

### Next Steps
* Begin channel management implementation
* Create channel browsing interface
* Start post creation functionality

---

## 11/19/24
### Progress
* Channel CRUD operations completed
* Channel listing within courses working
* Post creation with type selection (question/note) implemented
* Basic post listing in channels functional

### Discussion
* Decided on post filtering options (type, resolved status)
* Agreed on sorting options (newest, oldest, most upvoted)
* Discussed upvote increment/decrement logic

### Next Steps
* Implement post upvoting system
* Add post filtering and sorting
* Start work on comment functionality
* Improve UI/UX for posts

---

## 11/21/24
### Progress
* Post upvoting system implemented with upvote_count tracking
* Post filtering by type and resolution status working
* Post sorting functionality added
* Comment model and associations created

### Discussion
* Reviewed upvote constraints (one per user per post/comment)
* Discussed comment nesting possibilities (decided on single level for now)
* Planned comment upvoting similar to posts

### Next Steps
* Complete comment CRUD operations
* Implement comment upvoting
* Add pagination to posts and comments
* Increase test coverage

---

## 11/23/24
### Progress
* Comment functionality fully implemented
* Comment upvoting system working
* Pagination added using Kaminari gem
* Test coverage increased to ~75%

### Discussion
* Reviewed edge cases for upvoting (removing upvotes, duplicate prevention)
* Discussed channel search implementation
* Planned deployment strategy for Heroku

### Next Steps
* Add channel search functionality
* Improve error handling and flash messages
* Complete RSpec and Cucumber test suites
* Prepare documentation

---

## 12/1/24
### Progress
* Channel search implemented
* Error handling improved across controllers
* Test coverage reached ~85%
* Started documentation work

### Discussion
* Reviewed deployment requirements
* Discussed environment variable management
* Planned seed data for demo

### Next Steps
* Finalize all documentation (technical, testing, user guide)
* Deploy to Heroku
* Create comprehensive seed data
* Prepare demo presentation

---

## 12/3/24
### Progress
* Technical documentation completed
* Testing documentation finalized
* User guide written
* Heroku deployment successful
* Seed data with sample courses, channels, and posts added

### Discussion
* Addressed Heroku CI database schema issues (DATABASE_URL conflicts)
* Reviewed test suite execution in CI environment
* Discussed final presentation structure

### Next Steps
* Record demo video
* Prepare presentation slides
* Final code review and cleanup
* Submit project deliverables

---

## 12/5/24
### Final Sprint
### Progress
* All features completed and tested
* Documentation comprehensive and reviewed
* Demo video recorded
* Presentation prepared

### Accomplishments
* Successfully implemented full-featured course discussion platform
* Achieved high test coverage with RSpec and Cucumber
* Deployed to Heroku with working CI/CD
* Created detailed documentation for future development

### Retrospective Highlights
* Strong team collaboration throughout
* Effective use of Git branching and PR reviews
* Good division of work based on strengths
* Regular communication via group chat

---
