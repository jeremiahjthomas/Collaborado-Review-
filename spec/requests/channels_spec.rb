require 'rails_helper'

RSpec.describe 'Channels', type: :request do
  def login_as(user)
    allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(user)
  end

  describe 'GET course page shows channels' do
    let!(:course) { create(:course, name: 'CS101', department: 'CSCE', course_code: '101', description: 'Intro') }
    let!(:channel1) { Channel.create!(name: 'General', description: 'General discussion', course_id: course.id) }
    let!(:channel2) { Channel.create!(name: 'Homework', description: 'Homework help', course_id: course.id) }

    it 'renders the course page with channel names' do
      login_as(create(:user, role: 'student'))
      get "/courses/#{course.id}"
      expect(response).to have_http_status(:ok)
      expect(response.body).to include('General')
      expect(response.body).to include('Homework')
    end
  end

  describe 'GET /courses/:course_id/channels/:id' do
    let!(:course) { create(:course, name: 'CS102', department: 'CSCE', course_code: '102', description: 'Data Structures') }
    let!(:channel) { Channel.create!(name: 'Announcements', description: 'Course announcements', course_id: course.id) }
    let!(:student) { create(:user, role: 'student') }

    it 'renders the channel show page' do
      CourseEnrollment.create!(user: student, course: course)
      login_as(student)
      get "/courses/#{course.id}/channels/#{channel.id}"
      expect(response).to have_http_status(:ok)
      expect(response.body).to include('Announcements')
    end
  end

  describe 'POST /courses/:course_id/channels' do
    let!(:course) { create(:course, name: 'CS103', department: 'CSCE', course_code: '103', description: 'Algorithms') }

    it 'creates a channel and redirects back to course' do
      login_as(create(:user, role: 'admin'))
      expect {
        post "/courses/#{course.id}/channels", params: { channel: { name: 'Projects', description: 'Project discussions' } }
      }.to change { Channel.where(course_id: course.id).count }.by(1)

      expect(response).to redirect_to(course_path(course))
    end
  end

  describe 'PATCH /courses/:course_id/channels/:id' do
    let!(:course) { create(:course, name: 'CS104', department: 'CSCE', course_code: '104', description: 'Systems') }
    let!(:channel) { Channel.create!(name: 'Labs', description: 'Lab discussions', course_id: course.id) }

    it 'updates the channel and redirects' do
      login_as(create(:user, role: 'admin'))
      patch "/courses/#{course.id}/channels/#{channel.id}", params: { channel: { description: 'Updated lab info' } }

      expect(response).to redirect_to(course_path(course))
      expect(channel.reload.description).to eq('Updated lab info')
    end
  end

  describe 'DELETE /courses/:course_id/channels/:id' do
    let!(:course) { create(:course, name: 'CS105', department: 'CSCE', course_code: '105', description: 'Databases') }
    let!(:channel) { Channel.create!(name: 'Q&A', description: 'Questions and answers', course_id: course.id) }

    it 'deletes the channel and redirects' do
      login_as(create(:user, role: 'admin'))
      expect {
        delete "/courses/#{course.id}/channels/#{channel.id}"
      }.to change { Channel.where(course_id: course.id).count }.by(-1)

      expect(response).to redirect_to(course_path(course))
    end
  end
end
