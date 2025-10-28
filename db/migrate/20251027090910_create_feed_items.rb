class CreateFeedItems < ActiveRecord::Migration[8.1]
  def change
    create_table :feed_items do |t|
      t.references :feed, null: false, foreign_key: true
      t.string :title
      t.string :url
      t.string :guid
      t.string :content
      t.string :published_at
      t.string :autor
      t.boolean :read

      t.timestamps
    end
  end
end
