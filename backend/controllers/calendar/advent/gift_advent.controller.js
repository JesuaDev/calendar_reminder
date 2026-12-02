const GiftAdvent = require('../../../models/calendar/advent/gift_advent_calendar.model');

exports.postGiftAdvent = async (req, res) => {

    try {

        const { title, message, imageGift , typeGift } = req.body;

        const newGift = await GiftAdvent.create({
            title: title,
            message: message,
            imageGift: imageGift, 
            typeGift: typeGift
        });


        return res.json({ message: "¡El regalo se ha creado correctamente!", data: newGift });


    } catch (err) {
        return res.status(500).json({ status: 500, message: `Hubo un error en el servidor ${err}. ` });
    }

}