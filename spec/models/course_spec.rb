require 'rails_helper'

RSpec.describe Course, type: :model do
  let(:user) { create(:user, role: 'professor') }

  describe 'validations' do
    it 'is valid with valid attributes' do
      course = Course.new(
        name: 'Software Engineering',
        department: 'CSCE',
        course_code: '606',
        instructor: 'Dr. Jane Smith',
        description: 'Advanced course',
        creator: user
      )
      expect(course).to be_valid
    end

    it 'requires a name' do
      course = Course.new(department: 'CSCE', course_code: '606', creator: user)
      expect(course).not_to be_valid
      expect(course.errors[:name]).to include("can't be blank")
    end

    it 'requires a department' do
      course = Course.new(name: 'Test Course', course_code: '606', creator: user)
      expect(course).not_to be_valid
      expect(course.errors[:department]).to include("can't be blank")
    end

    it 'requires a course_code' do
      course = Course.new(name: 'Test Course', department: 'CSCE', creator: user)
      expect(course).not_to be_valid
      expect(course.errors[:course_code]).to include("can't be blank")
    end

    it 'validates department is in allowed list' do
      course = Course.new(
        name: 'Test Course',
        department: 'INVALID',
        course_code: '606',
        creator: user
      )
      expect(course).not_to be_valid
      expect(course.errors[:department]).to include('is not included in the list')
    end

    it 'allows valid departments' do
      %w[CSCE MATH ENGL HIST BIOL].each do |dept|
        course = Course.new(
          name: 'Test Course',
          department: dept,
          course_code: '606',
          creator: user
        )
        expect(course).to be_valid, "Department #{dept} should be valid"
      end
    end

    it 'validates course_code format (numbers only)' do
      course = Course.new(
        name: 'Test Course',
        department: 'CSCE',
        course_code: 'ABC',
        creator: user
      )
      expect(course).not_to be_valid
      expect(course.errors[:course_code]).to include('must be a number')
    end

    it 'allows numeric course codes' do
      course = Course.new(
        name: 'Test Course',
        department: 'CSCE',
        course_code: '606',
        creator: user
      )
      expect(course).to be_valid
    end
  end

  describe 'associations' do
    it 'belongs to creator' do
      association = Course.reflect_on_association(:creator)
      expect(association.macro).to eq(:belongs_to)
      expect(association.options[:class_name]).to eq('User')
    end

    it 'has many channels' do
      association = Course.reflect_on_association(:channels)
      expect(association.macro).to eq(:has_many)
    end

    it 'has many course_enrollments' do
      association = Course.reflect_on_association(:course_enrollments)
      expect(association.macro).to eq(:has_many)
    end
  end

  describe 'instance methods' do
    let(:course) { create(:course, department: 'CSCE', course_code: '606', name: 'Software Engineering') }

    describe '#full_code' do
      it 'returns department and course code combined' do
        expect(course.full_code).to eq('CSCE 606')
      end
    end

    describe '#display_name' do
      it 'returns full code and name' do
        expect(course.display_name).to eq('CSCE 606 - Software Engineering')
      end
    end
  end

  describe 'callbacks' do
    it 'creates a default channel after creation' do
      course = create(:course, name: 'Test Course', department: 'CSCE', course_code: '606')
      expect(course.channels.count).to eq(1)
      expect(course.channels.first.name).to eq('Test Course - General Discussion')
    end
  end

  describe 'class methods' do
    describe '.departments' do
      it 'returns the list of valid departments' do
        expect(Course.departments).to include('CSCE', 'MATH', 'ENGL')
        expect(Course.departments).to be_an(Array)
      end
    end

    describe '.department_options' do
      it 'returns department options for select' do
        options = Course.department_options
        expect(options).to include([ 'CSCE - Computer Sci & Engr', 'CSCE' ])
        expect(options).to include([ 'MATH - Mathematics', 'MATH' ])
      end
    end
  end
end
