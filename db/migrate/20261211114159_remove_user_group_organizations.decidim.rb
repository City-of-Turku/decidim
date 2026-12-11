# frozen_string_literal: true

# This migration comes from decidim (originally 20260208201407)
# This file has been modified by `decidim upgrade:migrations` task on 2026-12-11 11:47:33 UTC
class RemoveUserGroupOrganizations < ActiveRecord::Migration[7.0]
  def up
    remove_column :decidim_organizations, :user_groups_enabled
  end

  def down
    add_column :decidim_organizations, :user_groups_enabled, :boolean, default: false, null: false
  end
end
