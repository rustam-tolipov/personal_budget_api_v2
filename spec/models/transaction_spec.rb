require 'rails_helper'

RSpec.describe Transaction, type: :model do
  let(:account) { Account.create!(username: 'Tester', email: 'tester@email.com', password: 'bin!bang!') }
  let(:another_account) do
    Account.create!(username: 'AnotherTester', email: 'another_tester@email.com', password: 'bin!bang!')
  end

  it 'rejects a transaction on a budget owned by another account' do
    budget = Budget.create!(name: 'Utils', budget_type: 0, limit: 50, account: account)
    transaction = described_class.new(name: 'Electracity', amount: 20, transaction_type: 0, account: another_account,
                                      budget: budget)

    transaction.valid?
    expect(transaction.errors[:account]).to include('does not own this budget')
  end

  it "accepts a transaction on the account's own budget" do
    budget = Budget.create!(name: 'Utils', budget_type: 0, limit: 50, account: account)
    transaction = described_class.new(name: 'Electracity', amount: 20, transaction_type: 0, account: account,
                                      budget: budget)

    expect(transaction).to be_valid
  end

  it 'rejects a transaction on a family budget when the account is not a member' do
    budget = Budget.create!(name: 'Utils', budget_type: 0, limit: 50, family_group: FamilyGroup.create!(name: 'Own'))
    transaction = described_class.new(name: 'Electracity', amount: 20, transaction_type: 0, account: another_account,
                                      budget: budget)

    transaction.valid?
    expect(transaction.errors[:account]).to include('is not a member of this group')
  end

  it 'accepts a transaction without a budget' do
    transaction = described_class.new(name: 'Electracity', amount: 20, transaction_type: 0, account: account)

    expect(transaction).to be_valid
  end

  it 'accepts a transaction on a family budget when the account is a member' do
    family_group = FamilyGroup.create!(name: 'Own', accounts: [account])
    budget = Budget.create!(name: 'Utils', budget_type: 0, limit: 50, family_group: family_group)
    transaction = described_class.new(name: 'Electracity', amount: 20, transaction_type: 0, account: account,
                                      budget: budget)

    expect(transaction).to be_valid
  end
end
