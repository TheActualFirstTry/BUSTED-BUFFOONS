SMODS.Consumable {
    key = 'dream',
    set = 'Spectral',
    atlas = "non",
    pos = { x = 0, y = 7 },
    cost = 50,
    soul_pos = { x = 1, y = 7, draw = function(card, scale_mod, rotate_mod)
        local scale_mod = 0.05 + 0.05 * math.sin(1.8 * G.TIMERS.REAL) +
            0.07 * math.sin((G.TIMERS.REAL - math.floor(G.TIMERS.REAL)) * math.pi * 14) *
            (1 - (G.TIMERS.REAL - math.floor(G.TIMERS.REAL))) ^ 3
        local rotate_mod = 0.1 * math.sin(1.219 * G.TIMERS.REAL) +
            0.07 * math.sin((G.TIMERS.REAL) * math.pi * 5) * (1 - (G.TIMERS.REAL - math.floor(G.TIMERS.REAL))) ^ 2
        card.children.floating_sprite.role.draw_major = card
        card.children.floating_sprite:draw_shader('dissolve', 0, nil, nil, card.children.center, scale_mod, rotate_mod,
            nil,
            0.1 + 0.03 * math.sin(1.8 * G.TIMERS.REAL), nil, 0.6)
        card.children.floating_sprite:draw_shader('dissolve', nil, nil, nil, card.children.center, scale_mod, rotate_mod)
    end,},
    hidden = true,
    can_repeat_soul = true,
    soul_rate = 0.01,
    soul_set = 'Spectral',
loc_vars = function(self, info_queue, card)
		return { vars = { colours = {HEX('b00b69')} } }
	end,
    use = function(self, card, area, copier)
    if not next(SMODS.find_card('j_busterb_saitama')) then
        G.jokers:change_size(-1)
    end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('timpani')
                SMODS.add_card({ set = 'Joker', rarity = "busterb_Fantastic" })
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return true
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
            card.children.center:draw_shader('booster', nil, card.ARGS.send_to_shader)
        end
    end,
    	force_use = function(self, card, area)
		self:use(card, area)
	end,

}
--[[
SMODS.DrawStep {
   key = 'busterb_Dream',
   order = 50,
   func = function(card)
       if card.config.center.key == "c_busterb_dream" and (card.config.center.discovered or card.bypass_discovery_center) then
           local scale_mod = 0.05 + 0.05 * math.sin(1.8 * G.TIMERS.REAL) +
               0.07 * math.sin((G.TIMERS.REAL - math.floor(G.TIMERS.REAL)) * math.pi * 14) *
               (1 - (G.TIMERS.REAL - math.floor(G.TIMERS.REAL))) ^ 3
           local rotate_mod = 0.1 * math.sin(1.219 * G.TIMERS.REAL) +
               0.07 * math.sin((G.TIMERS.REAL) * math.pi * 5) * (1 - (G.TIMERS.REAL - math.floor(G.TIMERS.REAL))) ^ 2
       end
   end,
   conditions = { vortex = false, facing = 'front' },
}
--]]
SMODS.Consumable {
    key = 'Fantasy',
    set = 'Spectral',
    atlas = "non",
    pos = { x = 2, y = 8 },
    soul_pos = { x = 4, y = 8, new = { x = 3, y = 8} },
    config = { immutable = { mult = 2 } },
    hidden = true,
    soul_rate = 0.00001,
    cost = 250,
    can_repeat_soul = true,
    soul_set = 'Spectral',
    select_card = 'consumeables',
loc_vars = function(self, info_queue, card)
		return { vars = { number_format(G.GAME.sdb_mult), colours = {SMODS.Gradients["busterb_grand"]} } }
	end,
    use = function(self, card, area, copier)
        if not next(SMODS.find_card('j_busterb_saitama')) then
            G.GAME.fan_used = G.GAME.fan_used + 1
            if G.GAME.fan_used > 1 then
                G.GAME.sdb_mult = lenient_bignum(G.GAME.sdb_mult) * lenient_bignum(self.config.immutable.mult)
            end
            local pool = { "bl_final_bell" }
            for k,v in pairs(G.P_BLINDS) do 
                if v.boss and v.boss.showdown then
                    pool[#pool+1] = k
                end
            end
            local sdb = pseudorandom_element(pool, "busterb_showdown")
                local bl = "Small"
                    for i, v in pairs(G.GAME.round_resets.blind_states) do
                        if v == "Select" or v == "Current" then bl = i end
                    end
--                    G.GAME.round_resets.blind_choices[bl] = "bl_final_bell"
                    G.GAME.round_resets.blind_choices[bl] = sdb
                    if G.blind_select then        
                        G.GAME.sdb_buffer = G.GAME.sdb_buffer + 1
                        G.blind_select:remove()
                        G.blind_prompt_box:remove()
                        G.STATE_COMPLETE = false
                    else
                        BustB.savedchips = G.GAME.blind.chips
                        G.hand_text_area.blind_chips:juice_up()
                        G.GAME.blind.chips = (G.GAME.blind.chips) ^ (G.GAME.sdb_mult)
                        G.GAME.blind:disable()
                        G.GAME.blind.loc_debuff_lines = {}
		                G.FUNCS.HUD_blind_debuff(G.HUD_blind:get_UIE_by_ID('HUD_blind_debuff'))
                        G.GAME.blind:set_blind(G.P_BLINDS[sdb])
--                        G.GAME.blind:set_blind(G.P_BLINDS["bl_final_bell"])
                    end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
				play_sound("timpani")
				local card = SMODS.create_card({
                    set = "Joker",
                    area = G.jokers,
                    rarity = "busterb_Grandiose",
                    key_append = "busterb_Fantasy",
                    allow_duplicates = true
                })
				card:add_to_deck()
				G.jokers:emplace(card)
				card:juice_up(0.3, 0.5)
				return true
            end
        }))
        delay(0.6)
    else
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
				play_sound("timpani")
				local card = SMODS.create_card({
                    set = "Joker",
                    area = G.jokers,
                    rarity = "busterb_Grandiose",
                    key_append = "busterb_Fantasy",
                    allow_duplicates = true
                })
				card:add_to_deck()
				G.jokers:emplace(card)
				card:juice_up(0.3, 0.5)
                return true
            end
        }))
        delay(0.6)
    end
end,
    can_use = function(self, card)
        if not G.GAME.round_resets then return false end
        if next(SMODS.find_mod("entr")) then if Entropy.is_ee_or_buildup() then return false end end
        if G.STATE ~= G.STATES.BLIND_SELECT and G.STATE ~= G.STATES.SELECTING_HAND then return false end
        for i, v in pairs(G.GAME.round_resets.blind_states or {}) do
            if v == "Select" or (not SMODS.Mods.NotJustYet or (not SMODS.Mods.NotJustYet.can_load and v == "Current")) then return true end
        end
        return false
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
            card.children.center:draw_shader('booster', nil, card.ARGS.send_to_shader)
        end
    end,
    force_use = function(self, card, area)
		        if not next(SMODS.find_card('j_busterb_saitama')) then
            G.GAME.fan_used = G.GAME.fan_used + 1
            if G.GAME.fan_used > 1 then
                G.GAME.sdb_mult = lenient_bignum(G.GAME.sdb_mult) * lenient_bignum(self.config.immutable.mult)
            end
            local pool = { "bl_final_bell" }
            for k,v in pairs(G.P_BLINDS) do 
                if v.boss and v.boss.showdown then
                    pool[#pool+1] = k
                end
            end
            local sdb = pseudorandom_element(pool, "busterb_showdown")
                local bl = "Small"
                    for i, v in pairs(G.GAME.round_resets.blind_states) do
                        if v == "Select" or v == "Current" then bl = i end
                    end
--                    G.GAME.round_resets.blind_choices[bl] = "bl_final_bell"
                    G.GAME.round_resets.blind_choices[bl] = sdb
                    if G.blind_select then        
                        G.GAME.sdb_buffer = G.GAME.sdb_buffer + 1
                        G.blind_select:remove()
                        G.blind_prompt_box:remove()
                        G.STATE_COMPLETE = false
                    else
                        BustB.savedchips = G.GAME.blind.chips
                        G.hand_text_area.blind_chips:juice_up()
                        G.GAME.blind.chips = (G.GAME.blind.chips) ^ (G.GAME.sdb_mult)
                        G.GAME.blind:disable()
                        G.GAME.blind.loc_debuff_lines = {}
		                G.FUNCS.HUD_blind_debuff(G.HUD_blind:get_UIE_by_ID('HUD_blind_debuff'))
                        G.GAME.blind:set_blind(G.P_BLINDS[sdb])
--                        G.GAME.blind:set_blind(G.P_BLINDS["bl_final_bell"])
                    end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
				play_sound("timpani")
				local card = SMODS.create_card({
                    set = "Joker",
                    area = G.jokers,
                    rarity = "busterb_Grandiose",
                    key_append = "busterb_Fantasy",
                    allow_duplicates = true
                })
				card:add_to_deck()
				G.jokers:emplace(card)
				card:juice_up(0.3, 0.5)
				return true
            end
        }))
        delay(0.6)
    else
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
				play_sound("timpani")
				local card = SMODS.create_card({
                    set = "Joker",
                    area = G.jokers,
                    rarity = "busterb_Grandiose",
                    key_append = "busterb_Fantasy",
                    allow_duplicates = true
                })
				card:add_to_deck()
				G.jokers:emplace(card)
				card:juice_up(0.3, 0.5)
                return true
            end
        }))
        delay(0.6)
    end
	end,

}

SMODS.Consumable {
    key = 'slumber',
    set = 'Spectral',
    atlas = "non",
    pos = { x = 2, y = 7 },
    soul_rate = 0.1,
    cost = 16,
    can_repeat_soul = true,
    soul_set = 'Spectral',
    config = { immutable = { moneyset = -0.1 } },
loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.immutable.moneyset, colours = {HEX('2735cf')} } }
	end,
    use = function(self, card, area, copier)
        ease_x_dollars((card.ability.immutable.moneyset))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('timpani')
                SMODS.add_card({ set = 'Joker', rarity = "busterb_Dreamy" })
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return true
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
            card.children.center:draw_shader('booster', nil, card.ARGS.send_to_shader)
        end
    end,
    	force_use = function(self, card, area)
		self:use(card, area)
	end,

}

SMODS.Consumable {
    atlas = 'non',
    key = 'continuum',
    name = "Continuum",
    set = 'Spectral',
    pos = { x = 4, y = 7 },
    cost = 4,
    config = { extra = { seal = 'busterb_burgundy' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted, self.name } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}
SMODS.Consumable {
    atlas = 'non',
    key = 'spiral',
    name = "Spiral",
    set = 'Spectral',
    pos = { x = 5, y = 7 },
    cost = 4,
    config = { extra = { seal = 'busterb_periwinkle' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted, self.name } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}
SMODS.Consumable {
    atlas = 'non',
    key = 'hearth',
    name = "Hearth",
    set = 'Spectral',
    pos = { x = 6, y = 7 },
    config = { extra = { seal = 'busterb_pizza_seal' }, max_highlighted = 1 },
    cost = 4,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted, self.name } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}
SMODS.Consumable {
    atlas = 'non',
    key = 'gemini',
    name = "Gemini",
    set = 'Spectral',
    pos = { x = 7, y = 7 },
    cost = 4,
    config = { extra = { seal = 'busterb_lime' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted, self.name } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}
SMODS.Consumable {
    atlas = 'non',
    key = 'supernova',
    name = "Supernova",
    set = 'Spectral',
    pos = { x = 8, y = 7 },
    cost = 4,
    config = { extra = { seal = 'busterb_sun' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted, self.name } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}
SMODS.Consumable {
    atlas = 'non',
    key = 'eden',
    name = "Eden",
    set = 'Spectral',
    pos = { x = 9, y = 7 },
    config = { extra = { seal = 'busterb_galaxy' }, max_highlighted = 1 },
    cost = 4,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted, self.name } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}

SMODS.Consumable {
    atlas = 'non',
    key = 'chrysalis',
    name = "Chrysalis",
    set = 'Spectral',
    cost = 4,
    pos = { x = 8, y = 6 },
    config = { extra = { seal = 'busterb_butterfly' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted, self.name } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}
SMODS.Consumable {
    atlas = 'non',
    key = 'exaltation',
    name = "Exaltation",
    set = 'Spectral',
    hidden = true,
    cost = 16,
    can_repeat_soul = true,
    soul_set = 'Spectral',
    pos = { x = 9, y = 6 },
    soul_pos = {x = 9, y = 5, new = { x = 8, y = 5}},
    config = { extra = { seal = 'busterb_gateway' }, max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
        return { vars = { card.ability.max_highlighted, self.name } }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))

        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
}

SMODS.Consumable {
    key = 'trial',
    set = 'Spectral',
    atlas = "non",
    pos = { x = 5, y = 8 },
    soul_pos = { x = 7, y = 8, new = { x = 6, y = 8} },
    hidden = true,
    soul_rate = 0.00001,
    cost = 100000,
    select_card = 'consumeables',
    can_repeat_soul = true,
    soul_set = 'Spectral',
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = {key = "desc_busterb_mythical_blind", set = "Other"}
		return { vars = { colours = {SMODS.Gradients["busterb_grand"]} } }
	end,
    use = function(self, card, area, copier)
    G.E_MANAGER:add_event(Event({
        trigger = "after",
        delay = 0.2,
        blocking = true,
        func = function()
            mythical_blind_spawn()
            return true
        end
    }))
    end,
    can_use = function(self, card)
        return not G.GAME.blind.boss
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
            card.children.center:draw_shader('booster', nil, card.ARGS.send_to_shader)
        end
    end,
    demicolon_compat = true,
	force_use = function(self, card, area)
    G.E_MANAGER:add_event(Event({
        trigger = "after",
        delay = 0.2,
        blocking = true,
        func = function()
            mythical_blind_spawn()
            return true
        end
    }))
	end,
}
