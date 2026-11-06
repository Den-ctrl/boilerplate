# Ransack requires an explicit allowlist; let attachments be searched by filename.
ActiveSupport.on_load(:active_storage_blob) do
  def self.ransackable_attributes(_auth_object = nil)
    %w[filename]
  end
end
