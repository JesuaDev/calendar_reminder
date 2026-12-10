
const cron = require('node-cron');
const messaging = require('../config/service/firebase_admin.config');
const Device = require('../models/user/auth/token_fcm.model');
const AdventItem = require('../models/calendar/advent/advent_calendar.model');

const TIMEZONE = 'America/Tegucigalpa';
const LAST_DAY = 24;
 
const unlockTodayItem = (day) =>
    AdventItem.findOneAndUpdate(
        { day, isUnlock: false },
        { $set: { isUnlock: true } }
    );
 
const notifyAll = async (item, day) => {
    const tokens = (await Device.find().select('fcm')).map(d => d.fcm);
    if (!tokens.length) return;

    await messaging.sendEachForMulticast({
        tokens,
        notification: {
            title: '🎄Je t aime.!💙',
            body: "¡Un nouveau jour, une nouvelle petite surprise."?? `Mi amor ya esta disponible el dia ${day}`,
        },
        data: { type: 'advent', day: String(day) },
    });
};

const runAdvent = async () => {
    const now = new Date();
    const month = now.getMonth() + 1;
    const day = now.getDate();

    if (month !== 12 || day > LAST_DAY) return;

    const item = await unlockTodayItem(day);
    if (!item) return;  

    await notifyAll(item, day);
};

exports.cronAdvent = () => {
 
 
 
    cron.schedule('20 0 * * *', async () => {
 
        try {
            await runAdvent();
            console.log("Todo bien")
        } catch (e) {
            console.log('Error en el cron de adviento', e);
        }
    }, { timezone: TIMEZONE });
};
