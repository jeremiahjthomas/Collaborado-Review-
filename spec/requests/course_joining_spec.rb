require 'rails_helper'

RSpec.describe "Course Joining", type: :request do
  let(:student) { FactoryBot.create(:user, role: 'student') }
  let(:professor) { FactoryBot.create(:user, role: 'professor') }
  let(:ta) { FactoryBot.create(:user, role: 'ta') }
  let(:course) { FactoryBot.create(:course, name: "Software Engineering", department: "CSCE", course_code: "606") }
  
  before do
    allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(student)
  end

  describe "POST /courses/:id/join" do
    context "when user is a student" do
      it "creates course enrollment" do
        expect {
          post join_course_path(course)
        }.to change(CourseEnrollment, :count).by(1)
      end

      it "associates enrollment with correct user and course" do
        post join_course_path(course)
        
        enrollment = CourseEnrollment.last
        expect(enrollment.user).to eq(student)
        expect(enrollment.course).to eq(course)
      end

      it "redirects to course with success message" do
        post join_course_path(course)
        
        expect(response).to redirect_to(course_path(course))
        follow_redirect!
        expect(response.body).to include("Successfully joined")
      end

      it "prevents duplicate enrollments" do
        CourseEnrollment.create!(user: student, course: course)
        
        expect {
          post join_course_path(course)
        }.not_to change(CourseEnrollment, :count)
        
        expect(response).to redirect_to(course_path(course))
        follow_redirect!
        expect(response.body).to include("already joined")
      end
    end

    context "when user is a professor" do
      before do
        allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(professor)
      end

      it "does not create enrollment for professors" do
        expect {
          post join_course_path(course)
        }.not_to change(CourseEnrollment, :count)
        
        expect(response).to redirect_to(course_path(course))
        follow_redirect!
        expect(response.body).to include("Professors don&#39;t need to join courses")
      end
    end

    context "when user is a TA" do
      before do
        allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(ta)
      end

      it "does not create enrollment for TAs" do
        expect {
          post join_course_path(course)
        }.not_to change(CourseEnrollment, :count)
        
        expect(response).to redirect_to(course_path(course))
        follow_redirect!
        expect(response.body).to include("TAs don&#39;t need to join courses")
      end
    end
  end

  describe "DELETE /courses/:id/leave" do
    let!(:enrollment) { CourseEnrollment.create!(user: student, course: course) }

    context "when user is enrolled" do
      it "destroys course enrollment" do
        expect {
          delete leave_course_path(course)
        }.to change(CourseEnrollment, :count).by(-1)
      end

      it "redirects to course with success message" do
        delete leave_course_path(course)
        
        expect(response).to redirect_to(course_path(course))
        follow_redirect!
        expect(response.body).to include("Successfully left")
      end
    end

    context "when user is not enrolled" do
      before { enrollment.destroy }

      it "does not change enrollment count" do
        expect {
          delete leave_course_path(course)
        }.not_to change(CourseEnrollment, :count)
        
        expect(response).to redirect_to(course_path(course))
        follow_redirect!
        expect(response.body).to include("not enrolled")
      end
    end
  end

  describe "GET /courses/:id (course show with enrollment status)" do
    context "when student is not enrolled" do
      it "shows Join Course button" do
        get course_path(course)
        
        expect(response.body).to include("Join Course")
        expect(response.body).not_to include("Leave Course")
      end

      it "does not show New Post link" do
        get course_path(course)
        
        expect(response.body).not_to include("New Post")
      end
    end

    context "when student is enrolled" do
      before { CourseEnrollment.create!(user: student, course: course) }

      it "shows Leave Course button" do
        get course_path(course)
        
        expect(response.body).to include("Leave Course")
        expect(response.body).not_to include("Join Course")
      end

      it "shows New Post link in channels" do
        get course_path(course)
        expect(response.body).to include("General Discussion")
        
        # Visit the channel to see New Post link
        channel = course.channels.first
        get course_channel_path(course, channel)
        expect(response.body).to include("New Post")
      end
    end

    context "when user is professor" do
      before do
        allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(professor)
      end

      it "shows management options without join/leave buttons" do
        get course_path(course)
        
        expect(response.body).to include("Edit")
        expect(response.body).to include("Delete")
        expect(response.body).not_to include("Join Course")
        expect(response.body).not_to include("Leave Course")
      end
    end

    context "when user is TA" do
      before do
        allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(ta)
      end

      it "shows interaction options without management or join/leave buttons" do
        get course_path(course)
        
        expect(response.body).not_to include("Edit Course")
        expect(response.body).not_to include("Delete Course")
        expect(response.body).not_to include("Join Course")
        expect(response.body).not_to include("Leave Course")
      end
    end
  end
end

RSpec.describe "Dashboard with Course Enrollment", type: :request do
  let(:student) { FactoryBot.create(:user, role: 'student') }
  let(:course1) { FactoryBot.create(:course, name: "Software Engineering", department: "CSCE", course_code: "606") }
  let(:course2) { FactoryBot.create(:course, name: "Data Structures", department: "CSCE", course_code: "221") }
  
  before do
    allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(student)
  end

  describe "GET /dashboard" do
    context "when student has no enrollments" do
      it "shows empty state message" do
        get dashboard_path
        
        expect(response.body).to include("No courses yet")
        expect(response.body).to include("You're not enrolled in any courses")
      end
    end

    context "when student is enrolled in some courses" do
      before do
        CourseEnrollment.create!(user: student, course: course1)
        # course2 exists but student is not enrolled
      end

      it "shows only enrolled courses" do
        get dashboard_path
        
        expect(response.body).to include("Software Engineering")
        expect(response.body).not_to include("Data Structures")
      end
    end

    context "when student is enrolled in multiple courses" do
      before do
        CourseEnrollment.create!(user: student, course: course1)
        CourseEnrollment.create!(user: student, course: course2)
      end

      it "shows all enrolled courses" do
        get dashboard_path
        
        expect(response.body).to include("Software Engineering")
        expect(response.body).to include("Data Structures")
      end
    end
  end
end

RSpec.describe Course, type: :model do
  let(:user) { FactoryBot.create(:user) }
  let(:course) { FactoryBot.create(:course) }

  describe "#enrolled_by?" do
    it "returns true when user is enrolled" do
      CourseEnrollment.create!(user: user, course: course)
      
      expect(course.enrolled_by?(user)).to be true
    end

    it "returns false when user is not enrolled" do
      expect(course.enrolled_by?(user)).to be false
    end

    it "returns false when user is nil" do
      expect(course.enrolled_by?(nil)).to be false
    end
  end
end

RSpec.describe CourseEnrollment, type: :model do
  let(:user) { FactoryBot.create(:user) }
  let(:course) { FactoryBot.create(:course) }

  describe "validations" do
    it "is valid with user and course" do
      enrollment = CourseEnrollment.new(user: user, course: course)
      
      expect(enrollment).to be_valid
    end

    it "requires a user" do
      enrollment = CourseEnrollment.new(course: course)
      
      expect(enrollment).not_to be_valid
      expect(enrollment.errors[:user]).to include("must exist")
    end

    it "requires a course" do
      enrollment = CourseEnrollment.new(user: user)
      
      expect(enrollment).not_to be_valid
      expect(enrollment.errors[:course]).to include("must exist")
    end

    it "prevents duplicate enrollments" do
      CourseEnrollment.create!(user: user, course: course)
      duplicate = CourseEnrollment.new(user: user, course: course)
      
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:user_id]).to include("has already been taken")
    end
  end

  describe "associations" do
    it "belongs to user" do
      enrollment = CourseEnrollment.new(user: user, course: course)
      
      expect(enrollment.user).to eq(user)
    end

    it "belongs to course" do
      enrollment = CourseEnrollment.new(user: user, course: course)
      
      expect(enrollment.course).to eq(course)
    end
  end
end