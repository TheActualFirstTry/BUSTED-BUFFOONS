SMODS.Rarity {
    key = "Fantastic",
    default_weight = 0,
    badge_colour = HEX('b00b69'),
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}
SMODS.Rarity {
    key = "Eldritch",
--    loc_txt = {name = "Eldritch"},
    default_weight = 0,
    badge_colour = G.C.BBBLACK,
    text_colour = SMODS.Gradients["busterb_epileptic"],
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}
SMODS.Rarity {
    key = "Grandiose",
    default_weight = 0,
    badge_colour = SMODS.Gradients["busterb_grand"],
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}
SMODS.Rarity {
    key = "Dreamy",
    default_weight = 0.025,
    badge_colour = HEX('5e7297'),
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}
SMODS.Rarity {
    key = "technopotent",
    default_weight = 0,
    badge_colour = HEX('3F3F3F'),
    text_colour = SMODS.Gradients["busterb_technopotentgradient"],
    badge_shader = "busterb_gaia_badge",
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}

SMODS.Rarity {
    key = "Other",
    default_weight = 0,
    badge_colour = HEX('3f3f3f'),
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}

