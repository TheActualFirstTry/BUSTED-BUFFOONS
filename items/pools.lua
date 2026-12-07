-- Jokers Pool

SMODS.ObjectType{
    key = "all_bb_joker",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "bustjokers",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
-- Secret Jokers
SMODS.ObjectType{
    key = "Secret",
--    default = "j_busterb_astro",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.Atlas {
    key = "atlas_undiscovered_pizza",
    path = "UndiscoveredPizza.png",
    px = 71,
    py = 95
}
SMODS.UndiscoveredSprite {
    key = "Pizza",
    atlas = "atlas_undiscovered_pizza",
    pos = {
        x = 0,
        y = 0
    }
}
SMODS.ConsumableType{
    key = "Pizza",
    default = "c_busterb_plain",
    cards = {},
    collection_rows = { 5, 5 },
    primary_colour = HEX('bc1006'),
    secondary_colour = HEX('7d0000'),
    shop_rate = 0.5,
}

SMODS.Atlas {
    key = "atlas_undiscovered_inf",
    path = "UndiscoveredInf.png",
    px = 71,
    py = 95
}
SMODS.UndiscoveredSprite {
    key = "Infinity",
    atlas = "atlas_undiscovered_inf",
    pos = {
        x = 0,
        y = 0
    }
}
SMODS.ConsumableType{
    key = "Infinity",
    default = "c_busterb_marshall",
    cards = {},
    collection_rows = { 4, 4 },
    primary_colour = HEX('E36956'),
    secondary_colour = HEX('FFB570'),
    shop_rate = 0.05,
    select_card = 'consumeables'
}
SMODS.Atlas({
    key = "atlas_undiscovered_boot",
    path = "UndiscoveredBootleg.png",
	px = 71, py = 95,
	atlas_table = 'ANIMATION_ATLAS',
	frames = 2,
	fps = 2
})
SMODS.UndiscoveredSprite {
    key = "Bootleg",
    atlas = "atlas_undiscovered_boot",
    pos = {
        x = 0,
        y = 0
    },
}
SMODS.ConsumableType{
    key = "Bootleg",
    default = "c_busterb_flag",
    cards = {},
    collection_rows = { 4, 4 },
    primary_colour = HEX('138f60'),
    secondary_colour = HEX('1ac282'),
    shop_rate = 0.05,
    select_card = 'consumeables'
}

SMODS.UndiscoveredSprite {
    key = "Machina",
    atlas = "atlas_undiscovered_boot",
    pos = {
        x = 0,
        y = 0
    },
}
SMODS.ConsumableType{
    key = "Machina",
    default = "c_busterb_admin",
    cards = {},
    collection_rows = { 4, 4 },
    primary_colour = SMODS.Gradients["busterb_mach"],
    secondary_colour = SMODS.Gradients["busterb_mach2"],
    shop_rate = 0.000000000000000000000000000000000000000000000000000000000000000000005,
}

SMODS.ObjectType{
    key = "Fantastic",
    default = "j_busterb_spinel",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
--    shop_rate = 0.000000000001
}
SMODS.ObjectType{
    key = "Grandiose",
    default = "j_busterb_igor",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
--    shop_rate = 0.000000000000000000001
}
SMODS.ObjectType{
    key = "Dreamy",
    default = "j_busterb_saitama",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
--    shop_rate = 0.1
}
SMODS.ObjectType{
    key = "Other",
    default = "j_busterb_hilgard",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "inf_packs",
    default = "inf_pack_1",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "s_packs",
    default = "s_pack_1",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "pizzaboxes",
    default = "pizzabox1",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "bustpacks",
    default = "bbpack_1",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
--SMODS.ObjectType{
--    key = "Anti",
--    default = "j_busterb_thrash",
--    cards = {},
--    inject = function(self)
--        SMODS.ObjectType.inject(self)
--    end,
--}

SMODS.ObjectType{
    key = "technopotent",
    default = "j_busterb_gaia",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
