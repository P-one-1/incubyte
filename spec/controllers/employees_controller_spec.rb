require 'rails_helper'

RSpec.describe EmployeesController, type: :controller do
  describe 'GET #index' do
    context 'when employees exist' do
      it 'returns a list of employees' do
        create_list(:employee, 2)
        get :index
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body).size).to eq(2)
      end
    end

    context 'when no employees exist' do
      it 'returns an empty array' do
        get :index
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)).to eq([])
      end
    end
  end

  describe 'GET #show' do
    let(:employee) { create(:employee) }

    context 'when employee exists' do
      it 'returns the employee details' do
        get :show, params: { id: employee.id }
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)['id']).to eq(employee.id)
      end
    end

    context 'when employee does not exist' do
      it 'returns a not found error' do
        get :show, params: { id: 999 }
        expect(response).to have_http_status(:not_found)
        expect(JSON.parse(response.body)['error']).to eq('Employee not found')
      end
    end
  end

  describe 'POST #create' do
    context 'with valid parameters' do
      it 'creates a new employee' do
        name = Faker::Name.name
        expect {
          post :create, params: { employee: attributes_for(:employee, full_name: name ) }
        }.to change(Employee, :count).by(1)
        expect(response).to have_http_status(:created)
        expect(JSON.parse(response.body)['full_name']).to eq(name)
      end
    end

    context 'with invalid parameters' do
      it 'does not create an employee and returns errors' do
        expect {
          post :create, params: { employee: attributes_for(:employee, full_name: nil) }
        }.not_to change(Employee, :count)
        expect(response).to have_http_status(422)
        expect(JSON.parse(response.body)['errors']).to be_present
      end
    end
  end

  describe 'PATCH #update' do
    let(:employee) { create(:employee) }

    context 'with valid parameters' do
      it 'updates the employee' do
        patch :update, params: { id: employee.id, employee: { full_name: 'Jane Doe' } }
        expect(response).to have_http_status(:ok)
        expect(employee.reload.full_name).to eq('Jane Doe')
      end
    end

    context 'with invalid parameters' do
      it 'does not update the employee and returns errors' do
        patch :update, params: { id: employee.id, employee: { full_name: nil } }
        expect(response).to have_http_status(422)
        expect(JSON.parse(response.body)['errors']).to be_present
      end
    end

    context 'when employee does not exist' do
      it 'returns a not found error' do
        patch :update, params: { id: 999, employee: attributes_for(:employee) }
        expect(response).to have_http_status(:not_found)
        expect(JSON.parse(response.body)['error']).to eq('Employee not found')
      end
    end
  end

  describe 'DELETE #destroy' do
    let(:employee) { create(:employee) }

    context 'when employee exists' do
      it 'deletes the employee' do
        expect {
          delete :destroy, params: { id: employee.id }
        }.to change(Employee, :count).by(0)
        expect(response).to have_http_status(:no_content)
      end
    end

    context 'when employee does not exist' do
      it 'returns a not found error' do
        delete :destroy, params: { id: 999 }
        expect(response).to have_http_status(:not_found)
        expect(JSON.parse(response.body)['error']).to eq('Employee not found')
      end
    end
  end
end
