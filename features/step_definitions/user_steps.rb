Given(/^I create a user with netid "([^"]+)" and email "([^"]+)"$/) do |netid, email|
  User.create!(
    netid: netid, 
    email: email, 
    first_name: netid.capitalize, 
    last_name: "User"
  )
end

Then(/^there should be (\d+) user with netid "([^"]+)"$/) do |count, netid|
  expect(User.where(netid: netid).count).to eq(count.to_i)
end
