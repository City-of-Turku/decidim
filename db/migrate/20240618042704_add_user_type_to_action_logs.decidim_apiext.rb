# frozen_string_literal: true

# This migration comes from decidim_apiext (originally 20250221085317)
# This file has been modified by `decidim upgrade:migrations` task on 2026-12-10 11:32:55 UTC
class AddUserTypeToActionLogs < ActiveRecord::Migration[7.0]
  def change
    add_column :decidim_action_logs, :user_type, :string, default: "Decidim::User", null: false

    rename_column :decidim_action_logs, :decidim_user_id, :user_id
    add_index :decidim_action_logs,
              [:user_id, :user_type],
              name: "index_decidim_action_log_on_users"
  end
end
