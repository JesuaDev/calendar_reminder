const mongoose  = require("mongoose"); 

const adventCalendarSchema = new mongoose.Schema(
    {
        day: {type: Number, required: true}, 
        title: {type: String}, 
        message: {type: String, required: true}, 
        dateUnlock: {type: Date}, 
        isUnlock: {type: Boolean, default: false}, 
        isView: {type: Boolean, default: false}, 
        isNotified: {type: Boolean, default: false}, 
        gift: {type: mongoose.Types.ObjectId, ref: "Gift"}
    }
);

userSchema.virtual("gift", {
    ref: "Gift",
    localField: "_id",
    foreignField: "advent",
    justOne: true
});


userSchema.set("toJSON", { virtuals: true });
userSchema.set("toObject", { virtuals: true });

module.exports = mongoose.model("Advent",adventCalendarSchema);