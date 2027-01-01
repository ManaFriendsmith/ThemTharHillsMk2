local rm = require("__pf-functions__/recipe-manipulation")
local tm = require("__pf-functions__/technology-manipulation")
local misc = require("__pf-functions__/misc")

local function localised_technology_name(tech)
    local proto = data.raw.technology[tech]
    if proto.localised_name then
        return proto.localised_name
    end
    return { "?", {"technology-name." .. tech}, {"", {"technology-name." .. string.sub(tech, 1, #tech - 2)}, " ", string.sub(tech, -1)} }
end

data.raw["mod-data"]["adequate-alternatives-techs"].data["fine-cable"] = {name="fine-cable", weight=10, vulcanus=5, fulgora=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["nitroglycerin"] = {name="nitroglycerin", weight=5, gleba=5, combat=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["depleted-battery"] = {name="depleted-battery", weight=10, fulgora=5, gleba=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["nested-circuit"] = {name="nested-circuit", weight=10, fulgora=10}
data.raw["mod-data"]["adequate-alternatives-techs"].data["gilded-wire"] = {name="gilded-wire", weight=5, fulgora=10}
data.raw["mod-data"]["adequate-alternatives-techs"].data["control-bus"] = {name="control-bus", weight=5, fulgora=10}

data:extend({
    {
        type = "recipe",
        name = "fine-cable",
        icons = {
            {
                icon = "__base__/graphics/icons/copper-cable.png",
                icon_size = 64
            },
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/gold-plate.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 0.5,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "gold-plate", amount = 1 }
        },
        results = {
            {type="item", name="copper-cable", amount=3}
        },
        allow_productivity = true,
        lasermill_vanilla = { helium = -1, unlock = "fine-cable" },
        lasermill_dlc = { helium = -1, unlock = "fine-cable" },
    },
    {
        type = "technology",
        name = "fine-cable",
        icon = "__base__/graphics/technology/electronics.png",
        icon_size = 256,
        prerequisites = {"gold-processing"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="fine-cable"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "direct-gold",
        icons = {
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/gold-plate.png",
                icon_size = 64
            },
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/gold-ore.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "smelting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 6.4,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "gold-ore", amount = 2 }
        },
        results = {
            {type="item", name="gold-plate", amount=1}
        },
        allow_productivity = true
    },
    {
        type = "technology",
        name = "direct-gold",
        icon = "__ThemTharHillsMk2__/graphics/technology/gold-processing.png",
        icon_size = 256,
        prerequisites = {"gold-processing"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="direct-gold"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "led-lamp",
        icons = {
            {
                icon = "__base__/graphics/icons/small-lamp.png",
                icon_size = 64
            },
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/integrated-circuit.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 1,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "integrated-circuit", amount = 1 },
            { type = "item", name = "gold-wire", amount = 2 },
            { type = "item", name = "plastic-bar", amount = 1 }
        },
        results = {
            {type="item", name="small-lamp", amount=2}
        }
    },
    {
        type = "technology",
        name = "led-lamp",
        icon = "__base__/graphics/technology/lamp.png",
        icon_size = 256,
        prerequisites = {"processing-unit"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="led-lamp"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "nitroglycerin",
        icons = {
            {
                icon = "__base__/graphics/icons/explosives.png",
                icon_size = 64
            },
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/nitric-acid.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "chemistry" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 4,
        auto_recycle=false,
        ingredients = {
            { type = "fluid", name = "light-oil", amount = 10 },
            { type = "fluid", name = "nitric-acid", amount = 25 }
        },
        results = {
            {type="item", name="explosives", amount=2}
        },
        allow_productivity = true,
        crafting_machine_tint = data.raw.recipe["explosives"].crafting_machine_tint
    },
    {
        type = "technology",
        name = "nitroglycerin",
        icon = "__base__/graphics/technology/explosives.png",
        icon_size = 256,
        prerequisites = {"explosives"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="nitroglycerin"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "depleted-battery",
        icons = {
            {
                icon = "__base__/graphics/icons/battery.png",
                icon_size = 64
            },
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/depleted-acid.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "chemistry" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 4,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "copper-plate", amount = 2 },
            { type = "fluid", name = "depleted-acid", amount = 50 }
        },
        results = {
            {type="item", name="battery", amount=1}
        },
        allow_productivity = true,
        lasermill_dlc = { helium = -1, unlock = "depleted-battery" },
    },
    {
        type = "technology",
        name = "depleted-battery",
        icon = "__base__/graphics/technology/battery.png",
        icon_size = 256,
        prerequisites = {"explosives"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="depleted-battery"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "nested-circuit",
        icons = {
            {
                icon = "__base__/graphics/icons/advanced-circuit.png",
                icon_size = 64
            },
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/integrated-circuit.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 8,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "integrated-circuit", amount = 2 },
            { type = "item", name = "electronic-circuit", amount = 1 }
        },
        results = {
            {type="item", name="advanced-circuit", amount=1}
        },
        lasermill_vanilla = { helium = -1, unlock = "nested-circuit" },
        lasermill_dlc = { helium = -1, unlock = "nested-circuit" },
        allow_productivity=true
    },
    {
        type = "technology",
        name = "nested-circuit",
        icon = "__base__/graphics/technology/advanced-circuit.png",
        icon_size = 256,
        prerequisites = {"advanced-circuit"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="nested-circuit"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "gilded-wire",
        icons = {
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/gold-wire.png",
                icon_size = 64
            },
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/depleted-acid.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { (mods["BrassTacksMk2"] and misc.difficulty == 3) and "electroplating" or "crafting-with-fluid" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 0.5,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "copper-cable", amount = 1 },
            { type = "fluid", name = "depleted-acid", amount = 50 }
        },
        results = {
            {type="item", name="gold-wire", amount=1},
            {type="fluid", name="water", amount=20, ignored_by_productivity=20}
        },
        main_product = "gold-wire",
        lasermill_vanilla = (not (mods["BrassTacksMk2"] and misc.difficulty == 3)) and { helium = -1, unlock = "gilded-wire" } or false,
        lasermill_dlc = (not (mods["BrassTacksMk2"] and misc.difficulty == 3)) and { helium = -1, unlock = "gilded-wire" } or false,
        allow_productivity=true
    },
    {
        type = "technology",
        name = "gilded-wire",
        icon = "__ThemTharHillsMk2__/graphics/technology/gold-processing.png",
        icon_size = 256,
        prerequisites = {"gold-electronics"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="gilded-wire"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "control-bus",
        icons = {
            {
                icon = "__ThemTharHillsMk2__/graphics/icons/gold-wire.png",
                icon_size = 64
            },
            {
                icon = "__base__/graphics/icons/decider-combinator.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 5,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "automation-science-pack", amount = 1 },
            { type = "item", name = "decider-combinator", amount = 1 },
        },
        results = {
            {type="item", name="gold-wire", amount=data.raw.item["tinned-cable"] and 10 or 15}
        },
        lasermill_vanilla = { helium = -1, unlock = "control-bus" },
        lasermill_dlc = { helium = -1, unlock = "control-bus" },
        allow_productivity=true
    },
    {
        type = "technology",
        name = "control-bus",
        icon = "__ThemTharHillsMk2__/graphics/technology/gold-processing.png",
        icon_size = 256,
        prerequisites = {"gold-electronics"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="control-bus"}
        },
        enabled = false
    }
})

if misc.difficulty > 1 then
    data.raw["mod-data"]["adequate-alternatives-techs"].data["turntable-splitter"] = {name="turntable-splitter", weight=5, vulcanus=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["radiocomputer"] = {name="radiocomputer", weight=5, fulgora=10}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["landline-transceiver"] = {name="landline-transceiver", weight=5, fulgora=10}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["encased-cable"] = {name="encased-cable", weight=5, fulgora=10, vulcanus=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["precision-inserter"] = {name="precision-inserter", weight=3, fulgora=5, gleba=5}

    if misc.difficulty == 3 or mods["IfNickelMk2"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["automated-motor-pack"] = { name = "automated-motor-pack", weight = 3, fulgora = 5, vulcanus = 5 }

        data:extend({
            {
                type = "recipe",
                name = "automated-motor-pack",
                icons = {
                    {
                        icon = "__base__/graphics/icons/automation-science-pack.png",
                        icon_size = 64
                    },
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/stepper-motor.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 20,
                auto_recycle=false,
                ingredients = {
                    { type = "item", name = "stepper-motor", amount = 1 },
                    { type = "item", name = "semiboloid-stator", amount = 1 }
                },
                results = {
                    {type="item", name="automation-science-pack", amount=5}
                }
            },
            {
                type = "technology",
                name = "automated-motor-pack",
                icon = "__base__/graphics/technology/automation-science-pack.png",
                icon_size = 256,
                prerequisites = {"gold-electronics"},
                unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
                effects = {
                    {type = "unlock-recipe", recipe="automated-motor-pack"}
                },
                enabled = false
            }
        })
    end

    data:extend({
        {
            type = "recipe",
            name = "turntable-splitter",
            icons = {
                {
                    icon = "__base__/graphics/icons/splitter.png",
                    icon_size = 64
                },
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/stepper-motor.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 1,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "transport-belt", amount = 2 },
                { type = "item", name = "stepper-motor", amount = 2 }
            },
            results = {
                {type="item", name="splitter", amount=1}
            }
        },
        {
            type = "technology",
            name = "turntable-splitter",
            icon = "__base__/graphics/technology/logistics-1.png",
            icon_size = 256,
            prerequisites = {"gold-electronics"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="turntable-splitter"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "radiocomputer",
            icons = {
                {
                    icon = "__base__/graphics/icons/processing-unit.png",
                    icon_size = 64
                },
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/transceiver.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting-with-fluid" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 10,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "integrated-circuit", amount = 5 },
                { type = "item", name = "transceiver", amount = mods["space-age"] and 10 or 5 },
                { type = "item", name = "heavy-cable", amount = 2 },
                { type = "fluid", name = "nitric-acid", amount = 10 }
            },
            results = {
                {type="item", name="processing-unit", amount=1},
                {type="fluid", name="depleted-acid", amount=10}
            },
            main_product = "processing-unit",
            lasermill_dlc = { helium = -1, unlock = "radiocomputer" },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "radiocomputer",
            icon = "__base__/graphics/technology/processing-unit.png",
            icon_size = 256,
            prerequisites = {"processing-unit"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="radiocomputer"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "landline-transceiver",
            icons = {
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/transceiver.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/medium-electric-pole.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 8,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "integrated-circuit", amount = 4 },
                { type = "item", name = "medium-electric-pole", amount = 1 }
            },
            results = {
                {type="item", name="transceiver", amount=2}
            },
            lasermill_dlc = { helium = -1, unlock = "landline-transceiver" }
        },
        {
            type = "technology",
            name = "landline-transceiver",
            icon = "__ThemTharHillsMk2__/graphics/technology/gold-electronics.png",
            icon_size = 256,
            prerequisites = {"processing-unit"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="landline-transceiver"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "encased-cable",
            icons = {
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/heavy-cable.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/concrete.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "gold-wire", amount = 6 },
                { type = "item", name = "copper-cable", amount = 1 },
                { type = "item", name = "concrete", amount = 6 }
            },
            results = {
                {type="item", name="heavy-cable", amount=1}
            },
            lasermill_dlc = { helium = -1, unlock = "encased-cable" },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "encased-cable",
            icon = "__base__/graphics/technology/concrete.png",
            icon_size = 256,
            prerequisites = {"gold-electronics"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="encased-cable"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "precision-inserter",
            icons = {
                {
                    icon = "__base__/graphics/icons/fast-inserter.png",
                    icon_size = 64
                },
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/stepper-motor.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 1,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "stepper-motor", amount = 1 },
                { type = "item", name = "iron-gear-wheel", amount = 1 },
                { type = "item", name = "iron-stick", amount = 2 }
            },
            results = {
                {type="item", name="fast-inserter", amount=1}
            },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "precision-inserter",
            icon = "__base__/graphics/technology/fast-inserter.png",
            icon_size = 256,
            prerequisites = {"gold-electronics"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="precision-inserter"}
            },
            enabled = false
        }
    })

    if mods["LasingAroundMk2"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["calibrated-motor"] = {name="calibrated-motor", weight=5, fulgora=10}

        data:extend({
            {
                type = "recipe",
                name = "calibrated-motor",
                icons = {
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/stepper-motor.png",
                        icon_size = 64
                    },
                    {
                        icon = "__LasingAroundMk2__/graphics/icons/laser.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 5,
                auto_recycle=false,
                ingredients = {
                    { type = "item", name = "electronic-circuit", amount = 5 },
                    { type = "item", name = "iron-gear-wheel", amount = 3 },
                    { type = "item", name = "laser", amount = 1 }
                },
                results = {
                    {type="item", name="stepper-motor", amount=3}
                },
                lasermill_dlc = { helium = -1, unlock = "calibrated-motor" },
                allow_productivity=true
            },
            {
                type = "technology",
                name = "calibrated-motor",
                icon = "__base__/graphics/technology/electric-engine.png",
                icon_size = 256,
                prerequisites = {"laser"},
                unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
                effects = {
                    {type = "unlock-recipe", recipe="calibrated-motor"}
                },
                enabled = false
            }
        })
    end
end

if misc.difficulty == 3 then
    data.raw["mod-data"]["adequate-alternatives-techs"].data["ion-thruster-coil"] = {name="ion-thruster-coil", weight=5, fulgora=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["resonance-transceiver"] = {name="resonance-transceiver", weight=10, fulgora=5}

    data:extend({
        {
            type = "recipe",
            name = "ion-thruster-coil",
            icons = {
                {
                    icon = "__base__/graphics/icons/rocket-fuel.png",
                    icon_size = 64
                },
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/semiboloid-stator.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 1,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "semiboloid-stator", amount = 1 },
                { type = "item", name = "battery",           amount = 1 }
            },
            results = {
                { type = "item", name = "rocket-fuel", amount = 1 }
            },
            lasermill_dlc = { helium = -1, unlock = "ion-thruster-coil" },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "ion-thruster-coil",
            icon = "__base__/graphics/technology/rocket-fuel.png",
            icon_size = 256,
            prerequisites = { "battery", "gold-electronics" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "ion-thruster-coil" }
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "resonance-transceiver",
            icons = {
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/transceiver.png",
                    icon_size = 64
                },
                {
                    icon = "__ThemTharHillsMk2__/graphics/icons/semiboloid-stator.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "semiboloid-stator", amount = 2 },
                { type = "item", name = "advanced-circuit",  amount = 1 }
            },
            results = {
                { type = "item", name = "transceiver", amount = 1 }
            },
            lasermill_dlc = { helium = -1, unlock = "resonance-transceiver" },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "resonance-transceiver",
            icon = "__ThemTharHillsMk2__/graphics/technology/gold-electronics.png",
            icon_size = 256,
            prerequisites = { "battery", "gold-electronics" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "resonance-transceiver" }
            },
            enabled = false
        }
    })

    if mods["BrassTacksMk2"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["segregated-circuit"] = { name = "segregated-circuit", weight = 5, fulgora = 6, vulcanus = 2 }
        data.raw["mod-data"]["adequate-alternatives-techs"].data["semiboloid-rotor"] = { name = "semiboloid-rotor", weight = 5, fulgora = 10 }

        data:extend({
            {
                type = "recipe",
                name = "segregated-circuit",
                icons = {
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/integrated-circuit.png",
                        icon_size = 64
                    },
                    {
                        icon = "__BrassTacksMk2__/graphics/vector/icons/malleable-logarithmic-casing.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 1,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "malleable-logarithmic-casing", amount = 1 },
                    { type = "item", name = "electronic-circuit",           amount = 3 },
                    { type = "item", name = "gold-wire",                    amount = 3 }
                },
                results = {
                    { type = "item", name = "integrated-circuit", amount = 2 }
                },
                lasermill_dlc = { helium = -1, unlock = "segregated-circuit" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "segregated-circuit",
                icon = "__base__/graphics/technology/electronics.png",
                icon_size = 256,
                prerequisites = { "processing-unit" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "segregated-circuit" }
                },
                enabled = false
            },

            {
                type = "recipe",
                name = "semiboloid-rotor",
                icons = {
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/semiboloid-stator.png",
                        icon_size = 64
                    },
                    {
                        icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/bearing.png"),
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 1,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "bearing",      amount = 1 },
                    { type = "item", name = "copper-cable", amount = 4 }
                },
                results = {
                    { type = "item", name = "semiboloid-stator", amount = 1 }
                },
                lasermill_dlc = { helium = -1, unlock = "semiboloid-rotor" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "semiboloid-rotor",
                icon = "__base__/graphics/technology/electric-engine.png",
                icon_size = 256,
                prerequisites = { "lubricant" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "semiboloid-rotor" }
                },
                enabled = false
            }
        })
    end

    if mods["BrimStuffMk2"] and mods["LasingAroundMk2"] and mods["space-age"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["differentiated-circuit"] = {name="differentiated-circuit", weight=5, fulgora=10}

        data:extend({
            {
                type = "recipe",
                name = "differentiated-circuit",
                icons = {
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/integrated-circuit.png",
                        icon_size = 64
                    },
                    {
                        icon = "__BrimStuffMk2__/graphics/icons/differential-girdlespring.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "conceptual-inversion" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                allow_quality = false,
                energy_required = 1,
                auto_recycle=false,
                ingredients = {
                    { type = "item", name = "differential-girdlespring", amount = 1 }
                },
                results = {
                    { type = "item", name = "integrated-circuit", amount = 5 },
                    { type = "item", name = "water-barrel", amount = 1 }
                },
                main_product="integrated-circuit"
            },
            {
                type = "technology",
                name = "differentiated-circuit",
                icon = "__base__/graphics/technology/processing-unit.png",
                icon_size = 256,
                prerequisites = {"laser"},
                unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
                effects = {
                    {type = "unlock-recipe", recipe="differentiated-circuit"}
                },
                enabled = false
            }
        })
    end
end

if mods["space-age"] then
    tm.AddUnlock("processing-unit-productivity", {type="change-recipe-productivity", recipe="radiocomputer", change=0.1, hidden=true})
    tm.AddUnlock("radiocomputer",
        { type = "nothing", icon = "__AdequateAlternatives__/graphics/icons/productivity-up.png", icon_size = 64, effect_description = { "adequate-alternatives-still-gets-productivity", { "recipe-name.radiocomputer" }, localised_technology_name("processing-unit-productivity") } })

    rm.AddRecipeCategory("radiocomputer", "electromagnetics")
    rm.AddRecipeCategory("turntable-splitter", "metallurgy")
    rm.AddRecipeCategory("nitroglycerin", "organic")
    rm.AddRecipeCategory("nested-circuit", "electromagnetics")
    rm.AddRecipeCategory("depleted-battery", "cryogenics")

    if not (mods["BrassTacksMk2"] and misc.difficulty == 3) then
        rm.AddRecipeCategory("gilded-wire", "electromagnetics")
    end

    rm.AddRecipeCategory("ion-thruster-coil", "electromagnetics")
    rm.AddRecipeCategory("resonance-transceiver", "electromagnetics")

    if misc.difficulty == 3 then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["stable-inserter"] = {name="stable-inserter", weight=5, gleba=5, late=5}
        data.raw["mod-data"]["adequate-alternatives-techs"].data["induction-capacitor"] = {name="induction-capacitor", weight=5, fulgora=10}

        tm.AddUnlock("rocket-fuel-productivity", {type="change-recipe-productivity", recipe="ion-thruster-coil", change=0.1, hidden=true})
        tm.AddUnlock("ion-thruster-coil",
            { type = "nothing", icon = "__AdequateAlternatives__/graphics/icons/productivity-up.png", icon_size = 64, effect_description = { "adequate-alternatives-still-gets-productivity", { "recipe-name.ion-thruster-coil" }, localised_technology_name("rocket-fuel-productivity") } })

        data:extend({
            {
                type = "recipe",
                name = "stable-inserter",
                icons = {
                    {
                        icon = "__space-age__/graphics/icons/stack-inserter.png",
                        icon_size = 64
                    },
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/hydrocoptic-marzelvane.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 1,
                auto_recycle=false,
                ingredients = {
                    { type = "item", name = "bulk-inserter", amount = 1 },
                    { type = "item", name = "hydrocoptic-marzelvane", amount = 1 },
                    { type = "item", name = "carbon-fiber", amount = 2 }
                },
                results = {
                    {type="item", name="stack-inserter", amount=1}
                }
            },
            {
                type = "technology",
                name = "stable-inserter",
                icon = "__base__/graphics/technology/lubricant.png",
                icon_size = 256,
                prerequisites = {"carbon-fiber", "cryogenic-plant"},
                unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
                effects = {
                    {type = "unlock-recipe", recipe="stable-inserter"}
                },
                enabled = false
            },

            {
                type = "recipe",
                name = "induction-capacitor",
                icons = {
                    {
                        icon = "__space-age__/graphics/icons/supercapacitor.png",
                        icon_size = 64
                    },
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/semiboloid-stator.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = {8, -8}
                    }
                },
                categories = { "electromagnetics" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 10,
                auto_recycle=false,
                ingredients = {
                    { type = "item", name = "semiboloid-stator", amount = 4 },
                    { type = "item", name = "superconductor", amount = 4 },
                    { type = "fluid", name = "electrolyte", amount = 10 }
                },
                results = {
                    {type="item", name="supercapacitor", amount=1}
                }
            },
            {
                type = "technology",
                name = "induction-capacitor",
                icon = "__base__/graphics/technology/battery.png",
                icon_size = 256,
                prerequisites = {"carbon-fiber", "cryogenic-plant"},
                unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
                effects = {
                    {type = "unlock-recipe", recipe="induction-capacitor"}
                },
                enabled = false
            }
        })

        if mods["IfNickelMk2"] then
            data.raw["mod-data"]["adequate-alternatives-techs"].data["hydrocoptic-tremivane"] = {name="hydrocoptic-tremivane", weight=5, late=5}

            data:extend({
                {
                    type = "recipe",
                    name = "hydrocoptic-tremivane",
                    icons = {
                        {
                            icon = "__ThemTharHillsMk2__/graphics/icons/stepper-motor.png",
                            icon_size = 64
                        },
                        {
                            icon = "__LasingAroundMk2__/graphics/icons/laser.png",
                            icon_size = 64,
                            scale = 0.25,
                            shift = {8, -8}
                        }
                    },
                    categories = mods["maraxsis"] and { "maraxsis-hydro-plant", "crafting-with-fluid" } or { "cryogenics", "crafting-with-fluid" },
                    enabled = false,
                    allow_as_intermediate = false,
                    allow_decomposition = false,
                    energy_required = 10,
                    auto_recycle=false,
                    ingredients = {
                        { type = "item", name = "non-reversible-tremie-pipe", amount = 1 },
                        { type = "item", name = mods["maraxsis"] and "maraxsis-glass-panes" or "lithium-plate", amount = 2 },
                        { type = "item", name = "supercapacitor",                                               amount = 1 },
                        { type = "item", name = mods["BrimStuffMk2"] and "differential-girdlespring" or (mods["BrassTacksMk2"] and "complex-joint" or "electric-engine-unit"),                                               amount = 1 },
                        { type = "fluid", name = mods["maraxsis"] and "maraxsis-saline-water" or "fluorine",     amount = 50 }
                    },
                    results = {
                        {type="item", name="hydrocoptic-marzelvane", amount=1}
                    },
                    lasermill_dlc = { helium = -1, unlock = "hydrocoptic-tremivane" },
                    allow_productivity=true
                },
                {
                    type = "technology",
                    name = "hydrocoptic-tremivane",
                    icon = "__base__/graphics/technology/electric-engine.png",
                    icon_size = 256,
                    prerequisites = {"cryogenic-plant"},
                    unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
                    effects = {
                        {type = "unlock-recipe", recipe="hydrocoptic-tremivane"}
                    },
                    enabled = false
                }
            })
        end
    end
end
