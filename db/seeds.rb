# Deterministic seed data for bin/traffic: three curricula of twenty books, thirty students with
# accounts, invoices and subscriptions. Re-running wipes and rebuilds it.
# no-unit-test: seed data, run by bin/record and held to the output the docs quote
seeded = [Unlock, Completion, Enrollment, Order, Subscription, InvoiceLine, Invoice, Finance::Entry, Account, Book,
          Author, Curriculum, Student]
seeded.each(&:delete_all)
# Request paths in the recording carry ids, so they start from 1 on every run, as on a fresh database.
ActiveRecord::Base.connection.execute(
  "DELETE FROM sqlite_sequence WHERE name IN (#{seeded.map { |model| "'#{model.table_name}'" }.join(', ')})"
)

authors = 6.times.map { |i| Author.create!(name: "Author #{i + 1}") }
subjects = %w[Maths Physics History]
curricula = subjects.map do |subject|
  Curriculum.create!(name: subject).tap do |curriculum|
    previous = nil
    20.times do |i|
      previous = Book.create!(
        curriculum: curriculum, author: authors[i % authors.size], prerequisite: previous,
        title: "#{subject} #{i + 1}", position: i + 1, level: 1 + (i / Curriculum::BOOKS_PER_LEVEL),
        weeks: 2 + (i % 5), chapters: 6 + (i % 4), price_cents: 900 + (i * 50),
        released: i != 7, archived: i == 19
      )
    end
  end
end

30.times do |i|
  student = Student.create!(name: "Student #{i + 1}")
  curriculum = curricula[i % curricula.size]
  enrollment = Enrollment.create!(student: student, curriculum: curriculum, current_book: curriculum.books.first)
  (i % 4).times { |n| enrollment.completions.create!(book: curriculum.books[n]) }
  enrollment.update!(current_book: curriculum.books[[i % 4, 0].max])
  account = Account.create!(student: student, plan: %w[standard premium trial][i % 3], balance_cents: 250_000,
                            region: %w[UK PT US][i % 3])
  3.times do |n|
    invoice = Invoice.create!(account: account, number: "INV-#{i + 1}-#{n + 1}", issued_on: Date.current - (n * 10),
                              region: account.region)
    invoice.add_line(item: LineItem.new(sku: %w[A1 B2 C3][n]), quantity: 1 + n)
    invoice.save!
  end
  Order.create!(student: student, account: account, number: "ORD-#{i + 1}", total_cents: 2_400 + (i * 100))
  Subscription.create!(student: student, account: account, last_invoice: account.invoices.first)
end

# One enrollment parked on the last book, so Scheduler#advance hits next_after's nil.
last_student = Student.create!(name: "Student 31")
maths = curricula.first
Enrollment.create!(student: last_student, curriculum: maths, current_book: maths.books.last)
Account.create!(student: last_student, plan: "trial", balance_cents: 100)
