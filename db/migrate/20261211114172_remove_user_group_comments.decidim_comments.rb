# frozen_string_literal: true

# This migration comes from decidim_comments (originally 20260208201401)
# This file has been modified by `decidim upgrade:migrations` task on 2026-12-11 11:47:33 UTC
class RemoveUserGroupComments < ActiveRecord::Migration[7.0]
  def up
    remove_index :decidim_comments_comments, :decidim_user_group_id
    remove_column :decidim_comments_comments, :decidim_user_group_id
  end

  def down
    add_column :decidim_comments_comments, :decidim_user_group_id, :integer
    add_index :decidim_comments_comments, :decidim_user_group_id
  end
end
