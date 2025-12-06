# Sprint Retrospective

In the retrospective, we reflected on what went well, what could be improved, and action items for future sprints.

## What Went Well

### Team Collaboration
* **Strong Communication**: Regular sync-ups and quick response times in group chat
* **Clear Ownership**: Each team member had well-defined responsibilities (Nithin: Auth, Mihir: Courses, Hasitha: Channels/Posts, Kate: Comments)
* **Knowledge Sharing**: Team members helped each other with technical challenges
* **Prioritization**: Team made pragmatic decisions to defer rewards system to ensure core features were solid

### Development Process
* **Git Workflow**: Smooth workflow using feature branches and pull requests
* **Code Reviews**: Thorough PR reviews caught issues early
* **Test-Driven Development**: Writing tests alongside features improved code quality
* **Documentation**: Maintained comprehensive documentation throughout development

### Technical Achievements
* **Clean Architecture**: Well-structured MVC with clear separation of concerns
* **High Test Coverage**: Achieved ~85% coverage with RSpec and Cucumber
* **Successful Deployment**: Heroku deployment worked smoothly after environment config
* **Google OAuth**: Seamless authentication with domain restriction

## What Could Be Improved

### Technical Challenges
* **Heroku CI Issues**: Spent significant time debugging DATABASE_URL conflicts in test environment
  * Solution: Required `DATABASE_URL=` prefix for test commands in CI
* **Merge Conflicts**: Occasional conflicts when multiple people worked on related features
  * Could have been minimized with more frequent syncs
* **Asset Compilation**: Initial confusion about Dart Sass setup and watch mode
  * Resolved with better documentation in LOCAL_SETUP.md

### Process Improvements
* **Earlier Database Planning**: Some schema changes required migrations mid-sprint
  * Could have done more upfront design discussion
* **UI Consistency**: Some styling inconsistencies across pages initially
  * Would benefit from shared component library or style guide
* **Test Data Management**: Seed data evolved organically; could have planned it earlier
  * Would help with more consistent testing scenarios

### Communication
* **Feature Dependencies**: Some features had dependencies that weren't communicated early enough
  * Better upfront dependency mapping would help
* **PR Review Time**: Some PRs sat longer than ideal waiting for reviews
  * Could establish PR review SLA (e.g., within 24 hours)
* **Scope Adjustment**: Rewards system complexity discovered late in sprint
  * Should have validated feature complexity earlier to adjust scope proactively

## Action Items for Future Sprints

### Process Improvements
1. **Upfront Design Sessions**: 
   * Hold design discussions before sprint start
   * Create detailed database schema diagrams
   * Identify feature dependencies early

2. **PR Review Protocol**:
   * Establish 24-hour review SLA
   * Use GitHub draft PRs for work-in-progress
   * Add PR templates with checklist (tests, docs, migrations)

3. **Daily Standups**:
   * Consider brief async daily updates in chat
   * Share blockers and dependencies immediately
   * Coordinate work on shared components

### Technical Improvements
1. **CI/CD Enhancement**:
   * Document all environment-specific configurations
   * Add automated deployment checks
   * Set up staging environment for pre-production testing

2. **Code Quality**:
   * Add RuboCop to CI pipeline for consistent style
   * Increase test coverage goal to 90%
   * Add more edge case testing

3. **UI/UX Consistency**:
   * Create shared SCSS variables/mixins
   * Develop component library for common elements
   * Conduct UI review sessions before merging

4. **Documentation**:
   * Keep API documentation updated with code changes
   * Add inline code comments for complex logic
   * Create architecture diagrams for visual reference

### Team Development
1. **Knowledge Sharing**:
   * Short tech talks on complex features (e.g., OAuth flow, upvoting system)
   * Pair programming sessions for tricky problems
   * Share learnings from debugging sessions

2. **Testing Strategy**:
   * Add more integration tests for user flows
   * Test error handling and edge cases more thoroughly
   * Create reusable test helpers/factories

## Key Learnings

### Technical
* **Rails 8**: Learned new Rails 8 features and conventions
* **OAuth Integration**: Mastered Google OAuth with domain restrictions
* **Heroku Deployment**: Understood PostgreSQL vs SQLite differences in environments
* **Test Environment Configuration**: Learned importance of isolating test DB config

### Process
* **Feature Decomposition**: Breaking epics into user stories helped with parallel work
* **Regular Communication**: Frequent updates prevented duplicate work and confusion
* **Documentation**: Writing docs alongside code saved time at the end
* **Test-First Approach**: TDD caught bugs early and improved design

## Celebration

* Successfully delivered 18 out of 20 user stories (90%)
* Completed all core features for course discussion platform
* High test coverage (~90%)
* Clean, maintainable codebase
* Comprehensive documentation
* Smooth Heroku deployment
* Great team collaboration and pragmatic prioritization!

## Future Scope / Next Steps

### Deferred from Current Sprint
1. **Points/Rewards System**: Track user contribution points based on upvotes received
2. **Earned Rewards Display**: Dashboard showing user's accumulated points and achievements
3. **Moderator Role**: Additional role type for content moderation without full professor privileges

### Additional Enhancement Ideas
4. Add comment nesting for deeper discussions
5. Implement email notifications for post replies
6. Add file attachments to posts
7. Create admin dashboard for user management
8. Add analytics for course engagement
9. Implement real-time updates with Action Cable
10. Add search across all posts (not just channels)
11. Mobile app using Rails API
12. Badges and achievements system
---
