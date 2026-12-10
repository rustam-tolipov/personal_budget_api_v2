class FamilyGroup < ApplicationRecord
  belongs_to :owner, class_name: 'Account', optional: true

  has_many :family_group_memberships, dependent: :destroy
  has_many :accounts, through: :family_group_memberships
  has_many :invitations, dependent: :destroy
  has_many :budgets, dependent: :destroy

  validates :name, presence: true, length: { minimum: 2, maximum: 50 }
end
