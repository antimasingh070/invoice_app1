class Invoice < ApplicationRecord
  has_many :payments, dependent: :destroy

  before_create :translate_invoice_total_to_cents

  # Returns true if invoice fully paid
  def fully_paid?
    amount_owed.zero?
  end

  # Returns remaining amount owed (in dollars)
  def amount_owed
    (invoice_total - payments.sum(:amount)) / 100.0
  end

  # Record a payment
  def record_payment(amount_paid, payment_method)
    raise ArgumentError, "Invalid payment method" unless Payment::METHODS.key?(payment_method)

    payments.create!(
      amount: (amount_paid * 100).to_i,
      payment_method_id: Payment::METHODS[payment_method]
    )
  end

  private

  def translate_invoice_total_to_cents
    self.invoice_total = (invoice_total * 100).to_i
  end
end
