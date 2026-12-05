const tokenFcmModel = require("../../../../models/user/auth/token_fcm.model");


exports.syncOrAddTokenFCM = async (req, res) => {
    try {
        const { idUser, fcm } = req.body;

        console.log(fcm); 
        const tokensFCMUser = await tokenFcmModel.find({fcm}).select('-user');

        const update = { fcm };
        if (idUser) update.user = idUser;

        if (tokensFCMUser.fcm != fcm) {
           await tokenFcmModel.updateOne(
    { fcm },                  
    { $set: update },          
    { upsert: true }          
);

        } else {
            return res.status(200).json({ status: 200, message: "Todo esta sincronizado." })
        }

        return res.status(200).json({ status: 200, message: "Se sincronizo el token FCM." });

    } catch (err) {
        return res.status(500).json({ status: 500, message: "Hubo un error en el servidor." + err });
    }
}