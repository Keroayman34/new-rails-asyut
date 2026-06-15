PostEditor.destroy_all
Post.destroy_all
Editor.destroy_all
User.destroy_all

user1 = User.create!(
  name: "Ahmed",
  email: "ahmed@example.com"
)

user2 = User.create!(
  name: "Mohamed",
  email: "mohamed@example.com"
)

editor1 = Editor.create!(
  name: "Ali",
  email: "ali@example.com"
)

editor2 = Editor.create!(
  name: "Omar",
  email: "omar@example.com"
)

post1 = Post.create!(
  title: "Rails Basics",
  body: "Introduction to Ruby on Rails",
  user: user1,
  creator: user1
)

post2 = Post.create!(
  title: "Active Record",
  body: "Working with associations",
  user: user2,
  creator: user2
)

PostEditor.create!(
  post: post1,
  editor: editor1
)

PostEditor.create!(
  post: post1,
  editor: editor2
)

PostEditor.create!(
  post: post2,
  editor: editor1
)

puts "Seed data created successfully!"