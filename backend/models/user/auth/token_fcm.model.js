
const mongoose = require('mongoose');

const deviceSchema = new mongoose.Schema({
  fcm: { type: String, required: true, unique: true },
  user: { type: mongoose.Schema.Types.ObjectId, ref: 'User', default: null, index: true },
}, { timestamps: true });

const Device = mongoose.model('Device', deviceSchema);

module.exports = Device; 

