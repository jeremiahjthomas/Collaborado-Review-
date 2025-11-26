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
end
