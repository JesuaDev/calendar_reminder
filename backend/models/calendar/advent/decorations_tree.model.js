const mongoose = require('mongoose');

const christmasTreeDecoration = new mongoose.Schema({

    gift: {
        type: mongoose.Types.ObjectId,
        ref: "Gift",
        required: true

    },

    x: { type: Number, required: true },
    y: { type: Number, required: true },
    scale: { type: Number, required: true, default: 1 },
    rotate: { type: Number, required: true },
    isPlaced:{type:Boolean, default: false}

},{timestamps:true}

);


module.exports = mongoose.Model("TreeDecoration", christmasTreeDecoration)