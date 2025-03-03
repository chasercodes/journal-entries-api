class JournalEntryService
  def self.generate(month)
    start_date = DateTime.parse(month + "-01").beginning_of_month
    end_date = start_date.end_of_month

    orders = Order.where(ordered_at: start_date..end_date)
    payments = Payment.where(paid_at: start_date..end_date)

    sales = orders.sum("price_per_item * quantity").to_f
    shipping = orders.sum(:shipping).to_f
    taxes = sales * orders.average(:tax_rate).to_f
    payments_total = payments.sum(:payment_amount).to_f

    {
      month: month,
      entries: [
        { account: "Accounts Receivable", debit: sales + shipping + taxes, credit: 0 },
        { account: "Revenue", debit: 0, credit: sales },
        { account: "Shipping Revenue", debit: 0, credit: shipping },
        { account: "Sales Tax Payable", debit: 0, credit: taxes },
        { account: "Cash", debit: payments_total, credit: 0 },
        { account: "Accounts Receivable", debit: 0, credit: payments_total }
      ],
      totals: {
        total_debit: sales + shipping + taxes + payments_total,
        total_credit: sales + shipping + taxes + payments_total
      }
    }
  end
end