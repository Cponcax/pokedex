users = [
  { username: 'admin', password: 'admin' },
  { username: 'pokemon_master', password: 'pikachu123' },
  { username: 'ash', password: 'gotta_catch_em_all' }
]

users.each do |user_data|
  User.find_or_create_by!(username: user_data[:username]) do |user|
    user.password = user_data[:password]
  end
end

puts "Created #{User.count} users"
