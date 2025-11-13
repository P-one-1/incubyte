class SalariesController < ApplicationController
    before_action :set_employee, only: %i[calculate]

    # GET /salaries/calculate
    def calculate
        base_salary = @employee.salary
        country = @employee.country
        deduction_rate = deduction_rate_for(country)
        
        final_salary = (base_salary - (base_salary * deduction_rate)).round(2)
        
        render json: final_salary.to_f, status: :ok
    end

    private

    def deduction_rate_for(country)
        case country
        when 'USA'
            0.12
        when 'IND'
            0.10
        else
            0.0
        end
    end

    def set_employee
        @employee = Employee.find(params[:id])
    rescue ActiveRecord::RecordNotFound
        render json: { error: 'Employee not found' }, status: :not_found
    end
end
