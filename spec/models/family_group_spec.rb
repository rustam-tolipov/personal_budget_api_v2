require 'rails_helper'

RSpec.describe FamilyGroup, type: :model do
  let(:account) { Account.create!(username: 'Tester', email: 'tester@email.com', password: 'bin!bang!') }

  it "clears users' active group when the group row is deleted" do
    g = described_class.create!(name: 'Test', owner: account)
    account.update!(active_family_group_id: g.id)
    g.delete
    account.reload

    expect(account.active_family_group_id).to be_nil
  end
end
