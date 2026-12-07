SMODS.Atlas{
    key = "joker_u",
    path = "Uncommon.png",
    px = 71, py = 95
}
SMODS.Joker {
    key = "pepsiman",
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 0, y = 0 },
    config = { extra = { odds = 4 }, immutable = {  } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "tag", "chance" },
    loc_vars = function(self, info_queue, card)
        local pchance, podds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'busterb_pepsiman')
        info_queue[#info_queue + 1] = { key = 'tag_double', set = 'Tag' }
        return { vars = { number_format(pchance), number_format(podds) } }
    end,
    calculate = function(self, card, context)
        if context.forcetrigger then
            G.E_MANAGER:add_event(Event({
                func = (function()
                    card:juice_up(1,1)
                    attention_text({
								text = "PEPSI",
								scale = 2.5,
                                hold = 1.5,
								backdrop_colour = G.C.CHIPS,
								align = 'bm',
								major = card,
								offset = {x = -1.15*G.CARD_W, y = 0.15*G.CARD_H}
							})
                            attention_text({
								text = "MAN",
								scale = 2.5,
                                hold = 1.5,
								backdrop_colour = G.C.MULT,
								align = 'bm',
								major = card,
								offset = {x = 1.15*G.CARD_W, y = 0.15*G.CARD_H}
							})
                    add_tag(Tag('tag_double'))
                    play_sound('busterb_pepsiman')
                    play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                    play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                    return true
                end)
            }))

        end
        if context.end_of_round and context.main_eval then
            if SMODS.pseudorandom_probability(card, 'busterb_pepsiman', 1, card.ability.extra.odds, 'busterb_pepsiman') then
                G.E_MANAGER:add_event(Event({
                func = (function()
                    card:juice_up(1,1)
                    attention_text({
								text = "PEPSI",
								scale = 2.5,
                                hold = 1.5,
								backdrop_colour = G.C.CHIPS,
								align = 'bm',
								major = card,
								offset = {x = -1.15*G.CARD_W, y = 0.15*G.CARD_H}
							})
                            attention_text({
								text = "MAN",
								scale = 2.5,
                                hold = 1.5,
								backdrop_colour = G.C.MULT,
								align = 'bm',
								major = card,
								offset = {x = 1.15*G.CARD_W, y = 0.15*G.CARD_H}
							})
                    add_tag(Tag('tag_double'))
                    play_sound('busterb_pepsiman')
                    play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                    play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                    return true
                end)
            }))
        end
    end
end,
}

SMODS.Joker {
    key = "spongebob",
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 1, y = 0 },
    config = { extra = {  }, immutable = { creates = 1 } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "food", "generation", "boss_blind" },
    loc_vars = function(self, info_queue, card)
        return { vars = {  } }
    end,
    calculate = function(self, card, context)
                if (context.setting_blind and G.GAME.blind.boss and #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit) or context.forcetrigger then
            local jokers_to_create = math.min(card.ability.immutable.creates,
                G.jokers.config.card_limit - (#G.jokers.cards + G.GAME.joker_buffer))
            G.GAME.joker_buffer = G.GAME.joker_buffer + jokers_to_create
            G.E_MANAGER:add_event(Event({
                func = function()
                    for _ = 1, jokers_to_create do
                        SMODS.add_card {
                            set = 'Food',
                            key_append = 'busterb_bob' -- Optional, useful for manipulating the random seed and checking the source of the creation in `in_pool`.
                        }
                        G.GAME.joker_buffer = 0
                    end
                    return true
                end
            }))
            return {
                message = localize('k_plus_joker'),
                colour = G.C.BLUE,
            }
        end
end,
}

SMODS.Joker {
    key = "soldier",
    atlas = "joker_u",
    blueprint_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 2, y = 0 },
    config = { extra = {  }, immutable = { repetitions = 2 } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "ace", "retrigger", "rank" },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.repetitions } }
    end,
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and context.other_card:get_id() == 14 then
            return {
                repetitions = card.ability.immutable.repetitions
            }
        end
    end
}
SMODS.Joker {
    key = "sanic",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 3, y = 0 },
    config = { extra = { speed_mult = 16 } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "chips", "hand_type" },
    loc_vars = function(self, info_queue, card)
        return { vars = { number_format(G.GAME.hands["Straight"].chips) } }
    end,
    calculate = function(self, card, context)
        if context.joker_main or context.forcetrigger then
            return {
                chips = G.GAME.hands["Straight"].chips
            }
        end
    end
}
SMODS.Joker {
    key = "dandy",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 0, y = 1 },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "hands", "scaling" },
    config = { extra = {  }, immutable = { select = 0, select_gain = 1, select_limit = 0 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.immutable.select, card.ability.immutable.select_gain, card.ability.immutable.select_limit } }
    end,
    calculate = function(self, card, context)
        if (context.end_of_round and G.GAME.blind.boss and context.main_eval) or context.forcetrigger then
                card.ability.immutable.select = card.ability.immutable.select + card.ability.immutable.select_gain
                SMODS.calculate_effect{card = card, message = "+"..card.ability.immutable.select_gain.." Hand Size", colour = G.C.CHIPS}
        		G.hand:change_size(card.ability.immutable.select_gain)
        end
            if context.selling_self and not context.blueprint then
        		G.hand:change_size(-card.ability.immutable.select)
                SMODS.calculate_effect{card = card, message = "Reset!", colour = G.C.CHIPS}
        end

    end,
        remove_from_deck = function(self, card, from_debuff)
    end,
}
SMODS.Joker {
    key = "kfm",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 1, y = 1 },
    config = { extra = {  }, immutable = { reduce = 0.90 } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "boss_blind", "xblindsize" },
    loc_vars = function(self, info_queue, card)
        local value = card.ability.immutable.reduce
        local display = string.format("%d%%",(1-value)*100)
        return { vars = { number_format(display) } }
    end,
    calculate = function(self, card, context)
        local value = card.ability.immutable.reduce
        local display = string.format("%d%%",(1-value)*100)
            if (context.individual and context.cardarea == G.play and G.GAME.blind.boss) or context.forcetrigger then
                if context.other_card:get_id() == 14 then
                    return{card = card, remove_default_message = true, xblindsize = value, message = display, colour = G.C.BBBLACK}
                end
            end
        end,
}

SMODS.Joker {
    key = "glados",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = false,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 2, y = 1 },
    config = { extra = {  }, immutable = { reduce = 0.80 } },
    attributes = { "all_bb", "bustj", "passive" },
}

local function has_active_glados()
    if not G.jokers or not G.jokers.cards then return false end
    for _, area in ipairs(SMODS.get_card_areas('jokers')) do
        if area.cards then
            for _, joker in pairs(area.cards) do
                if joker and joker.config.center.key == 'j_busterb_glados' and not joker.debuff then
                    return true
                end
            end
        end
    end
    return false
end

local oldevalcard = eval_card
function eval_card(card, context)
    if not card:can_calculate(context.ignore_debuff, context.remove_playing_cards or context.joker_type_destroyed) then return oldevalcard(card, context) end
    local oldhandsplayed, oldhandsleft
    local has_glados = has_active_glados()
    if has_glados then
        oldhandsplayed, oldhandsleft = G.GAME.current_round.hands_played, G.GAME.current_round.hands_left
        G.GAME.current_round.hands_played = 0
        G.GAME.current_round.hands_left = 0
    end
    local g, post = oldevalcard(card, context)
    if has_glados then
        G.GAME.current_round.hands_played = oldhandsplayed
        G.GAME.current_round.hands_left = oldhandsleft
    end
    return g, post
end
SMODS.Joker{
    key = "pbj",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true, ["Food"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 3, y = 1 },
    config = { extra = { mult = 2, odds = 2048 }, immutable = { divider = 2 } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "food", "emult", "chance" },
        loc_vars = function(self, info_queue, card)
        return {
            vars = {
                number_format(card.ability.extra.mult),
            }
        }
    end,
        calculate = function(self, card, context)
        if context.joker_main or context.forcetrigger then
            return {
                emult = card.ability.extra.mult
            }
        end
    end,
    in_pool = function(self, args) -- equivalent to `no_pool_flag = 'vremade_gros_michel_extinct'`
        return G.GAME.pool_flags.busterb_cavendish_extinct
    end}

SMODS.Joker {
    key = "sunky",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = false,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 0, y = 2 },
        attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "boss_blind", "on_sell" },
    calculate = function(self, card, context)
        if ((context.selling_self and not G.GAME.blind.boss) or context.forcetrigger) and G.GAME.blind.in_blind then
            SMODS.calculate_effect{message = ":P", colour = G.C.BLACK, card = card}
                G.E_MANAGER:add_event(Event({
                    func = function()
                        if G.STATE ~= G.STATES.SELECTING_HAND then
                            return
                        end
                        G.GAME.chips = G.GAME.blind.chips
                        G.hand_text_area.blind_chips:juice_up()
                        G.hand_text_area.game_chips:juice_up()                        
                        G.STATE = G.STATES.HAND_PLAYED
                        G.STATE_COMPLETE = true
                        end_round()
                        play_sound('tarot1')
                        return true
                    end
                }))
            end
        end
}
SMODS.Joker {
    key = "twilight",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 1, y = 2 },
    config = { extra = { plus_asc = 0, gain = 0.25 }, immutable = {  } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "consumeables", "asc", "tarot", "planet", "spectral", "scaling" },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                number_format(card.ability.extra.plus_asc),
                number_format(card.ability.extra.gain)
            }
        }
    end,
    calculate = function(self, card, context)
        if context.using_consumeable then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "plus_asc",
                scalar_value = "gain",
                scaling_message = {
                message = "+" .. (card.ability.extra.plus_asc + card.ability.extra.gain).." Asc Power",
                colour = G.C.GOLD
            }})
        end
        if ((context.joker_main or context.forcetrigger) and card.ability.extra.plus_asc > to_big(1)) then
            return { asc = card.ability.extra.plus_asc }
        end
    end
}

SMODS.Joker {
    key = "noelle",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 2, y = 2 },
    config = { extra = {  }, immutable = {  } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "enhancements", "modify_card" },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_busterb_frost
    end,
    calculate = function(self, card, context)
        if context.first_hand_drawn then
                if G.hand.cards[1].config.center.key ~= 'm_busterb_frost' then
                    G.hand.cards[1]:set_ability('m_busterb_frost', nil, true)
                    G.hand.cards[1]:juice_up(0.3, 0.3)
                    play_sound("tarot1")
        end
    end
            if context.modify_scoring_hand and not context.blueprint then
                if context.other_card.config.center.key == 'm_busterb_frost' then
                    return {
                        add_to_hand = true,
                    }
                end
            end

end
}

SMODS.Joker {
    key = "salty",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 3, y = 2 },
    config = { extra = { chips = 0, gain = 50 }, immutable = {  } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "enhancements", "scaling", "chips" },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
        return { vars = { number_format(card.ability.extra.chips), number_format(card.ability.extra.gain) } }
    end,
    calculate = function(self, card, context)
        if context.before then
            for k, v in ipairs(G.play.cards) do
                if v.config.center.key == 'm_stone' then
                    SMODS.destroy_cards(v)
                    SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "chips",
                scalar_value = "gain",
                scaling_message = {
                message = "+" .. (card.ability.extra.chips + card.ability.extra.gain).." Chips",
                colour = G.C.CHIPS
            }})
                end
            end            
        end
        if ((context.joker_main or context.forcetrigger) and card.ability.extra.chips > to_big(1)) then
            return { chips = card.ability.extra.chips }
        end
    end
}
SMODS.Joker {
    key = "fakepep",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 0, y = 3 },
    config = { extra = { odds = 4 }, immutable = {  } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "consumeables", "passive" },
    loc_vars = function(self, info_queue, card)
        local fakechance, fakeodds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'busterb_fakepep')
        return {
            vars = {
                fakechance, fakeodds
            }
        }
    end,
    calculate = function(self, card, context)
        if context.using_consumeable and context.consumeable.ability.set == "Pizza" then
            if SMODS.pseudorandom_probability(card, 'busterb_fakepep', 1, card.ability.extra.odds, 'busterb_fakepep') then
                local copy = moony_planet(context.consumeable,nil,G.conusmeables)
                SMODS.calculate_effect({message = localize("k_busterb_added")}, copy)
        end
    end
end
}
SMODS.Joker {
    key = "mysteryman",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 1, y = 3 },
    config = { extra = { value = 1 }, immutable = { minvalue = 1 } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "hands", "discard", "joker_slot", "hand_size" },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                number_format(card.ability.extra.value),
            },
        }
    end,
    calculate = function(self, card, context)
        if context.forcetrigger then
            mysterypower(1,2)
        end
        if context.selling_self or context.forcetrigger then
        local funval = pseudorandom(pseudoseed("busterb_funval"), 1, 11)
		local additive = card.ability.extra.value -- pseudorandom(pseudoseed("busterb_add"), 1, card.ability.extra.value)
        if funval == 1 then
		G.hand:change_size(additive)
        SMODS.calculate_effect{card = card, message = "+"..card.ability.extra.value.." Hand Size", colour = G.C.BLACK}
        else
        if funval == 2 then
        G.jokers:change_size(additive)
        SMODS.calculate_effect{card = card, message = "+"..card.ability.extra.value.." Joker Slots", colour = G.C.BLACK}
        else
        if funval == 3 then
        G.consumeables:change_size(additive)
        SMODS.calculate_effect{card = card, message = "+"..card.ability.extra.value.." Consumable Slots", colour = G.C.BLACK}
        else
        if funval == 4 then
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + additive
        ease_hands_played(additive)
        SMODS.calculate_effect{card = card, message = "+"..card.ability.extra.value.." Hands", colour = G.C.BLACK}
        else
        if funval == 5 then
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + additive
        ease_discard(additive)
        SMODS.calculate_effect{card = card, message = "+"..card.ability.extra.value.." Discards", colour = G.C.BLACK}
        else
        if funval == 6 then
        SMODS.change_play_limit(additive)
		SMODS.change_discard_limit(additive)
        SMODS.calculate_effect{card = card, message = "+"..card.ability.extra.value.." Card Selection", colour = G.C.BLACK}
        end
        if funval == 7 then
        change_shop_size(additive)
        SMODS.calculate_effect{card = card, message = "+"..card.ability.extra.value.." Shop Slot", colour = G.C.BLACK}
        end
        if funval == 8 then
		SMODS.change_voucher_limit(additive)
        SMODS.calculate_effect{card = card, message = "+"..card.ability.extra.value.." Booster Slot", colour = G.C.BLACK}
        end
        if funval == 9 then
		SMODS.change_booster_limit(additive)
        SMODS.calculate_effect{card = card, message = "+"..card.ability.extra.value.." Voucher Slot", colour = G.C.BLACK}
        end
        if funval == 10 then
		ease_ante(-additive)
        SMODS.calculate_effect{card = card, message = "-"..card.ability.extra.value.." Ante", colour = G.C.BLACK}
        end
        if funval == 11 then
            mysterypower(1,2)
            change_shop_size(math.random(1,2))
    		SMODS.change_voucher_limit(math.random(0.01,5))
    		SMODS.change_booster_limit(math.random(0.01,5))
	    	ease_ante(-math.random(0.01,5))
        end
    end
    end
    end
    end
end
end
end
}

SMODS.Joker {
    key = "finn",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 2, y = 3 },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "mult", "chips", "asc", "score" },
    config = { extra = { mult = 6, chips = 12, asc = 0.5, score = 25 }, immutable = {  } },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                number_format(card.ability.extra.mult),
                number_format(card.ability.extra.chips),
                number_format(card.ability.extra.asc),
                number_format(card.ability.extra.score)
            }
        }
    end,
    calculate = function(self, card, context)
        local m = card.ability.extra.mult
        local c = card.ability.extra.chips
        local a = card.ability.extra.asc
        local s = card.ability.extra.score
        if (context.individual and context.cardarea == "unscored") or context.forcetrigger then
            return { mult = m, chips = c, asc = a, score = s }
        end
    end
}
SMODS.Joker {
    key = "jake",
    unlocked = true, 
    atlas = "joker_u",
    blueprint_compat = true,
    demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 3, y = 3 },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "hand_size" },
    config = { 
        extra = { value = 0, gain = 1, hand = 1 }, 
        immutable = { req = 5, inc = 2, handmax = 0 } 
    },
    
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                number_format(card.ability.extra.value),
                number_format(card.ability.extra.gain),
                number_format(card.ability.extra.hand),
                number_format(card.ability.immutable.req),
            }
        }
    end,
    calculate = function(self, card, context)
        local additive = card.ability.extra.hand
        if context.forcetrigger then
            G.hand:change_size(additive)
            card.ability.immutable.handmax = card.ability.immutable.handmax + additive
            return {
                message = localize("k_upgrade_ex"),
                colour = G.C.CHIPS,
                card = card
            }
        end
        if context.individual and context.cardarea == G.play then
            card.ability.extra.value = card.ability.extra.value + card.ability.extra.gain 
            if card.ability.extra.value >= card.ability.immutable.req then
                card.ability.extra.value = 0
                card.ability.immutable.req = card.ability.immutable.req * card.ability.immutable.inc 
                card.ability.immutable.handmax = card.ability.immutable.handmax + additive
                G.hand:change_size(additive)
                return {
                    message = localize("k_upgrade_ex"),
                    colour = G.C.CHIPS,
                    card = card
                }
            end
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if card.ability.immutable.handmax > 0 then
            G.hand:change_size(-card.ability.immutable.handmax)
            card.ability.immutable.handmax = 0
        end
    end,
}
SMODS.Joker {
    key = "power",
    atlas = "joker_u",
    blueprint_compat = true,
demicolon_compat = true,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 0, y = 4 },
    config = { extra = { asc = 3 }, immutable = {  } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "asc", "eight", "rank" },
    loc_vars = function(self, info_queue, card)
        return { vars = { number_format(card.ability.extra.asc) } }
    end,
    calculate = function(self, card, context)
        if (context.individual and context.cardarea == G.play and context.other_card:get_id() == 8) or context.forcetrigger then
            return {
                asc = card.ability.extra.asc
            }
        end
    end
}

SMODS.Joker {
    key = "batman",
    atlas = "joker_u",
    blueprint_compat = false,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 1, y = 4 },
    config = { extra = {  }, immutable = {  } },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "hands", "boss_blind" },
    loc_vars = function(self, info_queue, card)
        return { vars = {  } }
    end,
    calculate = function(self, card, context)
        if ((context.before and G.GAME.current_round.hands_left == 1) or context.forcetrigger) and G.GAME.blind.boss then
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            G.GAME.blind:disable()
                            play_sound('timpani')
                            delay(0.4)
                            return true
                        end
                    }))
                    SMODS.calculate_effect({ message = localize('ph_boss_disabled') }, card)
                    return true
                end
            }))

        end
    end
}
SMODS.Joker {
    key = "tenna",
    atlas = "joker_u",
    blueprint_compat = false,
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    pos = { x = 2, y = 4 },
    attributes = { "bustb_s", "bustb_d", "all_bb", "bustj", "passive" },
    config = { extra = { booster_mod = 1}, immutable = {  } },
    loc_vars = function(self, info_queue, card)
        return { vars = { number_format(card.ability.extra.booster_mod) } }
    end,
    calculate = function(self, card, context)
    end,
        add_to_deck = function(self, card, from_debuff)
        G.GAME.modifiers.booster_choice_mod = (G.GAME.modifiers.booster_choice_mod or 0) + card.ability.extra.booster_mod
    end,
        remove_from_deck = function(self, card, from_debuff)
            G.GAME.modifiers.booster_choice_mod = (G.GAME.modifiers.booster_choice_mod or 0) - card.ability.extra.booster_mod
            end

}

SMODS.Joker {
    key = "skeletron",
    atlas = "joker_u",
    pools = { ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = 2,
    cost = 4,
    discovered = true,
    unlocked = true,
    blueprint_compat = true, 
    eternal_compat = true,
    pos = { x = 3, y = 4 },
     attributes = { "bustb_d", "all_bb", "bustj", "boss_blind", "destroy_card", "generation", "spectral" },
    config = { immutable = { boss_size = 5 } },
    loc_vars = function(self, info_queue, center)
    info_queue[#info_queue + 1] = { key = 'e_negative_consumable', set = 'Edition', config = { extra = 1 } }
        info_queue[#info_queue+1] = G.P_CENTERS.c_busterb_slumber
		return { vars = { center.ability.immutable.boss_size } }
	end,
    calculate = function(self, card, context)
    if context.setting_blind and not context.blueprint and context.blind.boss and not card.getting_sliced and not context.retrigger_joker and not context.repetition then
			local eval = function(card)
				return not card.REMOVED and not G.RESET_JIGGLES
			end
			juice_card_until(card, eval, true)
			card.gone = false
			G.GAME.blind.chips = G.GAME.blind.chips * card.ability.immutable.boss_size
			G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
			G.HUD_blind:recalculate()
			G.E_MANAGER:add_event(Event({
				func = function()
					G.E_MANAGER:add_event(Event({
						func = function()
							play_sound("timpani")
							delay(0.4)
							return true
						end,
					}))
					SMODS.calculate_effect({message = "Good luck, Paisano!", colour = G.C.DARK_EDITION}, card)
					return true
				end,
			}))
		end
		if
			((context.end_of_round
			and not context.individual
			and not context.repetition
            and not context.retrigger_joker
			and not context.blueprint
			and G.GAME.blind.boss)
			or context.forcetrigger)
			and not card.gone
		then
			G.E_MANAGER:add_event(Event({
				trigger = "before",
				delay = 0.0,
				func = function()
					SMODS.add_card{key = "c_busterb_slumber", edition = "e_negative"}
					return true
				end,
			}))
			if not SMODS.is_eternal(card) then
				G.E_MANAGER:add_event(Event({
					func = function()
						play_sound("tarot1")
						card.T.r = -0.2
						card:juice_up(0.3, 0.4)
						card.states.drag.is = true
						card.children.center.pinch.x = true
						G.E_MANAGER:add_event(Event({
							trigger = "after",
							delay = 0.3,
							blockable = false,
							func = function()
								G.jokers:remove_card(card)
								card:remove()
								card = nil
								return true
							end,
						}))
						return true
					end,
				}))
			end
			card.gone = true
		end
	end,
}
