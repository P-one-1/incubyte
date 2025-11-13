class SalaryMetricsController < ApplicationController

  # GET /salary_metrics/country_metrics
  def country_metrics
    country = params[:country]
    salaries = Employee.where(country: country).pluck(:salary)
    metrics = calculate_salary_metrics(salaries, [:average, :minimum, :maximum])

    render json: { country => metrics }, status: :ok
  end

  # GET /salary_metrics/job_title_metrics
  def job_title_metrics
    job_title = params[:job_title]
    salaries = Employee.where(job_title: job_title).pluck(:salary)
    metrics = calculate_salary_metrics(salaries, [:average])

    render json: { job_title => metrics }, status: :ok
  end

  private

  def calculate_salary_metrics(salaries, metrics = [:average])
    metrics.each_with_object({}) do |metric, result|
      result["#{metric}_salary".to_sym] = if salaries.any?
        case metric
        when :average
          salaries.sum.to_f / salaries.size
        when :minimum
          salaries.min.to_f
        when :maximum
          salaries.max.to_f
        end
      else
        0.0
      end
    end
  end
end
