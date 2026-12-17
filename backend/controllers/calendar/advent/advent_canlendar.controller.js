const AdventCalendar = require('../../../models/calendar/advent/advent_calendar.model');

exports.postItemCalendar = async (req, res) => {
    try {

        const { day, title, message, dateUnlock, isUnlock, isView, gift } = req.body;

        const newItemCalendar = await AdventCalendar.create({
            day: day,
            title: title,
            message: message,
            dateUnlock: dateUnlock,
            isUnlock: isUnlock,
            isView: isView,
            gift: gift
        });


        return res.status(201).json({ message: "¡Se ha creado un nuevo item!", data: newItemCalendar });


    } catch (err) {
        return res.status(500).json({ status: 500, message: `Hubo un error en el servidor ${err}. ` });
    }
}

exports.getUnlockItem = async (req, res) => {
    try {
        const itemsUnlock = await AdventCalendar.find({isUnlock: {$eq : true}}).populate('gift'); 

        if(itemsUnlock.length == 0) return res.status(404).json({status: 404, message: "No hay ningun item desbloqueado"}); 

        return res.status(200).json({status: 200, message:"Items consultados correctamente", data: itemsUnlock }); 

    } catch (err) {
        return res.status(500).json({ status: 500, message: `Hubo un error en el servidor ${err}. ` });
    }

}

