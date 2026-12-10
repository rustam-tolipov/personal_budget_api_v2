class NullifyActiveFamilyGroupOnDelete < ActiveRecord::Migration[7.0]
  def change
    remove_foreign_key :accounts, :family_groups, column: :active_family_group_id if foreign_key_exists?(:accounts, :family_groups, column: :active_family_group_id)
    add_foreign_key :accounts, :family_groups, column: :active_family_group_id, on_delete: :nullify
  end
end
