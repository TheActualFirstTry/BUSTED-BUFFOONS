SMODS.Booster {
    key = 'inf_pack_1',
    atlas = 'a_pack',
    pos = { x = 0, y = 0 },
    pools = {["inf_packs"] = true, ["booster"] = true},
    discovered = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('FFB570'), 0.4), lighten(HEX("3E2347"), 0.2), lighten(HEX('E36956'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = false,
    config = {
        extra = 3,
        choose = 1, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('E36956')} } }
    end,
    ease_background_colour = function(self)
		ease_colour(HEX("272736"), HEX("3f3f3f"))
		ease_background_colour({ new_colour = HEX("272736"), special_colour = HEX("3f3f3f"), contrast = 2 })
	end,

    weight = 1,
    cost = 8,
    kind = "Infinity",
    

    create_card = function(self, card, i)
        return SMODS.create_card({
            set = "Infinity",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "busterb_soulable_inf"
            })
    end,
    in_pool = function() return true end
}

SMODS.Booster {
    key = 'inf_pack_2',
    atlas = 'a_pack', 
    pos = { x = 1, y = 0 },
    pools = {["inf_packs"] = true, ["booster"] = true},
    discovered = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('FFB570'), 0.4), lighten(HEX("3E2347"), 0.2), lighten(HEX('E36956'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = false,
    config = {
        extra = 3,
        choose = 1, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('E36956')} } }
    end,

    weight = 1,
    cost = 8,
    kind = "Infinity",
    ease_background_colour = function(self)
		ease_colour(HEX("272736"), HEX("3f3f3f"))
		ease_background_colour({ new_colour = HEX("272736"), special_colour = HEX("3f3f3f"), contrast = 2 })
	end,


    create_card = function(self, card, i)
        return SMODS.create_card({
            set = "Infinity",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "busterb_soulable_inf"
            })
    end,
    in_pool = function() return true end
}

SMODS.Booster {
    key = 'inf_pack_j',
    atlas = 'a_pack', 
    pos = { x = 2, y = 0 },
    pools = {["inf_packs"] = true, ["booster"] = true},
    discovered = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('FFB570'), 0.4), lighten(HEX("3E2347"), 0.2), lighten(HEX('E36956'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = false,
    config = {
        extra = 4,
        choose = 1, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('E36956')} } }
    end,

    weight = 1,
    cost = 12,
    kind = "Infinity",
    ease_background_colour = function(self)
		ease_colour(HEX("272736"), HEX("3f3f3f"))
		ease_background_colour({ new_colour = HEX("272736"), special_colour = HEX("3f3f3f"), contrast = 2 })
	end,


    create_card = function(self, card, i)
        return SMODS.create_card({
            set = "Infinity",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "busterb_soulable_inf"
            })
    end,
    in_pool = function() return true end
}

SMODS.Booster {
    key = 'inf_pack_m',
    atlas = 'a_pack', 
    pos = { x = 3, y = 0 },
    pools = {["inf_packs"] = true, ["booster"] = true},
    discovered = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('FFB570'), 0.4), lighten(HEX("3E2347"), 0.2), lighten(HEX('E36956'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = false,
    config = {
        extra = 4,
        choose = 2, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('E36956')} } }
    end,

    weight = 1,
    cost = 16,
    kind = "Infinity",
    ease_background_colour = function(self)
		ease_colour(HEX("272736"), HEX("3f3f3f"))
		ease_background_colour({ new_colour = HEX("272736"), special_colour = HEX("3f3f3f"), contrast = 2 })
	end,


    create_card = function(self, card, i)
        return SMODS.create_card({
            set = "Infinity",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "busterb_soulable_inf"
            })
    end,
    in_pool = function() return true end
}



SMODS.Booster {
    key = 'pizzabox1',
    atlas = 'a_pack', 
    pos = { x = 4, y = 1 },
    pools = {["pizzaboxes"] = true, ["booster"] = true},
    discovered = true,
    disable_shine = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('bc1006'), 0.4), lighten(HEX("748645"), 0.2), lighten(HEX('ffd28d'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = true,
    config = {
        extra = 3,
        choose = 1, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('bc1006')} } }
    end,

    weight = 1,
    cost = 4,
    kind = "Pizzabox",
    ease_background_colour = function(self)
		ease_colour(HEX("748645"), HEX("bc1006"))
		ease_background_colour({ new_colour = HEX("bc1006"), special_colour = G.C.BLACK, contrast = 2 })
	end,

    create_card = function(self, card, i)
        return SMODS.create_card({
            set = "Pizza",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "busterb_soulable_pizza"
            })
    end,
    in_pool = function() return true end
}

SMODS.Booster {
    key = 'pizzabox2',
    atlas = 'a_pack', 
    pos = { x = 5, y = 1 },
    pools = {["pizzaboxes"] = true, ["booster"] = true},
    discovered = true,
    disable_shine = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('bc1006'), 0.4), lighten(HEX("748645"), 0.2), lighten(HEX('ffd28d'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = true,
    config = {
        extra = 3,
        choose = 1, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('bc1006')} } }
    end,

    weight = 1,
    cost = 4,
    kind = "Pizzabox",

    ease_background_colour = function(self)
		ease_colour(HEX("748645"), HEX("bc1006"))
		ease_background_colour({ new_colour = HEX("bc1006"), special_colour = G.C.BLACK, contrast = 2 })
	end,

    create_card = function(self, card, i)
        return SMODS.create_card({
            set = "Pizza",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "busterb_soulable_pizza"
            })
    end,
    in_pool = function() return true end
}
SMODS.Booster {
    key = 'jumbo_pizzabox',
    atlas = 'a_pack', 
    pos = { x = 6, y = 1 },
    pools = {["pizzaboxes"] = true, ["booster"] = true},
    discovered = true,
    disable_shine = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('bc1006'), 0.4), lighten(HEX("748645"), 0.2), lighten(HEX('ffd28d'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = true,
    config = {
        extra = 5,
        choose = 1, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('bc1006')} } }
    end,

    weight = 1,
    cost = 6,
    kind = "Pizzabox",
    ease_background_colour = function(self)
		ease_colour(HEX("748645"), HEX("bc1006"))
		ease_background_colour({ new_colour = HEX("bc1006"), special_colour = G.C.BLACK, contrast = 2 })
	end,

    create_card = function(self, card, i)
        return SMODS.create_card({
            set = "Pizza",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "busterb_soulable_pizza"
            })
    end,
    in_pool = function() return true end
}
SMODS.Booster {
    key = 'mega_pizzabox',
    atlas = 'a_pack', 
    pos = { x = 7, y = 1 },
    pools = {["pizzaboxes"] = true, ["booster"] = true},
    discovered = true,
    disable_shine = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('bc1006'), 0.4), lighten(HEX("748645"), 0.2), lighten(HEX('ffd28d'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = true,
    config = {
        extra = 5,
        choose = 2, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('bc1006')} } }
    end,

    weight = 1,
    cost = 8,
    kind = "Pizzabox",

    ease_background_colour = function(self)
		ease_colour(HEX("748645"), HEX("bc1006"))
		ease_background_colour({ new_colour = HEX("bc1006"), special_colour = G.C.BLACK, contrast = 2 })
	end,


    create_card = function(self, card, i)
        return SMODS.create_card({
            set = "Pizza",
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
                key_append =
                "busterb_soulable_pizza"
            })
    end,
    in_pool = function() return true end
}

SMODS.Booster{
    key = "gem",
	kind = "Spectral",
	no_doe = true,
	atlas = 'a_pack',
	pos = { x = 8, y = 0 },
	config = { extra = 2, choose = 1 },
	cost = -math.huge,
	weight = 0,
	draw_hand = false,
	update_pack = SMODS.Booster.update_pack,
	loc_vars = SMODS.Booster.loc_vars,
	ease_background_colour = function(self)
		ease_background_colour_blind(G.STATES.SPECTRAL_PACK)
	end,
	create_UIBox = function(self)
		return create_UIBox_spectral_pack()
	end,
	particles = function(self)
		G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
			timer = 0.015,
			scale = 0.1,
			initialize = true,
			lifespan = 3,
			speed = 0.2,
			padding = -1,
			attach = G.ROOM_ATTACH,
			colours = { G.C.WHITE, lighten(G.C.GOLD, 0.2) },
			fill = true,
		})
		G.booster_pack_sparkles.fade_alpha = 1
		G.booster_pack_sparkles:fade(1, 0)
	end,
	create_card = function(self, card, i)
		if
			i % 2 == 1
			and not G.GAME.banned_keys["c_busterb_Fantasy"]
			and not (G.GAME.used_jokers["c_busterb_Fantasy"] and not next(find_joker("Showman")))
		then
			return create_card("Spectral", G.pack_cards, nil, nil, true, true, "c_busterb_Fantasy")
		elseif
			not (G.GAME.used_jokers["c_busterb_mugen"] and not next(find_joker("Showman"))) and not G.GAME.banned_keys["c_busterb_mugen"]
		then
			return create_card("Spectral", G.pack_cards, nil, nil, true, true, "c_busterb_mugen")
		else
			return create_card("Spectral", G.pack_cards, nil, nil, true, true)
		end
	end,
	group_key = "k_spectral_pack",
    in_pool = function() return true end
}

--thank you sdm
local fahhh = Card.open
function Card:open()
    fahhh(self)
    if self.config and self.config.center and self.config.center.kind and self.config.center.key == "p_busterb_gem" then
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('busterb_fahhh')
                play_sound('busterb_vineboom')
            return true
        end}))
    end
end
--

SMODS.Booster {
    key = 'bbpack_1',
    atlas = 'a_pack', 
    pos = { x = 0, y = 1 },
    pools = {["bust_packs"] = true, ["booster"] = true},
    discovered = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('3f3f3f'), 0.4), lighten(HEX("009cfd"), 0.2), lighten(HEX('fd5f55'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = false,
    config = {
        extra = 2,
        choose = 1, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('009cfd')} } }
    end,

    weight = 1,
    cost = 8,
    kind = "Joker",

            ease_background_colour = function()
            ease_colour(G.C.DYN_UI.MAIN, SMODS.Gradients["busterb_grand"])
            ease_background_colour({new_colour = SMODS.Gradients["busterb_grand"], special_colour = darken(G.C.BLACK, 0.2), contrast = 1.5})
        end,
        update_pack = function(self, ...)
            SMODS.Booster.update_pack(self, ...)
            if G.STATE_COMPLETE then
                self:ease_background_colour()
                if G.booster_pack_sparkles then G.booster_pack_sparkles.colours = {lighten(SMODS.Gradients["busterb_grand"], 0.1), SMODS.Gradients["busterb_grand"], darken(SMODS.Gradients["busterb_grand"], 0.1)} end
            end
        end,

    create_card = function(self, card, i)
        return SMODS.create_card({
                attributes = { "bustb_s" },
                rarity = false,
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
            })
    end,
    in_pool = function() return true end
}

SMODS.Booster {
    key = 'bbpack_2',
    atlas = 'a_pack', 
    pos = { x = 1, y = 1 },
    pools = {["bust_packs"] = true, ["booster"] = true},
    discovered = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('3f3f3f'), 0.4), lighten(HEX("009cfd"), 0.2), lighten(HEX('fd5f55'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = false,
    config = {
        extra = 2,
        choose = 1, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('009cfd')} } }
    end,

    weight = 1,
    cost = 8,
    kind = "Joker",

                ease_background_colour = function()
            ease_colour(G.C.DYN_UI.MAIN, SMODS.Gradients["busterb_grand"])
            ease_background_colour({new_colour = SMODS.Gradients["busterb_grand"], special_colour = darken(G.C.BLACK, 0.2), contrast = 1.5})
        end,
        update_pack = function(self, ...)
            SMODS.Booster.update_pack(self, ...)
            if G.STATE_COMPLETE then
                self:ease_background_colour()
                if G.booster_pack_sparkles then G.booster_pack_sparkles.colours = {lighten(SMODS.Gradients["busterb_grand"], 0.1), SMODS.Gradients["busterb_grand"], darken(SMODS.Gradients["busterb_grand"], 0.1)} end
            end
        end,


    create_card = function(self, card, i)
        return SMODS.create_card({
                attributes = { "bustb_s" },
                rarity = false,
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
            })
    end,
    in_pool = function() return true end
}



SMODS.Booster {
    key = 'bbpack_3',
    atlas = 'a_pack', 
    pos = { x = 2, y = 1 },
    pools = {["bust_packs"] = true, ["booster"] = true},
    discovered = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('3f3f3f'), 0.4), lighten(HEX("009cfd"), 0.2), lighten(HEX('fd5f55'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = false,
    config = {
        extra = 4,
        choose = 1, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('009cfd')} } }
    end,

    weight = 1,
    cost = 25,
    kind = "Joker",

                ease_background_colour = function()
            ease_colour(G.C.DYN_UI.MAIN, SMODS.Gradients["busterb_grand"])
            ease_background_colour({new_colour = SMODS.Gradients["busterb_grand"], special_colour = darken(G.C.BLACK, 0.2), contrast = 1.5})
        end,
        update_pack = function(self, ...)
            SMODS.Booster.update_pack(self, ...)
            if G.STATE_COMPLETE then
                self:ease_background_colour()
                if G.booster_pack_sparkles then G.booster_pack_sparkles.colours = {lighten(SMODS.Gradients["busterb_grand"], 0.1), SMODS.Gradients["busterb_grand"], darken(SMODS.Gradients["busterb_grand"], 0.1)} end
            end
        end,


    create_card = function(self, card, i)
        return SMODS.create_card({
                attributes = { "bustb_d" },
                rarity = false,
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
            })
    end,
    in_pool = function() return true end
}

SMODS.Booster {
    key = 'bbpack_4',
    atlas = 'a_pack', 
    pos = { x = 3, y = 1 },
    pools = {["bust_packs"] = true, ["booster"] = true},
    discovered = true,
    particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.015,
            scale = 0.2,
            initialize = true,
            lifespan = 1,
            speed = 1.1,
            padding = -1,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE, lighten(HEX('3f3f3f'), 0.4), lighten(HEX("009cfd"), 0.2), lighten(HEX('fd5f55'), 0.2) },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,
    draw_hand = false,
    config = {
        extra = 4,
        choose = 2, 
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra, colours = {HEX('009cfd')} } }
    end,

    weight = 1,
    cost = 50,
    kind = "Joker",

                ease_background_colour = function()
            ease_colour(G.C.DYN_UI.MAIN, SMODS.Gradients["busterb_grand"])
            ease_background_colour({new_colour = SMODS.Gradients["busterb_grand"], special_colour = darken(G.C.BLACK, 0.2), contrast = 1.5})
        end,
        update_pack = function(self, ...)
            SMODS.Booster.update_pack(self, ...)
            if G.STATE_COMPLETE then
                self:ease_background_colour()
                if G.booster_pack_sparkles then G.booster_pack_sparkles.colours = {lighten(SMODS.Gradients["busterb_grand"], 0.1), SMODS.Gradients["busterb_grand"], darken(SMODS.Gradients["busterb_grand"], 0.1)} end
            end
        end,


    create_card = function(self, card, i)
        return SMODS.create_card({
                attributes = { "bustj" },
                rarity = false,
                area = G.pack_cards,
                skip_materialize = true,
                soulable = true,
            })
    end,
    in_pool = function() return true end
}
