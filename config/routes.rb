Rails.application.routes.draw do
  resources :employees
  resources :salaries, only: [] do
    collection do
      get 'calculate'
    end
  end
  resources :salary_metrics, only: [] do
    collection do
      get 'country_metrics'
      get 'job_title_metrics'
    end
  end
end
