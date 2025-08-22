// DATABASE AND COLLECTION SETUP
// UEB1100322 KINGSLEY DONKOR

// Use (or create) the database
use customer_db;

// Drop the collection if it exists
db.users.drop();

// 1. CREATE (INSERT OPERATIONS)

db.users.insertMany([
  { name: "Kingsley Donkor", email: "kingsley@example.com", age: 25, created_at: new Date() },
  { name: "Joseph Asare", email: "joseph@example.com", age: 30, created_at: new Date() },
  { name: "Florence Ofosu", email: "florence@example.com", age: 28, created_at: new Date() }
]);

// Check
db.users.find().pretty();


// 2. READ (SELECT OPERATIONS)

// Get all users
db.users.find().pretty();

// Get user by id (MongoDB uses _id not SERIAL)
// Replace <id_here> with the ObjectId from your insert
db.users.find({ _id: ObjectId("<id_here>") });

// Filter by age
db.users.find({ age: { $gt: 26 } }).pretty();

// Only specific columns
db.users.find({}, { name: 1, email: 1 }).pretty();


// 3. UPDATE (MODIFY OPERATIONS)

// Update Kingsley’s age
db.users.updateOne(
  { name: "Kingsley Donkor" },
  { $set: { age: 26 } }
);

// Update Joseph’s email
db.users.updateOne(
  { name: "Joseph Asare" },
  { $set: { email: "joseph.asare@example.com" } }
);

// Update Florence’s name
db.users.updateOne(
  { name: "Florence Ofosu" },
  { $set: { name: "Florence Ofosu Jr." } }
);

// Check after updates
db.users.find().pretty();


// 4. DELETE (REMOVE OPERATIONS)

// Add and delete a temporary user
db.users.insertOne(
  { name: "Temporary User", email: "temp@example.com", age: 40, created_at: new Date() }
);

db.users.deleteOne({ name: "Temporary User" });

// Check final state
db.users.find().pretty();


// Final check: the 3 names MUST exist
db.users.find().pretty();
