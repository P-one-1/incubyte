# Project overview

*    What it does: Rails API for managing employees, calculating country-based final salaries, and exposing salary metrics.

*    Tech: Ruby on Rails, PostgreSQL (configurable), RSpec for tests, FactoryBot for test data, Faker for realistic seeds, JSON API responses.

# Getting started

##    Prerequisites

*        Ruby
        
*        Rails
        
*        Bundler
        
*        sqlite

##    Setup

*        bundle install

*        rails db:create

*        rails db:migrate

*        rails db:seed (optional for sample data)

##    Run the app

*        bundle exec rails server

*        Access at http://localhost:3000

# Routes (examples)

*    GET /employees

*    GET /employees/:id

*    POST /employees

*    PATCH /employees/:id

*    DELETE /employees/:id

*    GET /salaries/calculate?id=:employee_id

*    GET /salary_metrics/country_metrics?country=:country

*    GET /salary_metrics/job_title_metrics?job_title=:job_title

# Models and validations

##    Employee

*        Attributes: full_name:string, job_title:string, country:string, salary:decimal

*        Validations: presence for required fields; salary numericality

##    Key behavior

*        SalariesController calculates final_salary using country-based deductions.
        
*        SalaryMetricsController returns aggregated metrics.

# Testing (RSpec)

##    Tools: RSpec, FactoryBot, Faker

###    File locations:

*        spec/controllers/employees_controller_spec.rb

*        spec/controllers/salaries_controller_spec.rb

*        spec/controllers/salary_metrics_controller_spec.rb

*        spec/factories/employees.rb

###    Basic guidance:

*        Use factories to create test data: create(:employee, country: 'USA', salary: 100000)

*        Use Faker inside factories for realistic data

*        Assert numeric JSON values with to_f in tests to avoid type mismatches

# Development tips

*    Ensure API returns numeric values for salaries (float/int) to avoid string comparisons in tests.

*    If using JSON serializers, ensure they don’t convert numbers to strings.

*    Document endpoints with example requests/responses; consider OpenAPI for API contracts.

*    Add a small seed file (db/seeds.rb) to populate realistic sample data with Faker.