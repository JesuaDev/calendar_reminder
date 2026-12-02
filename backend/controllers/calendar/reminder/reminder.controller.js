
const Reminder = require('../../../models/calendar/reminder/reminder.model.js');

exports.postNewReminder = async (req, res) => {
    try {
        const { user, reminder, description, dateHourInit, dateHourEnd, isNotified, dialy,  tags } = req.body;

        const newReminder = await Reminder.create({
            user: user,
            reminder: reminder,
            description: description,
            dateHourInit: dateHourInit,
            dateHourEnd: dateHourEnd,
            isNotified: isNotified, 
            dialy: dialy, 
            tags: tags
        });


        return res.status(201).json({ status: 201, message: "El recordatorio se creó correctamente.", data: newReminder });

    } catch (error) {

        return res.status(500).json({ status: 500, message:  `Hubo un error en el servidor ${error}. `});
    }
}



exports.getRemindersToday = async (req, res) => {
    try {


        let hourInit = new Date();
        hourInit.setUTCHours(0, 0, 0, 0);

        let hourEnd = new Date();
        hourEnd.setUTCHours(12, 0, 0, 0);

        const todayReminders = await Reminder.find({
            $and: [
                {
                    dateHourInit: { $gte: hourInit },
                },
                { dateHourInit: { $lte: hourEnd } }
            ]

        });

        return res.status(200).json({ status: 200, message: "Recordatorios de hoy", data: todayReminders });

    } catch (error) {
        return res.status(500).json({ status: 500, message: "Hubo un error en el servidor." });
    }
}

