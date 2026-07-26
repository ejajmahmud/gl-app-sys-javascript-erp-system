// MongoDB Schemas — ERP system
// Using Mongoose-style schema definitions

// User schema
{
  collection: "users",
  fields: {
    _id:          ObjectId,
    email:        String (unique, required),
    password:     String (hashed, required),
    name:         String,
    role:         String (enum: ["user","admin"], default: "user"),
    refreshToken: String,
    createdAt:    Date,
    updatedAt:    Date
  },
  indexes: [{ email: 1 }, { createdAt: -1 }]
}

// ERP system main entity schema
{
  collection: "erp-systems",
  fields: {
    _id:       ObjectId,
    userId:    ObjectId (ref: "users", required),
    title:     String (required),
    data:      Mixed,
    status:    String (enum: ["active","inactive"], default: "active"),
    createdAt: Date,
    updatedAt: Date
  },
  indexes: [{ userId: 1 }, { status: 1 }, { createdAt: -1 }]
}
