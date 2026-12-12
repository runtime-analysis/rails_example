class Unlock < ApplicationRecord
  belongs_to :enrollment
  belongs_to :book
end
