const mongoose = require('mongoose'); 


const giftSchema = new mongoose.Schema(
    {
        title : {type: String, trim: true},
        message: {type: String, trim: true}, 
        imageGift : {type: String}, 
        multimedia : {type: String}, 
        typeGift: {
            type: String, 
            enum: ["regalo", "cupon", "video", "musica", "decorativo", "fotografia"], 
            default: "regalo"
        }
    }
); 



module.exports = mongoose.model("Gift", giftSchema); 