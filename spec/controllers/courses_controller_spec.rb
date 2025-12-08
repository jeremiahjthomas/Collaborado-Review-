require 'rails_helper'

RSpec.describe CoursesController, type: :controller do
  let(:user) { create(:user) }

  before do
    session[:user_id] = user.id
  end

  describe 'authorization based on role' do
    context 'when user is an admin' do
      before { user.update!(role: 'admin') }

      it 'allows access to new course action' do
        get :new
        expect(response).to be_successful
      end

      it 'allows access to create course action' do
        post :create, params: {
          course: {
            name: 'Test Course',
            department: 'CSCE',
            course_code: '101',
            instructor: 'Dr. Test'
          }
        }
        expect(response).to redirect_to(assigns(:course))
      end
    end

    context 'when user is a student' do
      before { user.update!(role: 'student') }

      it 'denies access to new course action' do
        get :new
        expect(response).to redirect_to(dashboard_path)
        expect(flash[:alert]).to eq('Access Denied')
      end

      it 'denies access to create course action' do
        post :create, params: { course: { name: 'Test Course', course_number: 'CS101', section: '500' } }
        expect(response).to redirect_to(dashboard_path)
        expect(flash[:alert]).to eq('Access Denied')
      end
    end

    context 'when admin changes role to student' do
      before { user.update!(role: 'admin') }

      it 'loses course creation access after role change' do
        # Verify admin can access
        get :new
        expect(response).to be_successful

        # Change role to student
        user.update!(role: 'student')

        # Verify student cannot access
        get :new
        expect(response).to redirect_to(dashboard_path)
        expect(flash[:alert]).to eq('Access Denied')
      end
    end

    context 'when student changes role to admin' do
      before { user.update!(role: 'student') }

      it 'gains course creation access after role change' do
        # Verify student cannot access
        get :new
        expect(response).to redirect_to(dashboard_path)
        expect(flash[:alert]).to eq('Access Denied')

        # Change role to admin
        user.update!(role: 'admin')

        # Verify admin can access
        get :new
        expect(response).to be_successful
      end
    end
  end

  describe 'GET #show with channel search' do
    let(:course) { create(:course, creator: user) }
    let!(:channel1) { create(:channel, name: 'Custom General', description: 'Main discussion area', course: course) }
    let!(:channel2) { create(:channel, name: 'Homework Help', description: 'Get help with assignments', course: course) }
    let!(:channel3) { create(:channel, name: 'Project Ideas', description: 'Brainstorm project concepts', course: course) }

    before { user.update!(role: 'admin') }

    context 'without search parameter' do
      it 'shows all channels including default' do
        get :show, params: { id: course.id }
        channels = assigns(:channels)
        expect(channels).to include(channel1, channel2, channel3)
        # Also has the default channel created by the course
        expect(channels.count).to eq(4)
      end
    end

    context 'with search parameter matching channel name' do
      it 'filters channels by name' do
        get :show, params: { id: course.id, search: 'Homework' }
        expect(assigns(:channels)).to include(channel2)
        expect(assigns(:channels)).not_to include(channel1, channel3)
      end

      it 'is case insensitive' do
        get :show, params: { id: course.id, search: 'homework' }
        expect(assigns(:channels)).to include(channel2)
        expect(assigns(:channels)).not_to include(channel1, channel3)
      end
    end

    context 'with search parameter matching channel description' do
      it 'filters channels by description' do
        get :show, params: { id: course.id, search: 'assignments' }
        expect(assigns(:channels)).to include(channel2)
        expect(assigns(:channels)).not_to include(channel1, channel3)
      end
    end

    context 'with search parameter matching multiple channels' do
      it 'returns all matching channels' do
        get :show, params: { id: course.id, search: 'General' }
        channels = assigns(:channels)
        expect(channels).to include(channel1)
        expect(channels).not_to include(channel2, channel3)
        # Should also include the default "General Discussion" channel
        expect(channels.count).to eq(2)
      end
    end

    context 'with empty search parameter' do
      it 'shows all channels' do
        get :show, params: { id: course.id, search: '' }
        channels = assigns(:channels)
        expect(channels).to include(channel1, channel2, channel3)
        expect(channels.count).to eq(4)
      end
    end

    context 'with search parameter matching no channels' do
      it 'returns empty result' do
        get :show, params: { id: course.id, search: 'nonexistent' }
        expect(assigns(:channels)).to be_empty
      end
    end

    context 'with search parameter matching post content' do
      let!(:post1) { create(:post, content: 'Welcome to the debugging workshop', channel: channel1, user: user) }
      let!(:post2) { create(:post, content: 'Submit your assignments here', channel: channel2, user: user) }

      it 'filters channels by post content' do
        get :show, params: { id: course.id, search: 'debugging' }
        expect(assigns(:channels)).to include(channel1)
        expect(assigns(:channels)).not_to include(channel2, channel3)
      end

      it 'is case insensitive for post content' do
        get :show, params: { id: course.id, search: 'DEBUGGING' }
        expect(assigns(:channels)).to include(channel1)
        expect(assigns(:channels)).not_to include(channel2, channel3)
      end

      it 'matches partial words in post content' do
        get :show, params: { id: course.id, search: 'workshop' }
        expect(assigns(:channels)).to include(channel1)
        expect(assigns(:channels)).not_to include(channel2, channel3)
      end
    end

    context 'with search parameter matching comment content' do
      let!(:post1) { create(:post, content: 'General discussion post', channel: channel1, user: user) }
      let!(:post2) { create(:post, content: 'Another post', channel: channel2, user: user) }
      let!(:comment1) { create(:comment, content: 'Great unit testing strategies here', post: post1, user: user) }
      let!(:comment2) { create(:comment, content: 'Need help with mobile app development', post: post2, user: user) }

      it 'filters channels by comment content' do
        get :show, params: { id: course.id, search: 'unit testing' }
        expect(assigns(:channels)).to include(channel1)
        expect(assigns(:channels)).not_to include(channel2, channel3)
      end

      it 'is case insensitive for comment content' do
        get :show, params: { id: course.id, search: 'MOBILE APP' }
        expect(assigns(:channels)).to include(channel2)
        expect(assigns(:channels)).not_to include(channel1, channel3)
      end
    end

    context 'with search parameter matching both posts and comments' do
      let!(:post1) { create(:post, content: 'Database assignment guidelines', channel: channel1, user: user) }
      let!(:post2) { create(:post, content: 'General post', channel: channel2, user: user) }
      let!(:comment1) { create(:comment, content: 'Help with database schema design', post: post2, user: user) }

      it 'returns channels with matching content in either posts or comments' do
        get :show, params: { id: course.id, search: 'database' }
        channels = assigns(:channels)
        expect(channels).to include(channel1, channel2)
        expect(channels).not_to include(channel3)
      end
    end

    context 'search priority testing' do
      let!(:channel_with_database_name) { create(:channel, name: 'Database Discussion', course: course) }
      let!(:post_with_database_content) { create(:post, content: 'Looking for database help', channel: channel3, user: user) }

      it 'returns all channels matching the search term regardless of match type' do
        get :show, params: { id: course.id, search: 'database' }
        channels = assigns(:channels)
        expect(channels).to include(channel_with_database_name, channel3)
      end
    end
  end

  describe 'Course CRUD with new fields' do
    before { user.update!(role: 'admin') }

    describe 'GET #new' do
      it 'assigns a new course with default values' do
        get :new
        expect(assigns(:course)).to be_a_new(Course)
      end
    end

    describe 'POST #create with department and course_code' do
      let(:valid_params) do
        {
          course: {
            name: 'Software Engineering',
            department: 'CSCE',
            course_code: '606',
            instructor: 'Dr. Jane Smith',
            description: 'Advanced software engineering'
          }
        }
      end

      let(:invalid_params_no_department) do
        {
          course: {
            name: 'Software Engineering',
            course_code: '606',
            instructor: 'Dr. Jane Smith',
            description: 'Advanced software engineering'
          }
        }
      end

      let(:invalid_params_no_course_code) do
        {
          course: {
            name: 'Software Engineering',
            department: 'CSCE',
            instructor: 'Dr. Jane Smith',
            description: 'Advanced software engineering'
          }
        }
      end

      context 'with valid parameters' do
        it 'creates a new course' do
          expect {
            post :create, params: valid_params
          }.to change(Course, :count).by(1)
        end

        it 'assigns course attributes correctly' do
          post :create, params: valid_params
          course = assigns(:course)
          expect(course.name).to eq('Software Engineering')
          expect(course.department).to eq('CSCE')
          expect(course.course_code).to eq('606')
          expect(course.instructor).to eq('Dr. Jane Smith')
        end

        it 'redirects to the course' do
          post :create, params: valid_params
          expect(response).to redirect_to(assigns(:course))
        end
      end

      context 'with missing department' do
        it 'does not create a course' do
          expect {
            post :create, params: invalid_params_no_department
          }.not_to change(Course, :count)
        end

        it 'renders new template with errors' do
          post :create, params: invalid_params_no_department
          expect(response).to render_template(:new)
          expect(assigns(:course).errors[:department]).to include("can't be blank")
        end
      end

      context 'with missing course code' do
        it 'does not create a course' do
          expect {
            post :create, params: invalid_params_no_course_code
          }.not_to change(Course, :count)
        end

        it 'renders new template with errors' do
          post :create, params: invalid_params_no_course_code
          expect(response).to render_template(:new)
          expect(assigns(:course).errors[:course_code]).to include("can't be blank")
        end
      end
    end

    describe 'PUT #update with new fields' do
      let(:course) { create(:course, creator: user, department: 'CSCE', course_code: '606', instructor: 'Dr. Old Name') }

      let(:valid_update_params) do
        {
          id: course.id,
          course: {
            name: 'Updated Course',
            department: 'MATH',
            course_code: '608',
            instructor: 'Dr. New Name',
            description: 'Updated description'
          }
        }
      end

      it 'updates course attributes' do
        put :update, params: valid_update_params
        course.reload
        expect(course.name).to eq('Updated Course')
        expect(course.department).to eq('MATH')
        expect(course.course_code).to eq('608')
        expect(course.instructor).to eq('Dr. New Name')
      end

      it 'redirects to the course' do
        put :update, params: valid_update_params
        expect(response).to redirect_to(course)
      end
    end
  end
end
