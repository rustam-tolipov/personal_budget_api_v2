class Transaction < ApplicationRecord
  belongs_to :account
  belongs_to :budget, optional: true

  enum :transaction_type, { debit: 0, credit: 1 }

  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :transaction_type, presence: true

  validate :account_matches_budget_owner, if: -> { budget.present? }
  validate :account_member_of_budget_group, if: -> { budget&.family_group.present? }

  private

  def account_matches_budget_owner
    return unless budget.account_id.present? && budget.account_id != account_id

    errors.add(:account, 'does not own this budget')
  end

  def account_member_of_budget_group
    return if budget.family_group.accounts.include?(account)

    errors.add(:account, 'is not a member of this group')
  end
end
