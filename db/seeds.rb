Category.destroy_all

%w[General Sports Music Tech Jobs Study].each do |name|
  Category.create!(name: name)
end

