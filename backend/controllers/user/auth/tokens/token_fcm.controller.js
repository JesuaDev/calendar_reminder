const tokenFcmModel = require("../../../../models/user/auth/token_fcm.model");


exports.syncOrAddTokenFCM = async (req, res) => {
    try {
        const { idUser, fcm } = req.body;
        const tokensFCMUser = await tokenFcmModel.findById(tokenFCM).select('-user');

        const update = { fcm };
        if (idUser) update.user = idUser;

        if (!tokensFCMUser.fcm) {
            await tokenFcmModel.updateOne(
                {
                    fcm,
                    $push: update
                });
        } else if (tokensFCMUser.fcm != tokenFCM) {
            await tokenFcmModel.updateOne({
                fcm,
                $set: fcm
            });

        } else {
            return res.status(200).json({ status: 200, message: "Todo esta sincronizado." })
        }

        return res.status(200).json({ status: 200, message: "Se sincronizo el token FCM." });

    } catch (err) {
        return res.status(500).json({ status: 500, message: "Hubo un error en el servidor." + err });
    }
}