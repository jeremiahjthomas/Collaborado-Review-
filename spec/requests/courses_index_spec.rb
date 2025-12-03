require 'rails_helper'

RSpec.describe "Courses Index", type: :request do
  let(:user) { FactoryBot.create(:user, role: 'student') }
  let(:professor) { FactoryBot.create(:user, role: 'professor') }
  
  before do
    allow_any_instance_of(ApplicationController).to receive(:current_user).and_return(user)
  end

  describe "GET /courses" do
    let!(:csce_course) { FactoryBot.create(:course, name: "Software Engineering", department: "CSCE", course_code: "606", instructor: "Dr. Smith") }
    let!(:math_course) { FactoryBot.create(:course, name: "Calculus I", department: "MATH", course_code: "151", instructor: "Dr. Johnson") }
    let!(:phys_course) { FactoryBot.create(:course, name: "Physics I", department: "PHYS", course_code: "206", instructor: "Dr. Wilson") }

    context "without filters" do
      it "displays all courses" do
        get courses_path
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Software Engineering")
        expect(response.body).to include("Calculus I") 
        expect(response.body).to include("Physics I")
        expect(response.body).to include("All Courses")
      end

      it "displays department filter dropdown" do
        get courses_path
        
        expect(response.body).to include('<select')
        expect(response.body).to include('Department')
        expect(response.body).to include('All Departments')
      end

      it "displays search input" do
        get courses_path
        
        expect(response.body).to include('type="text"')
        expect(response.body).to include('name="search"')
      end
    end

    context "with department filter" do
      it "filters courses by department" do
        get courses_path, params: { department: "CSCE" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Software Engineering")
        expect(response.body).not_to include("Calculus I")
        expect(response.body).not_to include("Physics I")
      end

      it "shows all courses when department is 'all'" do
        get courses_path, params: { department: "all" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Software Engineering")
        expect(response.body).to include("Calculus I")
        expect(response.body).to include("Physics I")
      end

      it "shows no results for department with no courses" do
        get courses_path, params: { department: "ACCT" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("No courses found")
        expect(response.body).not_to include("Software Engineering")
      end
    end

    context "with search filter" do
      it "searches courses by name" do
        get courses_path, params: { search: "Engineering" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Software Engineering")
        expect(response.body).not_to include("Calculus I")
        expect(response.body).not_to include("Physics I")
      end

      it "searches courses by instructor" do
        get courses_path, params: { search: "Johnson" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Calculus I")
        expect(response.body).not_to include("Software Engineering")
        expect(response.body).not_to include("Physics I")
      end

      it "searches courses by course code" do
        get courses_path, params: { search: "606" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Software Engineering")
        expect(response.body).not_to include("Calculus I")
        expect(response.body).not_to include("Physics I")
      end

      it "is case insensitive" do
        get courses_path, params: { search: "engineering" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Software Engineering")
      end

      it "shows no results for non-matching search" do
        get courses_path, params: { search: "Nonexistent" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("No courses found")
        expect(response.body).not_to include("Software Engineering")
      end
    end

    context "with combined filters" do
      it "applies both department and search filters" do
        get courses_path, params: { department: "MATH", search: "Calculus" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("Calculus I")
        expect(response.body).not_to include("Software Engineering")
        expect(response.body).not_to include("Physics I")
      end

      it "shows no results when filters don't match any courses" do
        get courses_path, params: { department: "MATH", search: "Engineering" }
        
        expect(response).to have_http_status(:success)
        expect(response.body).to include("No courses found")
      end
    end

    context "ordering" do
      it "orders courses by department, then course code, then name" do
        get courses_path
        
        expect(response).to have_http_status(:success)
        # Check that CSCE comes before MATH which comes before PHYS
        body = response.body
        csce_pos = body.index("CSCE 606")
        math_pos = body.index("MATH 151")
        phys_pos = body.index("PHYS 206")
        
        expect(csce_pos).to be < math_pos
        expect(math_pos).to be < phys_pos
      end
    end
  end

  describe "department assignment" do
    it "assigns all available departments regardless of existing courses" do
      FactoryBot.create(:course, department: "CSCE")
      FactoryBot.create(:course, department: "MATH")
      
      get courses_path
      
      expect(assigns(:departments)).to include("CSCE", "MATH", "ACCT", "PHYS")
      expect(assigns(:departments).size).to eq(Course.departments.size)
    end

    it "shows all departments even when no courses exist" do
      Course.destroy_all
      
      get courses_path
      
      expect(assigns(:departments)).to include("CSCE", "MATH", "ACCT", "PHYS")
      expect(assigns(:departments).size).to eq(Course.departments.size)
      expect(response.body).to include("No courses available")
    end
  end
end