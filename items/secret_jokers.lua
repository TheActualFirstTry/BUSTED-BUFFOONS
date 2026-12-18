-- Nostalgic Spinel - Deals X6000 Mult for every scored Queen.
-- Astro - Doubles XChips at the end of the round.
SMODS.Atlas{
    key = "secjkr",
    path = "Eldritch.png",
    px = 71,
    py = 95
}
SMODS.Joker{
    display = {name = "Astro", colour = HEX('00FFFF')},
    key = "astro",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 0 },
    soul_pos = { x = 2, y = 0, new = { x = 1, y = 0 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "scaling"},
    config = {
        extra = {
            select = 1,
            max_uses = 1,
            use_gain = 1 
        },
        immutable = { use_minus = -1 }
    },

    loc_vars = function(self, info_queue, card)
		return { vars = { number_format(card.ability.extra.max_uses), number_format(card.ability.extra.use_gain), number_format(card.ability.extra.select) } }
    end,
    
    calculate = function(self, card, context)
        if (context.individual and context.cardarea == G.play and context.other_card:is_suit("Spades")) or context.forcetrigger then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "max_uses",
                scalar_value = "use_gain",
                scaling_message = {
                message = "Hee hee hee!",
                colour = G.C.BBBLACK,
                text_colour = Spectrallib.echips,
                sound = "busterb_vineboom"
                }})
            end
    end,
    use = function(self, card, area, copier)
        for i, c in pairs(Spectrallib.get_highlighted_cards({G.jokers}, card, 1, card.ability.extra.select)) do
            BustB.flip_joker(c)
        end
            card.ability.extra.max_uses = card.ability.extra.max_uses + card.ability.immutable.use_minus
    end,
    can_use = function(self, card)
        local cards = Spectrallib.get_highlighted_cards({G.jokers}, card, 1, card.ability.extra.select)
        return (#cards > 0 and #cards <= card.ability.extra.select) and card.ability.extra.max_uses > 0
	end,

}
local ThomasYap = {
    "I'm hiding something.",
    "I'm at Arby's, have fun!",
    "Screw you, take this!",
    "I love tall and hunky women, don't tell anyone, here you go.",
    "Duplicare is the GOAT, if you have Cryptid enabled, SPAWN HIM NOWWWWWW!!!",
    "I messed up, NOOOOO!!!",
    "Are you accepting requests? This is all i have...",
    "I hope to rival that one mod in terms of brokenness, it's the mod formerly known as-",
    "Welcome to the boulevard, this is my calling card.",
    "Har har har, har har!",
    "You win a prize!!!",
    "Go Wild!",
    ":D",
    "Circus (Chicken Mix) - Five Nights at Freddy's",
    "{1e308}1e308 Mult",
    "Infinity Mult"
}
SMODS.Joker{
    display = {name = "Thomas", colour = SMODS.Gradients["busterb_Thomasgradient"]},
    key = "thomas",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 1 },
    soul_pos = { x = 2, y = 1, new = { x = 1, y = 1 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "hypermult", "generation", "scaling"},
    config = {
        extra = {
            jokerslot = 1,
            eemult = 1,
            eemult_gain = 0.1,
            gain_gain = 0.1
        },
        immutable = {
        }
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = {key = "c_busterb_mugen", set = "Spectral"}
		return { vars = { 
            number_format(card.ability.extra.eemult),
            number_format(card.ability.extra.eemult_gain),
            number_format(card.ability.extra.gain_gain),
            colours = { SMODS.Gradients["busterb_Thomasgradient"], Spectrallib.emult }
        } }
    end,
    calculate = function(self, card, context)
        if context.card_added and context.card.config.center.key == "j_busterb_spinel" then
            SMODS.calculate_effect({
                    message = "SPINEL??",
                    colour = SMODS.Gradients["busterb_Thomasgradient"],
                    card = card
                })
        end
        if context.end_of_round and context.main_eval or context.forcetrigger then
                SMODS.add_card({ key = "c_busterb_mugen", area = G.consumeables })
                SMODS.calculate_effect({
                    message = ThomasYap[math.random(#ThomasYap)],
                    colour = SMODS.Gradients["busterb_Thomasgradient"],
                    card = card
                })
            end
            if context.using_consumeable then
        if context.consumeable.config.center.key == "c_busterb_mugen" then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "eemult",
                scalar_value = "eemult_gain",
                scaling_message = {
                message = "^^" ..card.ability.extra.eemult.. " Mult",
                colour = Spectrallib.emult
            }
            })
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "eemult_gain",
                scalar_value = "gain_gain",
                scaling_message = {
                message = ThomasYap[math.random(#ThomasYap)],
                colour = SMODS.Gradients["busterb_Thomasgradient"]
            }
            })
            end
        end
        if (context.joker_main or context.forcetrigger) and card.ability.extra.eemult > to_big(1) then 
        return{
            eemult = card.ability.extra.eemult
            }
        end
    end
}
--Art and Code by Camostar34, teehee! Special thanks to FirstTry for letting me be a guest joker in his mod and guiding me with the art direction. 

to_big = to_big or function(x) return x end

SMODS.Joker{
    slib_credits = {art = {"Camostar34"}, code = {"Camostar34"}},
    display = {name = "Samson", colour = G.C.GOLD},
    key = "samsonoc",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = {["all_bb_joker"] = true},
    pos = { x = 0, y = 2 },
    soul_pos = { x = 1, y = 2, new = { x = 2, y = 2 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch","emult", "economy", "enhancements", "seals"},
    config = {
        extra = {
            bonus = 2,
            bank  = 0,
        },
        immutable = {
            slotlimit = 100,
            bonus = 1.2,
            bank = 0
        }
    },



    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_SEALS["Gold"]
        info_queue[#info_queue + 1] = G.P_CENTERS.c_devil
        return {
            vars = {
                number_format(card.ability.extra.bonus),
            }
        }
    end,

    calculate = function(self, card, context)
        if (context.setting_blind or context.forcetrigger) and not context.blueprint then
            SMODS.add_card{key = "c_devil"}
        end
        local bonus = card.ability.extra.bonus
        if context.card_added
           and context.card
           and context.card.config
           and context.card.config.center
           and context.card.config.center.key == "j_smsn_secrectsamson"
        then
            ease_e_dollars(bonus) 
        end
        if (context.individual
           and not context.blueprint
           and (context.cardarea == G.play or context.cardarea == G.hand) 
           and context.other_card
           and (SMODS.has_enhancement(context.other_card, "m_gold")
            or context.other_card.seal == "Gold")) or context.forcetrigger
            then
            ease_e_dollars(bonus) 
            return {
                emult = bonus,
            }
        end
    end,
}-- Spawn Condition for Samson
print("thing")

local function count_mod()
    BustB.Hedera_Check = {}
    for _, c in ipairs(G.playing_cards or {}) do
        local ed = c.edition and c.edition.key
        local seal = c:get_seal()
        local enh = (SMODS.get_enhancements(c))
        if ed then BustB.Hedera_Check[ed] = true end
        if seal then BustB.Hedera_Check[seal] = true end
        for key in pairs(enh) do BustB.Hedera_Check[key] = true end
    end
    local mods = 0
for _, mod in pairs(BustB.Hedera_Check) do
  if mod then mods = mods + 1 end
end
return mods
end


SMODS.Joker{
    display = {name = "Hedera", colour = SMODS.Gradients["busterb_hedera"]},
    key = "hedera",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 3 },
    soul_pos = { x = 2, y = 3, new = { x = 1, y = 3 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "hypermult", "hyperchips", "hand_type", "generation", "spectral"},
    config = {
        extra = {
            cm = 0.33,
        },
        immutable = {

        }
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.c_incantation
        info_queue[#info_queue + 1] = G.P_CENTERS.c_grim
        info_queue[#info_queue + 1] = G.P_CENTERS.c_familiar
        local cnt = count_mod()
		return {
            vars = {
                number_format(((card.ability.extra.cm * cnt) + 1)),
                number_format(card.ability.extra.cm),
            },
        }
    end,
        calculate = function (self, card, context)
        if (context.before and not context.blueprint) or context.forcetrigger then
            local cnt = count_mod()
            local _handname, _played = 'High Card', -1
            for hand_key, hand in pairs(G.GAME.hands) do
                if hand.played > _played then
                    _played = hand.played
                    _handname = hand_key
                end
            end
            local most_played = _handname
            local cm = ((card.ability.extra.cm * cnt) + 1)
             update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3 },
            { handname = most_played, chips = '...', mult = '...', level = '' })
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                play_sound('tarot1')
                G.TAROT_INTERRUPT_PULSE = true
                return true
            end
        }))
        delay(1.3)
        update_hand_text({ delay = 0 }, { chips = '^^'})
        ease_colour(G.C.UI_CHIPS, SMODS.Gradients["busterb_hedera"])
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "^^"..cm,
                scale = 1.2, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_chips').parent,
                cover_colour = G.C.BLACK,
                colour = SMODS.Gradients["busterb_hedera"],
                align = 'cm',
                offset = { x = 0, y = 0.02}
              })
                play_sound('slib_eechips')
                return true
            end
        }))
        delay(1.3)
        update_hand_text({ delay = 0 }, { mult = '^^'})
        ease_colour(G.C.UI_MULT, SMODS.Gradients["busterb_hedera"])
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "^^"..cm,
                scale = 1.2, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_mult').parent,
                cover_colour = G.C.BLACK,
                colour = SMODS.Gradients["busterb_hedera"],
                align = 'cm',
                offset = { x = 0, y = 0.02}
              })
                play_sound('slib_eemult')
                G.TAROT_INTERRUPT_PULSE = nil
                return true
            end
        }))
        delay(1.3)
                        SMODS.upgrade_poker_hands{
                        from = card,
                        parameters = { "chips", "mult"},
                        level_up = false,
                        instant = true,
                        hands = most_played,
                        StatusText = "^^"..cm,
                        func = function (base, hand, param)
                            return to_big(base):arrow(2, cm)
                        end
                    }

            G.E_MANAGER:add_event(Event({
              trigger = "after",
              blockable = false,
              blocking = false,
              delay = 1.2,
              func = function()
                ease_colour(G.C.UI_CHIPS, G.C.BLUE, 1)
                ease_colour(G.C.UI_MULT, G.C.RED, 1)
                return true
              end,
            }))
            update_hand_text({ sound = 'button', volume = 0.7, pitch = 1.1, delay = 0 },
        { mult = 0, chips = 0, handname = '', level = '' })
       end
        if context.end_of_round and context.main_eval or context.forcetrigger then
            local itemtray = {
                "c_familiar",
                "c_grim",
                "c_incantation"
            }
                local g = pseudorandom_element(itemtray, "busterb_hedera")
            SMODS.add_card({key = g, area = G.consumeables, edition = "e_negative", key_append = "busterb_hedera"})
            end
    end,
}
SMODS.Joker{
    display = {name = "Vessel", colour = SMODS.Gradients["busterb_unstable"]},
    key = "vessel",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 4 },
    soul_pos = { x = 2, y = 4, new = { x = 1, y = 4 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "score", "chance"},
    config = { check = nil, extra = { op = 1 }, immutable = { op = 1, blindbad = 1.25 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.immutable.blindbad } }
    end,
    add_to_deck = function(self,card,from_debuff)
        card.ability.check = nil
        if card.ability.check ~= true then
            if BustB.current_mod.config.BustedBuffoons.aura == true then
        		play_sound('busterb_mus',1)
				G.ROOM.jiggle = G.ROOM.jiggle + 35
            end
                change_operator(math.floor(math.abs(card.ability.immutable.op)))
                G.HUD:get_UIE_by_ID('hand_operator_container').children[1].config.colour = G.C.GRANDIOSE
                G.HUD:get_UIE_by_ID('hand_operator_container').children[1]:juice_up(2.5,2.5)
                card.ability.check = true
        end
    end,
    remove_from_deck = function(self,card,from_debuff)
        local op = G.GAME.current_scoring_calculation_key or "multiply"
        local ord = SMODS.Scoring_Calculations[op].order
        local multi = SMODS.Scoring_Calculations["multiply"].order
        if ord > multi then
            if card.ability.check ~= false then
            if BustB.current_mod.config.BustedBuffoons.aura == true then
				G.ROOM.jiggle = G.ROOM.jiggle + 35
            end
                change_operator(-math.floor(math.abs(card.ability.immutable.op)))
                G.HUD:get_UIE_by_ID('hand_operator_container').children[1].config.colour = G.C.RED
                G.HUD:get_UIE_by_ID('hand_operator_container').children[1]:juice_up(2.5,2.5)
                card.ability.check = false
            end
        end
    end,
    calculate = function (self, card, context)
        if ((context.setting_blind and context.main_eval) or context.forcetrigger) and not context.blueprint then
            if BustB.current_mod.config.BustedBuffoons.aura == true then
            G.ROOM.jiggle = G.ROOM.jiggle + 35
            attention_text({
            text = "^^"..tostring(card.ability.immutable.blindbad).." Blind Size",
            scale = 2,
            hold = 5,
            backdrop_colour = G.C.BBBLACK,
            colour = G.C.BLOODRED,
            align = 'cm',
            major = G.ROOM_ATTACH,
            offset = {x = 0, y = -2}
            })
            play_sound("busterb_weird")
            play_sound("slib_forcetrigger", 0.4)
        end
            return { remove_default_message = true, sound = "timpani", volume = 0, message = "", colour = G.C.CLEAR, eeblindsize = card.ability.immutable.blindbad }
        end
end
}
SMODS.Joker{
    display = {name = "Crimbo", colour = SMODS.Gradients["busterb_crimbograd"]},
    key = "crimbo",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 5 },
    soul_pos = { x = 2, y = 5, new = { x = 1, y = 5 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "boss_blind", "passive"},
    config = { extra = {}, immutable = { number = 5 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_negative_consumable', set = 'Edition', config = { extra = 1 } }
        return { vars = { card.ability.immutable.number } }
    end,
    add_to_deck = function(self,card,from_debuff)
        Spectrallib.add_bonus_effect(card, BustB.poll_busted_eff("busterb_busted_effects") )
    end,
    calculate = function (self, card, context)
    if (context.end_of_round and (context.main_eval and (context.beat_boss or context.boss_mythical_beaten))) or context.forcetrigger then
                        Spectrallib.add_bonus_effect(card, BustB.poll_busted_eff("busterb_busted_effects") )
                        if BustB.current_mod.config.BustedBuffoons.aura == true then
                          G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.2,
                           func = function()
                            play_sound("busterb_bang")
                           return true
                       end
                    }))
                    delay(0.4)
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.2,
                           func = function()
                            play_sound("busterb_note")
                            play_sound("busterb_gonerlaugh")
                            G.ROOM.jiggle = G.ROOM.jiggle + 100
                           return true
                       end
                    }))
            G.E_MANAGER:add_event(Event({
						trigger = 'before',
						delay = 0.5 + math.random() * 0.4,
						func = function()
							attention_text({
								text = localize("k_busterb_upgrade"),
								scale = 7.5,
                                hold = 4,
                                backdrop_colour = HEX("3f3f3f"),
								colour = G.C.GRANDIOSE,
								align = 'cm',
								major = card,
								offset = {x = 0, y = 0}
							})
							play_sound('busterb_mus',1, 0.5)
							card:juice_up(1, 0.2)
							G.ROOM.jiggle = G.ROOM.jiggle + 35
							return true
                        end
						}))
                    else
                        SMODS.calculate_effect({ message = localize("k_busterb_upgrade"), text_colour = G.C.GRANDIOSE, colour = G.C.BBBLACK },card)
                    end
    end

--[[                if ((context.using_consumeable and not (context.consumeable.edition or {}).negative) and not context.blueprint) or context.forcetrigger then
                    for i = 1, card.ability.immutable.number do
                    local pool = {}
                    for _,v in ipairs(G.P_CENTER_POOLS.Consumeables) do
                      if not ( v.set == "jen_omegaconsumable" or v.set == "jen_ability" ) then pool[#pool+1] = v.key end
                end
            local random_key = pseudorandom_element(pool, "ruby")
                    if random_key then SMODS.add_card{key = random_key, edition = "e_negative"} end
        end
    end
--]]
end
}

BustB.gr_rarity_map = {
    Common = 'Rare',
    Uncommon = 'Rare',
    cry_cursed = 'cry_exotic',
    crp_abysmal = 'crp_mythic',
    unik_detrimental = 'unik_ancient',
    valk_supercursed = 'valk_exquisite',
    jen_junk = 'Rare',
    jen_omegatranscendent = 'cry_exotic',
    jen_omnipotent = 'cry_exotic',
    jen_transcendent = 'cry_exotic',
    jen_ritualistic = 'cry_exotic',
    jen_miscellaneous = 'Rare',
    bos_transcendent = 'bos_exotic',
    bos_miscellaneous = 'Rare',
    gj_detri = "gj_uniq",
    ocstobal_challengeexclusive = "ocstobal_omega",
    ocstobal_absolute_curse = "ocstobal_beyondexotic",
    ocstobal_cursed = "ocstobal_unique"
}

function BustB.get_gr_consumables()
    if not BustB.gr_consumable_pool then
        BustB.gr_consumable_pool = {}
        for _, v in ipairs(G.P_CENTER_POOLS.Consumeables) do
            if not (v.set == "jen_omegaconsumable" or v.set == "jen_ability") then
                BustB.gr_consumable_pool[#BustB.gr_consumable_pool + 1] = v.key
            end
        end
    end
    return BustB.gr_consumable_pool
end

function BustB.gr_calculate(self, card, context)
    if context.joker_main then
        return {
            echips = card.ability.extra.chipmult,
            emult = card.ability.extra.chipmult,
        }
    end

    if ((SMODS.last_hand_oneshot and context.after) and context.main_eval and not context.blueprint) or context.forcetrigger then
        local roll = pseudorandom(pseudoseed("busterb_grahkon"), 1, 8)
        local grad = SMODS.Gradients["busterb_grahkongradient"]
            if BustB.current_mod.config.BustedBuffoons.aura == true then
                    G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.2,
                       func = function()
                play_sound("busterb_bang", 1, 0.9)
                attention_text({
                       text = tostring(roll),
                       scale = 2,
                       hold = 2,
                       backdrop_colour = grad,
                       align = 'cm',
                       major = card,
                       offset = {x = 0, y = G.CARD_H}
                })
                card:juice_up(0.3,0.5)
                G.ROOM.jiggle = G.ROOM.jiggle + 35
                       return true
                   end
                }))
            else
                SMODS.calculate_effect({ message = tostring(roll), colour = grad },card)
            end
        if roll == 1 and card.area and card.rank then
            local grahkonvm = pseudorandom(pseudoseed("busterb_grahkonvm"), card.ability.immutable.vmin, card.ability.immutable.vmax) / 100
            local left, right = card.area.cards[card.rank - 1], card.area.cards[card.rank + 1]
            if left then
                Spectrallib.manipulate(left, { value = grahkonvm })
                SMODS.calculate_effect({ message = "X" .. grahkonvm, colour = grad }, left)
            end
            if right then
                Spectrallib.manipulate(right, { value = grahkonvm })
                SMODS.calculate_effect({ message = "X" .. grahkonvm, colour = grad }, right)
            end

        elseif roll == 2 then
            local grahkoncm = pseudorandom(pseudoseed("busterb_grahkoncm"), card.ability.immutable.cmmin, card.ability.immutable.cmmax) / 100
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "chipmult",
                scalar_value = "gain",
                scalar_table = { gain = grahkoncm },
                scaling_message = {
                    message = "^" .. (card.ability.extra.chipmult + grahkoncm) .. " Mult",
                    colour = grad
                }
            })

        elseif roll == 3 then
            BustB.tagspawning("busterb_grahkon")

        elseif roll == 4 then
            local jkr = pseudorandom_element(G.jokers.cards, 'busterb_grk')
                    Spectrallib.add_bonus_effect(jkr, BustB.poll_BB_effect_jade("busterb_jade") )
                        G.E_MANAGER:add_event(Event({
						trigger = 'before',
						delay = 0.5 + math.random() * 0.4,
						func = function()
							attention_text({
								text = localize("k_upgrade_ex"),
								scale = 1,
                                hold = 1.5,
                                backdrop_colour = G.C.BLACK,
								colour = G.C.DARK_EDITION,
								align = 'cm',
								major = jkr,
								offset = {x = 0, y = 0}
							})
							play_sound('busterb_mus',1, 0.5)
							jkr:juice_up(1, 0.2)
							G.ROOM.jiggle = G.ROOM.jiggle + 20
							return true
                        end
					}))
        elseif roll == 5 then
            local random_key = pseudorandom_element(BustB.get_gr_consumables(), "ruby")
            if random_key then
                SMODS.add_card({ key = random_key, edition = 'e_negative', area = G.consumeables })
            end

        elseif roll == 6 then
            local _, key = pseudorandom_element(SMODS.Rarities, "cogito")
            key = BustB.gr_rarity_map[key] or key
            SMODS.add_card({ set = "Joker", rarity = key, edition = 'e_negative', area = G.jokers })

        elseif roll == 7 then
            G.jokers:change_size(math.min(100, card.ability.extra.slots))

        elseif roll == 8 then
            G.consumeables:change_size(math.min(100, card.ability.extra.slots))
        end
    end
end


--Mayhem Failsafe

if not next(SMODS.find_mod("mayhem")) then

SMODS.Atlas {
  key = "Grahkon",
  path =  "Grahkon.png",
  px = 71,
  py = 95,
  atlas_table = 'ANIMATION_ATLAS',
  frames = 20,
  fps = 20,
}
SMODS.Atlas {
  key = "Gr",
  path =  "Grahkon2.png",
  px = 71,
  py = 95,
  atlas_table = 'ASSET_ATLAS',
}
SMODS.Joker{
    display = {name = "Grahkon", colour = G.C.GRAHKON},
    key = "grahkon",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    atlas = "Grahkon",
    pos = { x = 0, y = 0 },
    soul_atlas = "Gr",
    soul_pos = { x = 1, y = 0, extra = { x = 0, y = 0 } },
    soul_extra_atlas = "busterb_Gr",
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "emult", "echips", "generation", "consumeables", "value_manip", "chance", "tag", "joker_slot"},
    config = { extra = { slots = 2, chipmult = 2, }, immutable = { vmin = 10, vmax = 1000, cmmin = 10, cmmax = 1000, vm = 2 } },
    loc_vars = function(self, info_queue, card)
            local grahkonvm = (pseudorandom(pseudoseed("busterb_grahkonvm"), card.ability.immutable.vmin, card.ability.immutable.vmax) / 100)
--        info_queue[#info_queue+1] = {key = "grahkon_list", set = "Other"}
        return { vars = { number_format(card.ability.extra.chipmult), grahkonvm, number_format(card.ability.extra.slots) } }
    end,
    calculate = BustB.gr_calculate
}

else

SMODS.Joker{
    display = {name = "Grahkon", colour = G.C.GRAHKON},
    key = "grahkon",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    atlas = "secjkr",
    pos = { x = 0, y = 6 },
    soul_pos = { x = 1, y = 6, extra = { x = 2, y = 6 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "emult", "echips", "generation", "consumeables", "value_manip", "chance", "tag", "joker_slot"},
    config = { extra = { slots = 2, chipmult = 2, }, immutable = { vmin = 10, vmax = 1000, cmmin = 10, cmmax = 1000, vm = 2 } },
    loc_vars = function(self, info_queue, card)
            local grahkonvm = (pseudorandom(pseudoseed("busterb_grahkonvm"), card.ability.immutable.vmin, card.ability.immutable.vmax) / 100)
--        info_queue[#info_queue+1] = {key = "grahkon_list", set = "Other"}
        return { vars = { number_format(card.ability.extra.chipmult), grahkonvm, number_format(card.ability.extra.slots) } }
    end,
    calculate = BustB.gr_calculate
}

end

SMODS.Joker{
    display = {name = "Hawaii", colour = G.C.GRANDIOSE},
    key = "hawaii",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 7 },
    soul_pos = { x = 2, y = 7, new = { x = 1, y = 7 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "face", "king", "queen", "rank", "boss_blind", "generation", "hands", "blindsize", "economy", "xmult"},
    config = { extra = { dollars = 10, select_mod = 1 }, immutable = { number = 2, reduce = 0.5, discards = 23, discards_remaining = 23 } },
    loc_vars = function(self, info_queue, card)
        local tribvalue = 0
            if G.deck then
               for _, c in ipairs(G.playing_cards or {}) do
                    if c:is_face() then tribvalue = tribvalue + 1 end
            end else tribvalue = 0
        end
        info_queue[#info_queue+1] = G.P_CENTERS.j_perkeo
        return { vars = { 
        card.ability.immutable.number, 
        card.ability.immutable.discards, 
        card.ability.immutable.discards_remaining, 
        " ", 
        number_format(card.ability.extra.select_mod), 
        number_format(card.ability.extra.dollars), 
        number_format(tribvalue or 0) } }
    end,
    calculate = function (self, card, context)
        -- Perkeo's Spirit
        if context.ending_shop and not context.blueprint then
            SMODS.add_card{key="j_perkeo",edition="e_negative"}
            SMODS.calculate_effect({message = localize("k_busterb_added"), colour = G.C.GREEN},card)
        end
        -- Triboulet's Wits
        if context.individual and context.cardarea == G.play and context.other_card:is_face() then
            local tribvalue = 0
                for _, c in ipairs(G.playing_cards or {}) do
                    if c:is_face() then tribvalue = tribvalue + 1 end
            end
            if tribvalue > 0 then
            SMODS.calculate_effect({message = tostring(tribvalue).." "..localize("k_busterb_triboulet").." = ^"..tostring(tribvalue).." Mult", colour = G.C.BLUE},card)
            return {
                emult = tribvalue
            }
        end
        end
        -- Canio's Madness
        if context.individual and context.cardarea == 'unscored' then
            local tribvalue = 0
                for _, c in ipairs(G.playing_cards or {}) do
                    if c:is_face() then tribvalue = tribvalue + 1 end
        end
        if tribvalue > 0 then
        SMODS.calculate_effect({message = "$X"..tostring(tribvalue), colour = G.C.UI.TEXT_INACTIVE},card)
        ease_x_dollars(tribvalue)
        end
        end
        -- Yorick's Truth
        if context.discard and not context.blueprint then
            if card.ability.immutable.discards_remaining <= 1 then
                card.ability.immutable.discards_remaining = card.ability.immutable.discards
                -- See note about SMODS Scaling Manipulation on the wiki
                SMODS.change_play_limit(card.ability.extra.select_mod)
        		SMODS.change_discard_limit(card.ability.extra.select_mod)
                return {
                    message = "+" .. card.ability.extra.select_mod .." ".. localize("k_busterb_csl"),
                    colour = G.C.FILTER,
                }
            else
                card.ability.immutable.discards_remaining = card.ability.immutable.discards_remaining - 1
                return nil, true -- This is for Joker retrigger purposes
            end
        end
        -- Chciot's Will
        if context.setting_blind and context.main_eval and G.GAME.blind.boss and not context.blueprint then
            G.E_MANAGER:add_event(Event({
                    func = function()
                        G.GAME.blind.chips = G.GAME.blind.chips * card.ability.immutable.reduce
                        SMODS.calculate_effect({message = localize("k_busterb_chicot"), colour = G.C.RED},card)
                        G.hand_text_area.blind_chips:juice_up()
                        play_sound('tarot1')
                        return true
                    end
                }))
        end
end
}

SMODS.Joker{
    display = {name = "SMG9000", colour = SMODS.Gradients["busterb_virusgrad"]},
    key = "smg",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 8 },
    soul_pos = { x = 2, y = 8, new = { x = 1, y = 8 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "chance", "echips", "editions", "passive"},
    config = { val = 1, immutable = { odds = 2 } },
    loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.e_busterb_virus
    local count = 0
        if G.I and G.I.CARD then
            for _, c in ipairs(G.I.CARD) do
                if c.area and c.edition and c.edition.key == "e_busterb_virus" then
                    count = count + 1
                end
            end
        end
        local infect, not_infect = SMODS.get_probability_vars(card, 1, card.ability.immutable.odds, 'busterb_infection', nil, true)
        return { vars = { card.ability.val, count * card.ability.val, infect, not_infect }  }
    end,
    calculate = function (self, card, context)
            if context.modify_scoring_hand and not context.blueprint then
                if context.other_card.edition and context.other_card.edition.key == "e_busterb_virus" then
                    return {
                        add_to_hand = true,
                    }
                end
            end
        if context.press_play then
            for k,v in ipairs(G.hand.cards) do
                if not v.edition then
                    if SMODS.pseudorandom_probability(card, 'busterb_infection', 1, card.ability.immutable.odds, 'busterb_infection', true) then
                        G.E_MANAGER:add_event(Event({
                        func = function()
                        v:set_edition("e_busterb_virus",nil,true)
                        SMODS.calculate_effect({message = localize("busterb_virus"), colour = G.C.BBBLACK, text_colour = G.C.VIRUS},v)
                        return true
                        end,
                        }))
                    end
            end
        end
    end
            if context.end_of_round and context.main_eval then
            for k,v in ipairs(G.jokers.cards) do
                if not v.edition then
                    if SMODS.pseudorandom_probability(card, 'busterb_infection', 1, card.ability.immutable.odds, 'busterb_infection', true) then
                        G.E_MANAGER:add_event(Event({
                        func = function()
                        v:set_edition("e_busterb_virus",nil,true)
                        SMODS.calculate_effect({message = localize("busterb_virus"), colour = G.C.BBBLACK, text_colour = G.C.VIRUS, card = v})
                        return true
                        end,
                        }))
                    end
            end
        end
    end
        		if
			context.other_joker
			and context.other_joker.edition
			and context.other_joker.edition.key == "e_busterb_virus"
			and card ~= context.other_joker
		then
			if not Talisman.config_file.disable_anims then
				G.E_MANAGER:add_event(Event({
					func = function()
						context.other_joker:juice_up(0.5, 0.5)
						return true
					end,
				}))
			end
            local count = 0
            for _, c in ipairs(G.I.CARD) do
                if c.area and c.edition and c.edition.key == "e_busterb_virus" then
                    count = count + 1
                end
            end
            if count > 0 then
                return {
                    echips = lenient_bignum(count * card.ability.val), card = context.other_card
                }
            end
		end
		if context.individual and context.cardarea == G.play then
			if context.other_card.edition and context.other_card.edition.key == "e_busterb_virus" then
            local count = 0
            for _, c in ipairs(G.I.CARD) do
                if c.area and c.edition and c.edition.key == "e_busterb_virus" then
                    count = count + 1
                end
            end
            if count > 0 then
                return {
                    echips = lenient_bignum(count * card.ability.val), card = card
                }
            end
		end
    end
		if
			context.individual
			and context.cardarea == G.hand
			and context.other_card.edition
			and context.other_card.edition.key == "e_busterb_virus"
			and not context.end_of_round
		then
			if context.other_card.debuff then
				return {
					message = localize("k_debuffed"),
					colour = G.C.RED,
					card = card,
				}
			else
            local count = 0
            for _, c in ipairs(G.I.CARD) do
                if c.area and c.edition and c.edition.key == "e_busterb_virus" then
                    count = count + 1
                end
            end
            if count > 0 then
                return {
                    echips = lenient_bignum(count * card.ability.val), card = card
                }
            end
        end
	end
		if context.forcetrigger then
		local count = 0
            for _, c in ipairs(G.I.CARD) do
                if c.area and c.edition and c.edition.key == "e_busterb_virus" then
                    count = count + 1
                end
            end
            if count > 0 then
                return {
                    echips = lenient_bignum(count * card.ability.val), card = card
                }
            end
		end
    end
}

SMODS.Joker{
    display = {name = "Crystal", colour = G.C.BLUE},
    key = "crystal",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 9 },
    soul_pos = { x = 2, y = 9, new = { x = 1, y = 9 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "retrigger"},
    config = { extra = {  }, immutable = {  } },
    loc_vars = function(self, info_queue, card)
        return { vars = { G.jokers and #G.jokers.cards or 1 } }
    end,
    calculate = function (self, card, context)
        		if
			context.retrigger_joker_check
			and not context.retrigger_joker
			and not (context.other_card.ability and context.other_card.ability.key == "j_busterb_crystal")
		then
				return {
					message = localize("k_again_ex"),
					repetitions = #G.jokers.cards,
                    colour = G.C.BLUE,
					card = card,
				}
		end

end
}
SMODS.Joker{
    display = {name = "Sappy", colour = G.C.FILTER},
    key = "sappy",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 10 },
    soul_pos = { x = 2, y = 10, new = { x = 1, y = 10 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "emult", "modify_card", "discard"},
    config = { extra = { emult = 1 }, immutable = {  } },
    loc_vars = function(self, info_queue, card)
        return { vars = { number_format(card.ability.extra.emult) } }
    end,
    calculate = function (self, card, context)
      if context.pre_discard then
         local carddraw = 0
         for i, c in ipairs(context.full_hand) do
            if c and not c.config.sappy_discard then
			c.config.sappy_discard = true
		end
            G.E_MANAGER:add_event(Event({
                func = function()
                   c:juice_up(0.5, 0.5)
                   card:juice_up(0.5, 0.5)

                   return true
                end
            }))

        c.ability.slib_perma_e_mult = (c.ability.slib_perma_e_mult or 1) + card.ability.extra.emult
        SMODS.calculate_effect({card = c, message = "^"..c.ability.slib_perma_e_mult+card.ability.extra.emult.." Mult", exp_asc = card.ability.extra.emult, colour = Spectrallib.emult })
        end
        end
      if context.discard then
        local c = context.other_card
          G.E_MANAGER:add_event(Event({
              blocking = false,
              func = function()
                  if G.STATE ~= G.STATES.SELECTING_HAND then return false end
                  G.E_MANAGER:add_event(Event({
                      func = function()
                        if c.config.sappy_discard then
                          draw_card(G.discard, G.hand, 0, 'down', nil, c, 0.07)
                          c.config.sappy_discard = nil
                        end
                          return true
                      end
                  }))

                  return true
              end
          }))
      end
   end
}

SMODS.Joker{
    display = {name = "Revo", colour = G.C.WHITE},
    key = "revo",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 11 },
    soul_pos = { x = 2, y = 11, new = { x = 1, y = 11 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    demicolon_compat = true,
    eternal_compat = true,
    config = { extra = {  }, immutable = {  } },
    attributes = { "eldritch", "bustj", "all_bb", "generation", "bootleg"},
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.c_busterb_print
        return { vars = {  } }
    end,
    add_to_deck = function(self, card, from_debuff)
    SMODS.add_card{key="c_busterb_print"}
    end,
    calculate = function (self, card, context)
        if ( ( context.using_consumeable and context.consumeable.config.center_key == "c_busterb_print" ) and not context.blueprint and not context.retrigger_joker ) or context.forcetrigger then
            SMODS.add_card{key="c_busterb_print"}
            local nano = pseudorandom(pseudoseed("busterb_nano"), 1, 5)
            if nano == 1 then
            for i = 1, 1 do
            local card = SMODS.add_card{set = "Playing Card"}
            local edition = SMODS.poll_edition({guaranteed = true, key = "busterb_package"})
            local enhancement_type = pseudorandom_element({"Enhanced","Enhanced","Enhanced","Joker","Consumeables","Voucher","Booster"}, pseudoseed("package"))
            local enhancement = pseudorandom_element(G.P_CENTER_POOLS[enhancement_type], pseudoseed("package")).key
            while G.P_CENTERS[enhancement].no_doe or G.GAME.banned_keys[enhancement] or (enhancement_type == "Joker" and SMODS.Rarities[G.P_CENTERS[enhancement].rarity]
                and (
                    SMODS.Rarities[G.P_CENTERS[enhancement].rarity].get_weight
                    or (SMODS.Rarities[G.P_CENTERS[enhancement].rarity].default_weight and SMODS.Rarities[G.P_CENTERS[enhancement].rarity].default_weight > 0)
                )) do
                enhancement = pseudorandom_element(G.P_CENTER_POOLS[enhancement_type], pseudoseed("package")).key
            end
            local seal = SMODS.poll_seal{guaranteed = true, key = "package"}
            card:set_edition(edition)
            card:set_ability(G.P_CENTERS[enhancement])
            card:set_seal(seal)
        end
        end
        if nano == 2 then
            SMODS.add_card{set="Joker",area=G.jokers}
        end 
        if nano == 3 then
            SMODS.add_card{set="Consumeables",area=G.consumeables}
        end
        if nano == 4 then
            SMODS.add_card({set="Booster",area=G.consumeables})
        end
        if nano == 5 then
            SMODS.add_card{set="Voucher",area=G.consumeables}
        end
    end
end
}

SMODS.Joker{
    display = {name = "Aikoyori", colour = HEX('d868a0')},
    key = "aikoyori",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 12 },
    soul_pos = { x = 2, y = 12, new = { x = 1, y = 12 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    demicolon_compat = true,
    eternal_compat = false,
    attributes = { "eldritch", "bustj", "all_bb", "emult", "generation"},
    config = { extra = { emult = 2 }, immutable = {  } },
    loc_vars = function(self, info_queue, card)
        return { vars = { number_format(card.ability.extra.emult) } }
    end,
    calculate = function (self, card, context)
        if context.setting_blind or context.forcetrigger then
            if (#SMODS.find_card("j_busterb_aikoyori") + (G.GAME.aiko_buffer or 0) < 32) or G.GAME.modifiers.entr_gfb then
                G.GAME.aiko_buffer = (G.GAME.aiko_buffer or 0) + 1
                G.E_MANAGER:add_event(Event{
                    func = function()
                        local card2 = copy_card(card)
                        card.area:emplace(card2)
                        card2:add_to_deck()
                        G.GAME.aiko_buffer = 0
                        return true
                    end
                })
            end
        end
        if context.joker_main or context.forcetrigger then
            return { emult = card.ability.extra.emult, colour = Spectrallib.emult }
        end
    end,
        add_to_deck = function(self, card, from_debuff)
            G.jokers:change_size(1)
    end,
        remove_from_deck = function(self, card, from_debuff)
            G.jokers:change_size(-1)
    end,

}


SMODS.Joker{
    display = { name = "Kori Singularis", colour = SMODS.Gradients["busterb_bigbang"]},
    key = "kori",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 13 },
    soul_pos = { x = 2, y = 13, new = { x = 1, y = 13 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = false,
    attributes = { "eldritch", "bustj", "all_bb", "planet", "asc_power", "echips", "emult", "hand_type", "hand_level", "space", "tarot", "spectral" },
    config = { extra = { pkr = 1, pkrup = 0.1 }, immutable = { switch = "nebular" } },
  loc_vars = function(self, info_queue, card)
        local main_end = nil
        if card.area and (card.area == G.jokers) then
            local booltrue = card.ability.immutable.switch == "nebular"
            main_end = {
                {
                    n = G.UIT.C,
                    config = { align = "bm", minh = 0.4 },
                    nodes = {
                        {
                            n = G.UIT.C,
                            config = { ref_table = card, align = "m", colour = booltrue and G.C.SECONDARY_SET.Planet or G.C.GOLD, r = 0.05, padding = 0.06 },
                            nodes = {
                                { n = G.UIT.T, config = { text = ' ' .. localize(booltrue and 'k_busterb_kori_n' or 'k_busterb_kori_s') .. ' ', colour = booltrue and G.C.WHITE or G.C.WHITE, scale = 0.32 * 0.9 } },
                            }
                        }
                    }
                }
            }
        end
        info_queue[#info_queue + 1] = G.P_CENTERS.c_busterb_interloper
        info_queue[#info_queue + 1] = G.P_CENTERS.c_busterb_splendor
        info_queue[#info_queue + 1] = G.P_CENTERS.c_busterb_eden
        info_queue[#info_queue + 1] = G.P_CENTERS.c_busterb_supernova
        info_queue[#info_queue + 1] = G.P_CENTERS.c_black_hole
        return { main_end = main_end, vars = { card.ability.extra.pkr,card.ability.extra.pkrup } }
    end,
    use = function(self, card, area, copier)
        if card.ability.immutable.switch == "nebular" then
            card.ability.immutable.switch = "solar"
        SMODS.add_card{key="c_busterb_interloper",edition = "e_negative"}
        SMODS.add_card{key="c_busterb_eden",edition = "e_negative"}
        elseif card.ability.immutable.switch == "solar" then
            card.ability.immutable.switch = "nebular"
        SMODS.add_card{key="c_busterb_splendor",edition = "e_negative"}
        SMODS.add_card{key="c_busterb_supernova",edition = "e_negative"}
        end
    end,
    can_use = function(self, card)
        return true
	end,
  calculate = function(self, card, context)
    if context.using_consumeable and context.consumeable.config.center.key == "c_black_hole" then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "pkr",
                scalar_value = "pkrup",
                scaling_message = {
                message = "+"..(card.ability.extra.pkr+card.ability.extra.pkrup),
                colour = G.C.BBBLACK,
                text_colour = SMODS.Gradients["busterb_bigbang"]
            }})
    end
    if context.individual and context.cardarea == G.play then
        if SMODS.has_enhancement(context.other_card, "m_busterb_solar") and context.other_card:get_seal() == "busterb_sun" then
            if (G.GAME.hands[context.scoring_name].AscensionPower + G.GAME.asc_power_hand) > 1 then
            return { echips = ((G.GAME.hands[context.scoring_name].AscensionPower + G.GAME.asc_power_hand)) }
            end
        end
        if SMODS.has_enhancement(context.other_card, "m_busterb_nebular") and context.other_card:get_seal() == "busterb_galaxy" then
            if G.GAME.hands[context.scoring_name].level > 1 then
            return { emult = ((G.GAME.hands[context.scoring_name].level)) }
            end
        end
    end
if to_big(card.ability.extra.pkr) > 1 then
    if context.forcetrigger then
                    update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3 },
            { handname = most_played, chips = '...', mult = '...', level = '' })
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                play_sound('tarot1')
                G.TAROT_INTERRUPT_PULSE = true
                return true
            end
        }))
        delay(1.3)
        update_hand_text({ delay = 0 }, { chips = '^^'})
        ease_colour(G.C.UI_CHIPS, SMODS.Gradients["busterb_bigbang"])
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "^^"..card.ability.extra.pkr,
                scale = 1.2, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_chips').parent,
                cover_colour = G.C.BBBLACK,
                colour = SMODS.Gradients["busterb_bigbang"],
                align = 'cm',
                offset = { x = 0, y = 0.02}
              })
                play_sound('slib_eechips')
                return true
            end
        }))
        delay(1.3)
        update_hand_text({ delay = 0 }, { mult = '^^'})
        ease_colour(G.C.UI_MULT, SMODS.Gradients["busterb_bigbang"])
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "^^"..card.ability.extra.pkr,
                scale = 1.2, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_mult').parent,
                cover_colour = G.C.BBBLACK,
                colour = SMODS.Gradients["busterb_bigbang"],
                align = 'cm',
                offset = { x = 0, y = 0.02}
              })
                play_sound('slib_eemult')
                G.TAROT_INTERRUPT_PULSE = nil
                return true
            end
        }))
        delay(1.3)
                        SMODS.upgrade_poker_hands{
                        from = card,
                        parameters = { "chips", "mult"},
                        level_up = false,
                        instant = true,
                        StatusText = "^^"..card.ability.extra.pkr,
                        func = function (base, hand, param)
                            return to_big(base):arrow(2, card.ability.extra.pkr)
                        end
                    }

            G.E_MANAGER:add_event(Event({
              trigger = "after",
              blockable = false,
              blocking = false,
              delay = 1.2,
              func = function()
                ease_colour(G.C.UI_CHIPS, G.C.BLUE, 1)
                ease_colour(G.C.UI_MULT, G.C.RED, 1)
                return true
              end,
            }))
            update_hand_text({ sound = 'button', volume = 0.7, pitch = 1.1, delay = 0 },
        { mult = 0, chips = 0, handname = '', level = '' })

    end
if context.press_play then
    local has_nebular = false
    local has_solar = false
    for _, card in ipairs(G.hand.highlighted) do
        if SMODS.has_enhancement(card, "m_busterb_nebular") and card:get_seal() == "busterb_galaxy" then
            has_nebular = true
        elseif SMODS.has_enhancement(card, "m_busterb_solar") and card:get_seal() == "busterb_sun" then
            has_solar = true
        end
        if has_nebular and has_solar then
            break
        end
    end

    if has_nebular and has_solar then
            update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3 },
            { handname = most_played, chips = '...', mult = '...', level = '' })
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                play_sound('tarot1')
                G.TAROT_INTERRUPT_PULSE = true
                return true
            end
        }))
        delay(1.3)
        update_hand_text({ delay = 0 }, { chips = '^^'})
        ease_colour(G.C.UI_CHIPS, SMODS.Gradients["busterb_bigbang"])
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "^^"..card.ability.extra.pkr,
                scale = 1.2, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_chips').parent,
                cover_colour = G.C.BBBLACK,
                colour = SMODS.Gradients["busterb_bigbang"],
                align = 'cm',
                offset = { x = 0, y = 0.02}
              })
                play_sound('slib_eechips')
                return true
            end
        }))
        delay(1.3)
        update_hand_text({ delay = 0 }, { mult = '^^'})
        ease_colour(G.C.UI_MULT, SMODS.Gradients["busterb_bigbang"])
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "^^"..card.ability.extra.pkr,
                scale = 1.2, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_mult').parent,
                cover_colour = G.C.BBBLACK,
                colour = SMODS.Gradients["busterb_bigbang"],
                align = 'cm',
                offset = { x = 0, y = 0.02}
              })
                play_sound('slib_eemult')
                G.TAROT_INTERRUPT_PULSE = nil
                return true
            end
        }))
        delay(1.3)
                        SMODS.upgrade_poker_hands{
                        from = card,
                        parameters = { "chips", "mult"},
                        level_up = false,
                        instant = true,
                        StatusText = "^^"..card.ability.extra.pkr,
                        func = function (base, hand, param)
                            return to_big(base):arrow(2, card.ability.extra.pkr)
                        end
                    }

            G.E_MANAGER:add_event(Event({
              trigger = "after",
              blockable = false,
              blocking = false,
              delay = 1.2,
              func = function()
                ease_colour(G.C.UI_CHIPS, G.C.BLUE, 1)
                ease_colour(G.C.UI_MULT, G.C.RED, 1)
                return true
              end,
            }))
            update_hand_text({ sound = 'button', volume = 0.7, pitch = 1.1, delay = 0 },
        { mult = 0, chips = 0, handname = '', level = '' })
        end
    end
end
end
}

SMODS.Joker{
    display = {name = "Theia", colour = SMODS.Gradients["busterb_GoldenFreddyGradient"]},
    key = "theia",
    atlas = "secjkr",
    rarity = "busterb_Eldritch",
    pools = { ["all_bb_joker"] = true},
    pos = { x = 0, y = 14 },
    soul_pos = { x = 2, y = 14, new = { x = 1, y = 14 } },
    cost = 1e50,
    discovered = true,
    unlocked = true,
    blueprint_compat = false,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "eldritch", "bustj", "all_bb", "passive", "asc", "xasc", "scaling"},
    config = { extra = { asc = 1, x_asc = 1, stack = 2, stack_mod = 1, stack_re = 1 }, immutable = { final_stack = 1 } },
  loc_vars = function(self, info_queue, card)
    return {vars = {number_format(card.ability.extra.asc), number_format(card.ability.extra.x_asc), number_format(card.ability.extra.stack), number_format(card.ability.extra.stack_mod), G.play and #G.play.cards or 0, " "}}
  end,
        add_to_deck = function(self, card, from_debuff)
        SMODS.change_play_limit(1e100)
		SMODS.change_discard_limit(1e100)
    end,
        remove_from_deck = function(self, card, from_debuff)
        SMODS.change_play_limit(-1e100)
		SMODS.change_discard_limit(-1e100)
    end,
  calculate = function(self, card, context)
        if context.modify_scoring_hand and not context.blueprint then
            return {
                add_to_hand = true
            }
        end
        if context.before and not context.blueprint then
    local last_card = context.scoring_hand[#context.scoring_hand]
    for _, played_card in ipairs(context.scoring_hand) do
        card.ability.extra.stack = card.ability.extra.stack * 2
        local total_asc = card.ability.extra.stack * card.ability.extra.x_asc
        if played_card == last_card then
            if BustB.current_mod.config.BustedBuffoons.aura == true then
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.5 + math.random() * 0.4,
                func = function()
                    attention_text({
                        text = "[ ]",
                        scale = 5,
                        hold = 1.5,
                        backdrop_colour = G.C.BLACK,
                        colour = SMODS.Gradients["busterb_GoldenFreddyGradient"],
                        align = 'cm',
                        major = played_card,
                        offset = { x = 0, y = 0 }
                    })
                    play_sound('busterb_gigapunch', 1, 0.5)
                    played_card:juice_up(1, 0.2)
                    G.ROOM.jiggle = G.ROOM.jiggle + 35
                    return true
                end
            }))
        else 
            SMODS.calculate_effect({
                asc = card.ability.extra.asc,
                message = "X" .. total_asc .. " Asc",
                colour = G.C.BLACK,
                text_colour = SMODS.Gradients["busterb_GoldenFreddyGradient"]
            }, played_card)
            
        end
--            SMODS.calculate_effect({ x_asc = total_asc, card = played_card })
        else
            SMODS.calculate_effect({
                asc = card.ability.extra.asc,
                message = "X" .. total_asc .. " Asc",
                colour = G.C.BLACK,
                text_colour = SMODS.Gradients["busterb_GoldenFreddyGradient"]
            }, played_card)
        end
    end
end


if context.joker_main or context.forcetrigger then
        local total_asc = card.ability.extra.stack * card.ability.extra.x_asc
                if total_asc > 0 then
            if BustB.current_mod.config.BustedBuffoons.aura == true then
                    G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.2,
                       func = function()
                play_sound("busterb_bang", 1, 0.9)
                attention_text({
                       text = "X"..tostring(total_asc).. " Asc",
                       scale = 2,
                       hold = 2,
                       backdrop_colour = G.C.BBBLACK,
                       colour = SMODS.Gradients["busterb_GoldenFreddyGradient"],
                       align = 'cm',
                       major = card,
                       offset = {x = 0, y = G.CARD_H}
                })
                card:juice_up(0.3,0.5)
                G.ROOM.jiggle = G.ROOM.jiggle + 35
                       return true
                   end
                }))
            SMODS.calculate_effect ({ asc = ((G.play and G.play.cards and #G.play.cards) or card.ability.extra.asc), remove_default_message = true, colour = G.C.CLEAR, text_colour = G.C.CLEAR },card)
        return { x_asc = total_asc, remove_default_message = true, colour = G.C.CLEAR, text_colour = G.C.CLEAR, card = card }
        else
        return { x_asc = total_asc, remove_default_message = true, colour = G.C.CLEAR, text_colour = G.C.CLEAR, card = card }
        end
    end
end

if context.after then
            card.ability.extra.stack = card.ability.extra.stack_re
            return {
                message = "Reset",
                colour = G.C.BLACK,
                text_colour = SMODS.Gradients["busterb_GoldenFreddyGradient"],
                card = card
            }
        end
                if context.setting_blind and context.main_eval and not context.blueprint and G.GAME.blind.boss then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "stack_re",
                scalar_value = "stack_mod",
                scaling_message = {
                message = "+" .. card.ability.extra.stack_mod .. " Power!",
                colour = G.C.BLACK,
                text_colour = SMODS.Gradients["busterb_GoldenFreddyGradient"]
            }})
            card.ability.extra.stack = card.ability.extra.stack_re
        end
--        if context.joker_main then
--            return { exp_asc = #G.play.cards}
--        end
end
  
}

--Unused Calcs
--[[        if context.scaling_card and context.scalar > 0 then
            local new_scale = context.scalar
            card.ability.extra.vmod = card.ability.extra.vmod + new_scale
        return{ message = "+".. card.ability.extra.vmod, colour = HEX("BC1006"), card = card }
    end
    if (context.end_of_round and context.main_eval) or context.forcetrigger then
        for i, joker in ipairs(G.jokers.cards) do
            if joker.config.center.key ~= "j_busterb_notmario" then
                Spectrallib.manipulate(joker, { value = card.ability.extra.vmod, type = "+" })
                SMODS.calculate_effect({message = "+" ..card.ability.extra.vmod, colour = HEX("BC1006"), card = joker})
            end
        end
    end
--]]
--[[
        if context.mod_probability and not context.blueprint then
            return {
                numerator = context.denominator / 2
            }
        end
        if context.pseudorandom_result and context.result then
        SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "emult",
                scalar_table = {val = context.numerator},
                scalar_value = "val"
            })
        end
        if context.joker_main then
            return { emult = card.ability.extra.emult}
        end
]]
