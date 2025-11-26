class AddOauthFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    # Add OAuth fields if they don't exist
    add_column :users, :provider, :string unless column_exists?(:users, :provider)
    add_column :users, :google_uid, :string unless column_exists?(:users, :google_uid)

    # Add index for OAuth lookups (will be ignored if already exists)
    add_index :users, [ :provider, :google_uid ], unique: true unless index_exists?(:users, [ :provider, :google_uid ])
  end
end
