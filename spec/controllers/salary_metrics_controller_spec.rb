require 'rails_helper'

RSpec.describe SalaryMetricsController, type: :controller do
  describe 'GET #country_metrics' do
    context 'when employees exist for the country' do
      before do
        create(:employee, country: 'IND', salary: 50000)
        create(:employee, country: 'IND', salary: 70000)
        create(:employee, country: 'USA', salary: 60000) # Other country
      end

      it 'returns average, minimum, and maximum salary for the country' do
        get :country_metrics, params: { country: 'IND' }
        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)
        metrics = json['IND']
        expect(metrics['average_salary']).to eq(60000.0)
        expect(metrics['minimum_salary']).to eq(50000)
        expect(metrics['maximum_salary']).to eq(70000)
      end
    end

    context 'when no employees exist for the country' do
      it 'returns zero for all metrics' do
        get :country_metrics, params: { country: 'NonExistentCountry' }
        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)
        metrics = json['NonExistentCountry']
        expect(metrics['average_salary']).to eq(0.0)
        expect(metrics['minimum_salary']).to eq(0.0)
        expect(metrics['maximum_salary']).to eq(0.0)
      end
    end
  end

  describe 'GET #job_title_metrics' do
    context 'when employees exist for the job title' do
      before do
        create(:employee, job_title: 'Engineer', salary: 45000)
        create(:employee, job_title: 'Engineer', salary: 55000)
        create(:employee, job_title: 'Manager', salary: 65000) # Other title
      end

      it 'returns average salary for the job title' do
        get :job_title_metrics, params: { job_title: 'Engineer' }
        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)
        metrics = json['Engineer']
        expect(metrics['average_salary']).to eq(50000.0)
        expect(metrics.keys).to contain_exactly('average_salary')
      end
    end

    context 'when no employees exist for the job title' do
      it 'returns zero for average salary' do
        get :job_title_metrics, params: { job_title: 'NonExistentJob' }
        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)
        metrics = json['NonExistentJob']
        expect(metrics['average_salary']).to eq(0.0)
      end
    end
  end
end
