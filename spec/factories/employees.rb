FactoryBot.define do
    factory :employee do
        full_name { Faker::Name.name }
        job_title { Faker::Job.title }
        country { Faker::Address.country_code }
        salary { Faker::Number.between(from: 40000, to: 120000) }
    end
end
