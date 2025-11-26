require 'rails_helper'

RSpec.describe 'Channels API', type: :request do
  describe 'GET /courses/:course_id/channels' do
    let!(:course) { Course.create!(name: 'CS101', crn: '10101', description: 'Intro', created_by: nil) }
    let!(:channel1) { Channel.create!(name: 'General', description: 'General discussion', course_id: course.id) }
    let!(:channel2) { Channel.create!(name: 'Homework', description: 'Homework help', course_id: course.id) }

    it 'returns a list of channels for the course as JSON' do
      get "/courses/#{course.id}/channels"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json).to be_an(Array)
      expect(json.size).to eq(2)
      names = json.map { |c| c['name'] }
      expect(names).to contain_exactly('General', 'Homework')
    end
  end

  describe 'GET /courses/:course_id/channels/:id' do
    let!(:course) { Course.create!(name: 'CS102', crn: '10202', description: 'Data Structures', created_by: nil) }
    let!(:channel) { Channel.create!(name: 'Announcements', description: 'Course announcements', course_id: course.id) }

    it 'returns the specific channel as JSON' do
      get "/courses/#{course.id}/channels/#{channel.id}"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json['id']).to eq(channel.id)
      expect(json['name']).to eq('Announcements')
      expect(json['course_id']).to eq(course.id)
    end
  end

  describe 'POST /courses/:course_id/channels' do
    let!(:course) { Course.create!(name: 'CS103', crn: '10303', description: 'Algorithms', created_by: nil) }

    it 'creates a channel and returns it as JSON' do
      expect {
        post "/courses/#{course.id}/channels", params: { channel: { name: 'Projects', description: 'Project discussions' } }
      }.to change { Channel.where(course_id: course.id).count }.by(1)

      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)
      expect(json['name']).to eq('Projects')
      expect(json['course_id']).to eq(course.id)
    end
  end

  describe 'PATCH /courses/:course_id/channels/:id' do
    let!(:course) { Course.create!(name: 'CS104', crn: '10404', description: 'Systems', created_by: nil) }
    let!(:channel) { Channel.create!(name: 'Labs', description: 'Lab discussions', course_id: course.id) }

    it 'updates the channel and returns the updated JSON' do
      patch "/courses/#{course.id}/channels/#{channel.id}", params: { channel: { description: 'Updated lab info' } }

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json['description']).to eq('Updated lab info')
    end
  end

  describe 'DELETE /courses/:course_id/channels/:id' do
    let!(:course) { Course.create!(name: 'CS105', crn: '10505', description: 'Databases', created_by: nil) }
    let!(:channel) { Channel.create!(name: 'Q&A', description: 'Questions and answers', course_id: course.id) }

    it 'deletes the channel and returns no content' do
      expect {
        delete "/courses/#{course.id}/channels/#{channel.id}"
      }.to change { Channel.where(course_id: course.id).count }.by(-1)

      expect(response).to have_http_status(:no_content)
      expect(response.body).to be_empty
    end
  end
end
