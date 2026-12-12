module Reporting
  class Report
    def initialize(curriculum)
      @curriculum = curriculum
    end

    def rows
      enrollments.map(&:report_row)
    end

    def progress_for(enrollment)
      enrollment.progress
    end

    def charges
      enrollments.map do |enrollment|
        invoice = enrollment.student.account&.invoices&.first
        next Money.zero unless invoice

        Billing::Proration.for(invoice).amount * (1 + Billing::TaxTable.rate(invoice.region))
      end
    end

    def enrollments
      @curriculum.enrollments.includes(:student)
    end
  end
end
