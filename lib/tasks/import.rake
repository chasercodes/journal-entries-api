require "csv"

namespace :import do
  desc "Import Orders and Payments from CSV"
  task orders_and_payments: :environment do
    csv_path = Rails.root.join("data", "orders.csv")
    CSV.foreach(csv_path, headers: true) do |row|
      Order.create!(
        order_id: row["order_id"],
        ordered_at: row["ordered_at"],
        price_per_item: row["price_per_item"],
        quantity: row["quantity"],
        shipping: row["shipping"],
        tax_rate: row["tax_rate"]
      )
    end
  end
end