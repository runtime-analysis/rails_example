FactoryBot.define do
  factory :student do
    sequence(:name) { |n| "Student #{n}" }
  end

  factory :author do
    sequence(:name) { |n| "Author #{n}" }
  end

  factory :curriculum do
    sequence(:name) { |n| "Curriculum #{n}" }

    transient do
      book_count { 0 }
    end

    after(:create) do |curriculum, evaluator|
      previous = nil
      evaluator.book_count.times do |i|
        previous = create(:book, curriculum: curriculum, position: i + 1, level: 1 + (i / Curriculum::BOOKS_PER_LEVEL),
                                 prerequisite: previous)
      end
      curriculum.books.reset
    end
  end

  factory :book do
    curriculum
    author
    sequence(:title) { |n| "Book #{n}" }
    sequence(:position) { |n| n }
    weeks { 4 }
    chapters { 8 }
    price_cents { 1200 }
    released { true }
    archived { false }

    trait :with_author do
      author
    end

    trait :with_curriculum do
      curriculum
    end

    trait :archived do
      archived { true }
    end
  end

  factory :enrollment do
    student
    curriculum
  end

  factory :account do
    student
    plan { "standard" }
    balance_cents { 100_000 }
    currency { "GBP" }
    region { "UK" }
  end

  factory :invoice do
    account
    sequence(:number) { |n| "INV-#{n}" }
    issued_on { Date.current }
    region { "UK" }
  end

  factory :order do
    student
    account { association(:account, student: student) }
    sequence(:number) { |n| "ORD-#{n}" }
    total_cents { 2_400 }
  end

  factory :subscription do
    student
    account { association(:account, student: student) }
  end
end
