require 'rails_helper'

RSpec.describe SalariesController, type: :controller do
  describe 'GET #calculate' do
    let(:employee_usa) { create(:employee, country: 'USA', salary: 100000) }
    let(:employee_ind) { create(:employee, country: 'IND', salary: 80000) }
    let(:employee_other) { create(:employee, country: 'UK', salary: 60000) }

    context 'when the employee exists' do
      context 'for USA' do
        it 'returns the correct final salary after deduction' do
          get :calculate, params: { id: employee_usa.id }
          expect(response).to have_http_status(:ok)
          expect(response.body.to_f).to eq(88000.0)
        end
      end

      context 'for IND' do
        it 'returns the correct final salary after deduction' do
          get :calculate, params: { id: employee_ind.id }
          expect(response).to have_http_status(:ok)
          expect(response.body.to_f).to eq(72000.0)
        end
      end

      context 'for other countries' do
        it 'returns the correct final salary with no deduction' do
          get :calculate, params: { id: employee_other.id }
          expect(response).to have_http_status(:ok)
          expect(response.body.to_f).to eq(60000.0)
        end
      end
    end

    context 'when the employee does not exist' do
      it 'returns a not found error' do
        get :calculate, params: { id: 999 }
        expect(response).to have_http_status(:not_found)
        expect(JSON.parse(response.body)['error']).to eq('Employee not found')
      end
    end
  end
end
