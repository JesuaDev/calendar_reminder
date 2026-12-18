const TreeModel = require('../../../models/calendar/advent/decorations_tree.model');


exports.getDecoration = async (req, res) => {
    try {

        const itemsDecoration = await TreeModel.find().populate("Gift");


        return res.json({ message: "¡Cada item de la decoración se consulto correctamente!", data: itemsDecoration });

    } catch (err) {
        return res.status(500).json({ status: 500, message: `Hubo un error en el servidor ${err}. ` });
    }
}


exports.updateDecoration = async (req, res) => {
    try {
        const { gift, x, y, scale, rotate, isPlaced } = req.body;

        if (!gift) {
            return res.status(400).json({
                message: "El giftes obligatorio"
            });
        }

        const update = {};

        if (x !== undefined) update.x = x;
        if (y !== undefined) update.y = y;
        if (scale !== undefined) update.scale = scale;
        if (rotate !== undefined) update.rotate = rotate;
        update.isPlaced = isPlaced; 

        if (Object.keys(update).length === 0) {
            return res.status(400).json({
                message: "No hay propiedades para actualizar"
            });
        }

        const decoration = await TreeModel.findOneAndUpdate(
            { gift },
            { $set: update },
            {
                upsert: true,
                new: true,
                runValidators: true,
                setDefaultsOnInsert: true
            }
        );

        return res.status(200).json({
            message: "Decoración guardada correctamente",
            data: decoration
        });

    } catch (error) {
        return res.status(500).json({
            message: "Error al guardar la decoración"
        });
    }
};