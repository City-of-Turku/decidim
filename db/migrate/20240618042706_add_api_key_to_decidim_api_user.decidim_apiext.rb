# frozen_string_literal: true

# This migration comes from decidim_apiext (originally 20250221091348)
# This file has been modified by `decidim upgrade:migrations` task on 2026-12-10 11:32:55 UTC
class AddApiKeyToDecidimApiUser < ActiveRecord::Migration[7.0]
  def change
    add_column :decidim_users, :api_key, :string
  end
end
