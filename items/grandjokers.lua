SMODS.Atlas{
    key = "a_g",
    path = "Grandiose.png",
    px = 71,
    py = 95
}

local IGORTalk = {
    'Stay the fuck away from me...',
    'I need to get her out the picture.',
    "I don't know what's harder, letting go or just being okay with it.",
    "I don't love you anymore...",
    "Don't leave, it's my fault!",
    "He's coming!",
    "Are we still friends?",
    "Exactly what you run from, you end up chasing.",
    "I can't even buy a home in private...",
    "Take that mask off and tell 'em the truth let's talk about it"
}
SMODS.Joker {
    key = "igor",
    atlas = "a_g",
    pos = { x = 0, y = 0 },
    soul_pos = { x = 2, y = 0, new = { x = 1, y = 0 } },
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    attributes = { "all_bb", "bustj","hypermult", "enhancements", "face", "scaling", "modify_card" },
    rarity = "busterb_Grandiose",
    cost = 500,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    unlocked = true,
    discovered = true,
    config = {
        extra ={
            em = 1,
            emtotal = 1
        }
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_busterb_crystallized
        return { vars = { number_format(card.ability.extra.em), number_format(card.ability.extra.emtotal), colours = {HEX('f7b4c6'), Spectrallib.emult}} }
    end,
    calculate = function(self, card, context)
        if context.before then
            local faces = 0
            for _, scored_card in ipairs(context.scoring_hand) do
                if scored_card:is_face() then
                faces = faces + 1
                scored_card:set_ability('m_busterb_crystallized', nil, true)
                G.E_MANAGER:add_event(Event({
                        func = function()
                            scored_card:juice_up()
                            return true
                        end
                    }))                    
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "emtotal",
                scalar_value = "em",
                scaling_message = {
                message = "^" ..card.ability.extra.emtotal.. " Mult",
                colour = Spectrallib.emult
}
            })
            end
        end
if faces > 0 then
                return {
                    message = IGORTalk[math.random(#IGORTalk)],
                    colour = HEX('f7b4c6')
                }
            end
        end
        if (context.joker_main or context.forcetrigger) and card.ability.extra.emtotal > to_big(1) then
                SMODS.calculate_effect ({
                    emult = card.ability.extra.emtotal,
                    colour = Spectrallib.emult,
                    card = card
                })
    end
end
}
SMODS.Joker{
    key = "asriel",
    atlas = "a_g",
    pos = { x = 0, y = 1 },
    soul_pos = { x = 2, y = 1, new = { x = 1, y = 1 } },
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = "busterb_Grandiose",
    cost = 500,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    unlocked = true,
    discovered = true,
    attributes = { "all_bb", "bustj","emult", "echips", "spectral", "generation", "scaling"},
    config = {
    extra = {
      emult = 1,
      echips = 1,
      emult_gain = 1.5,
      echips_gain = 1.5,
      triggered = false
        }
    },
    draw = function(self, card, layer)
        if card.config.center.discovered or card.bypass_discovery_center then
            card.children.center:draw_shader('polychrome', nil, card.ARGS.send_to_shader)
        end
    end,
    loc_vars = function(self, info_queue, card)
    info_queue[#info_queue+1] = G.P_CENTERS.p_spectral_mega_1
        return { vars = {
            number_format(card.ability.extra.emult),
            number_format(card.ability.extra.emult_gain),
            colours = {HEX('DBD8FF'),SMODS.Gradients["busterb_eechipsgradient"],Spectrallib.emult}
        } }
    end,
    calculate = function(self, card, context)
         if context.starting_shop and not card.ability.extra.triggered then
     local booster = SMODS.add_booster_to_shop("p_spectral_mega_1")
	 booster.cost = 0
      card.ability.extra.triggered = true
    end
    if context.open_booster then
      card.ability.extra.triggered = false
    end
    if context.using_consumeable and context.consumeable.config.center.hidden == true then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "emult",
                scalar_value = "emult_gain",
                scaling_message = {
                message = "^" ..(card.ability.extra.emult+card.ability.extra.emult_gain).. " Mult",
                colour = Spectrallib.emult
            }
            })
    end
        if (context.joker_main or context.forcetrigger) and card.ability.extra.emult > to_big(1) then
      return {
        e_mult = card.ability.extra.emult,
      }
    end
--]]
      if context.skipping_booster then
        local hopesanddreams = pseudorandom_element(G.P_CENTER_POOLS.Spectral, pseudoseed('asrielspawnsaspectral')).key
        SMODS.add_card({key = hopesanddreams, area = G.consumeables, edition = "e_negative", key_append = "asrielspawnsaspectral"})
    end
end
}
SMODS.Joker{
    key = "joker",
    atlas = "a_g",
    pos = { x = 0, y = 2 },
    soul_pos = { x = 2, y = 2, new = { x = 1, y = 2 } },
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = "busterb_Grandiose",
    cost = 500,
    blueprint_compat = true,
    eternal_compat = true,
    demicolon_compat = true,
    unlocked = true,
    discovered = true,
    attributes = { "all_bb", "bustj","passive", "value_manip"},
    config = {
        extra = {
        },
        immutable = { valuemodification = 4, valuecap = 1e100 }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { number_format(card.ability.immutable.valuemodification), " ", colours = {SMODS.Gradients["busterb_balatro"], SMODS.Gradients["busterb_epileptic"]}} }
    end,
calculate = function(self, card, context)
  if context.ante_change or context.forcetrigger then
    for i, joker in ipairs(G.jokers.cards) do
        if joker.config.center.key ~= "j_busterb_joker" then
        Spectrallib.manipulate(joker, { value = card.ability.immutable.valuemodification })
        SMODS.calculate_effect({message = "X" ..card.ability.immutable.valuemodification, colour = SMODS.Gradients["busterb_balatro"], card = joker})
      end
    end
  end
end,
    add_to_deck = function(self, card, from_debuff)
        G.E_MANAGER:add_event(Event({
            func = function()
                for k, v in pairs(G.I.CARD) do
                    if v.set_cost then v:set_cost() end
                end
                return true
            end
        }))
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.E_MANAGER:add_event(Event({
            func = function()
                for k, v in pairs(G.I.CARD) do
                    if v.set_cost then v:set_cost() end
                end
                return true
            end
        }))
    end
}
-- gray image of thinking baby meme
local oldgetcurrentpool = get_current_pool
function get_current_pool(_type, _rarity, _legendary, _append)
  if _type == 'Joker' and _append == 'sho' and next(SMODS.find_card('j_busterb_joker')) then
    local poll = pseudorandom('rarity'..G.GAME.round_resets.ante.._append)
    if poll < (1/20) then
      _legendary = true
    end
  end
  return oldgetcurrentpool(_type, _rarity, _legendary, _append)
end

local oldcardsetcost = Card.set_cost
function Card:set_cost()
    local g = oldcardsetcost(self)
    if next(SMODS.find_card('j_busterb_joker')) then
      if self:is_rarity('Legendary') then self.cost = 0 end
    return g
  end
end

SMODS.Sound{
    key = "gfreddyyap",
    path = "g_freddy_yap.ogg",
}

SMODS.Sound{
    key = "gfreddygiggle",
    path = "g_freddy_giggle.ogg",
}

SMODS.Joker{
    key = "golden_freddy",
    atlas = "a_g",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    pos = { x = 0, y = 3 },
    soul_pos = { x = 2, y = 3, new = { x = 1, y = 3 } },
    cost = 500,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "all_bb", "bustj","generation", "boss_blind"},
    config = {
        extra = {
            jokerslot = 1,
        },
        immutable = {
        }
    },
    loc_vars = function(self, info_queue, card)
		return { vars = { 
            " ",
            colours = { SMODS.Gradients["busterb_GoldenFreddyGradient"] }
        } }
    end,
    add_to_deck = function(self, card, from_debuff)
        play_sound("busterb_gfreddyyap")
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and context.beat_boss or context.forcetrigger then
                    BustB.rarespawn("busterb_gfreddy",true)
                    return {
                    message = localize("k_busterb_gfreddy"),
                    sound = "busterb_gfreddygiggle",
                    colour = SMODS.Gradients["busterb_GoldenFreddyGradient"],
                    card = card
                }
            end
        end
}
SMODS.Sound{
    key = "pepparry",
    path = "sfx_parry.ogg"
}
SMODS.Sound{
    key = "pepyell",
    path = "peppinoangryscream.ogg"
}
SMODS.Sound{
    key = "pepangry",
    path = "peppinoangryscream2.ogg"
}

local PedditoEX = {
    "NO!",
    "FUCK OFF!",
    "NO WAY!",
    "I REBUKE!",
    "SHUT UP!",
    "GET-A OVER YOURSELF!",
    "NOPE!",
    "ARE YOU-A SERIOUS?!",
    "SCREW-A YOU!",
    "SHIT!",
    "BULLSHIT!",
    "YOU'RE-A FORCING MY HAND!",
    "YOU STUPID-A MOTHERFUCKER!",
    "TRY AGAIN!",
    "DAMN IT!",
    "HAH, I DON'T-A THINK SO!",
}
local PedditoSave = {
    "You're-a lucky.",
    "Don't-a mess this up!",
    "I'm-a watching you, paisano.",
    "This is some-a wretched bullshit...",
    "You Fucking Idiot!",
    "God Damn It!",
    "Maybe pay attention?? Ever-a heard of that??",
    "You cannot be serious.",
    "Okay...",
    "You can honestly blame the mod developer.",
    "Watch yourself next time, capiche?"
}

SMODS.Joker{
    key = "peddito",
    atlas = "a_g",
    pos = { x = 0, y = 4 },
    soul_pos = { x = 2, y = 4, new = { x = 1, y = 4 } },
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = "busterb_Grandiose",
    cost = 500,
    blueprint_compat = true,
    eternal_compat = true,
    demicolon_compat = true,
    unlocked = true,
    discovered = true,
    config = {extra = {emult = 1},
    attributes = { "all_bb", "bustj","hypermult", "scaling", "prevents_death"},
    immutable = { gain = .5, dp = 1, tallyup = 1, tally = 0, deduction = 1}},
    loc_vars = function(self, info_queue, card)
        return { vars = {
             number_format(card.ability.immutable.dp),
             number_format(card.ability.immutable.gain),
             number_format(card.ability.extra.emult),
             number_format(card.ability.immutable.tally),
             number_format(card.ability.immutable.deduction),
             number_format(card.ability.immutable.tallyup),
             " ",
             colours = {HEX('d868a0'),Spectrallib.emult}
            } }
    end,
    calculate = function(self, card, context)
if to_big(card.ability.extra.emult) > to_big(1) then
    if context.joker_main then 
        if BustB.current_mod.config.BustedBuffoons.aura == true then
                 G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.2,
                       func = function()
                play_sound("busterb_bang", 1, 0.9)
                play_sound("busterb_pepangry", 1, 0.9)
                attention_text({
                       text = "YEEEEOOOW!!!",
                       scale = 2,
                       hold = 2,
                       backdrop_colour = G.C.BBBLACK,
                       colour = HEX('d868a0'),
                       align = 'cm',
                       major = card,
                       offset = {x = 0, y = G.CARD_H}
                })
                card:juice_up(0.3,0.5)
                G.ROOM.jiggle = G.ROOM.jiggle + 35
                       return true
                   end
                }))
   SMODS.calculate_effect({
    eemult = card.ability.extra.emult,
    colour = HEX('d868a0'),
    }, card)
else
    play_sound("busterb_pepangry", 1, 0.9)
    SMODS.calculate_effect({
    eemult = card.ability.extra.emult,
    colour = HEX('d868a0'),
    }, card)
end
end
end
if context.forcetrigger then
    card.ability.immutable.dp = card.ability.immutable.dp + card.ability.immutable.gain
    SMODS.calculate_effect({message = "+" ..card.ability.immutable.gain.. " Revive", sound = "busterb_pepyell", colour = HEX('d868a0'), card = card})
end
if context.end_of_round then
        if context.main_eval and context.beat_boss then
    card.ability.immutable.dp = card.ability.immutable.dp + card.ability.immutable.gain
    SMODS.calculate_effect({message = "+" ..card.ability.immutable.gain.. " Revive", sound = "busterb_pepyell", colour = HEX('d868a0'), card = card})
end

if (context.game_over and card.ability.immutable.dp > 0.99) then
    card.ability.immutable.dp = card.ability.immutable.dp - card.ability.immutable.deduction
            G.E_MANAGER:add_event(Event({
                    func = function()
                        G.hand_text_area.blind_chips:juice_up()
                        G.hand_text_area.game_chips:juice_up()
                        play_sound('tarot1')
                        return true
                    end
                }))
        if BustB.current_mod.config.BustedBuffoons.aura == true then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.2,
                       func = function()
                play_sound("busterb_gigatalk", 1, 0.9)
                attention_text({
                       text = tostring(PedditoEX[math.random(#PedditoEX)]),
                       scale = 2,
                       hold = 2,
                       backdrop_colour = G.C.BBBLACK,
                        colour = HEX('d868a0'),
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
                SMODS.calculate_effect ({
                    message = tostring(PedditoEX[math.random(#PedditoEX)]),
                    colour = HEX('d868a0'),
                    card = card
                })
            end
    card.ability.immutable.tally = card.ability.immutable.tally + card.ability.immutable.tallyup
    SMODS.calculate_effect ({
                    message = "+" ..card.ability.immutable.tallyup.. " Tally",
                    colour = HEX('d868a0'),
                    card = card
                })
    card.ability.extra.emult = card.ability.extra.emult + (card.ability.immutable.tally/2)
    SMODS.calculate_effect ({
                    message = "^^" ..card.ability.extra.emult.. " Mult",
                    colour = Spectrallib.emult,
                    card = card
                })
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.hand_text_area.blind_chips:juice_up()
                        G.hand_text_area.game_chips:juice_up()
                        play_sound('tarot1')
                        return true
                    end
                }))
                SMODS.calculate_effect ({
                    message = "!!!", sound = "busterb_pepparry",
--                    message = "-" ..card.ability.immutable.deduction.. " Revive / ^^" ..card.ability.extra.emult.. " Mult",
                    saved = PedditoSave[math.random(#PedditoSave)],
                    colour = HEX('d868a0'),
                    card = card
                })
end
end
end
}
SMODS.Sound{
    key = "deltabomb",
    path = "deltarune-explosion.ogg"
}
SMODS.Joker{
    key = "queen",
    atlas = "a_g",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    pos = { x = 0, y = 6 },
    soul_pos = { x = 2, y = 6, new = { x = 1, y = 6 } },
    cost = 500,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "all_bb", "bustj","emult", "xmult", "scaling", "generation"},
    config = {
        extra = {
            xmult = 10,
            emult = 1,
            xmultmod = 10,
            emultmod = 1
        },
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.j_gros_michel
		return { 
            background_colour = G.C.BLACK,
            text_colour = G.C.WHITE,
            vars = { 
            number_format(card.ability.extra.xmult),
            number_format(card.ability.extra.emult),
            number_format(card.ability.extra.xmultmod),
            number_format(card.ability.extra.emultmod)
        } }
    end,
    calculate = function(self, card, context)
        if (context.joker_main or context.forcetrigger) then
            return{
                remove_default_message = true,
                mesage = "LMAO",
                xmult = card.ability.extra.xmult,
                emult = card.ability.extra.emult,
                sound = "busterb_explode",
                volume = 0.5,
                colour = Spectrallib.emult
            }
        end
        if context.setting_blind or context.forcetrigger then
            SMODS.add_card{key = "j_gros_michel", edition = "e_negative"}
        end
            if context.joker_type_destroyed and context.card.config.center.key == "j_gros_michel" then 
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "emult",
                scalar_value = "emultmod",
                colour = Spectrallib.emult
            })
            end
            if context.selling_card and context.card.config.center.key == "j_gros_michel" then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "xmult",
                scalar_value = "xmultmod",
                colour = G.C.RED
            })
            end
    end
}
SMODS.Sound{
    key = "doag",
    path = "Doag.ogg"
}
SMODS.Sound{
    key = "doawaw",
    path = "Doawaw.ogg"
}
SMODS.Sound{
    key = "doiseded",
    path = "DoiseScream.Wav"
}
SMODS.Joker{
key = "doise",
    atlas = "a_g",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    pos = { x = 0, y = 5 },
    soul_pos = { x = 2, y = 5, new = { x = 1, y = 5 } },
    cost = 500,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "all_bb", "bustj", "echips", "enhancements"},
    config = {
        extra = {
            max_uses = 1,
            use_gain = 1,
            echips = 1,
            echips_mod = 1
        },
        immutable = {
            use_minus = -1
        }
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
        return { vars = {
            number_format(card.ability.extra.echips),
            number_format(card.ability.extra.max_uses),
            number_format(card.ability.extra.echips_mod),
            number_format(card.ability.extra.use_gain),
             colours = {HEX('48A0F8'),SMODS.Gradients["busterb_eechipsgradient"]}
            } }
    end,
    remove_from_deck = function(self, card, from_debuff)
        play_sound("busterb_doiseded")
    end,
    calculate = function(self, card, context)
        if context.before then
            for k,v in ipairs(G.play.cards) do
                if SMODS.has_enhancement(v, "m_stone") then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "echips",
                scalar_value = "echips_mod",
                scaling_message = {
                message = "^"..card.ability.extra.echips+card.ability.extra.echips_mod.. " Chips",
                colour = Spectrallib.echips
                }})
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "max_uses",
                scalar_value = "use_gain",
                scaling_message = {
                message = "Doag!",
                colour = Spectrallib.echips,
                sound = "busterb_doag"
                }})
                SMODS.destroy_cards(v)
                end
            end
        end
        if context.joker_main or context.forcetrigger then
            return {
                echips = card.ability.extra.echips,
                remove_default_message = true,
                message = "DOAG!",
                sound = "busterb_doawaw"
            }
    end
end,
        can_use = function(self, card)
            return G.hand and G.GAME.blind.in_blind and card.ability.extra.max_uses > 0
        end,
        use = function(self, card, area, copier)
            SMODS.add_card{set = "Playing Card", rank = "Ace", suit = "Spades", enhancement = "m_stone"}
            card.ability.extra.max_uses = card.ability.extra.max_uses + card.ability.immutable.use_minus
    end,


}
SMODS.Joker{
    key = "tsc",
    atlas = "a_g",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    pos = { x = 0, y = 12 },
    soul_pos = { x = 2, y = 12, new = { x = 1, y = 12 } },
    cost = 500,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    eternal_compat = true,
    attributes = { "all_bb", "bustj","value_manip", "scaling", "consumeables"},
    config = {
        extra = {
            vmod = 0.1,
            vmod_mod = 0.1,
        },
        immutable = {
            eecap = 700,
        }
    },
    loc_vars = function(self, info_queue, card)
		return { vars = { 
            number_format(card.ability.extra.vmod), 
            number_format(card.ability.extra.vmod_mod), 
            " "} }
    end,
    calculate = function(self, card, context)
        if context.using_consumeable or context.forcetrigger then
        for i, joker in ipairs(G.jokers.cards) do
            if joker.config.center.key ~= "j_busterb_tsc" then
                Spectrallib.manipulate(joker, { value = card.ability.extra.vmod, type = "+" })
                SMODS.calculate_effect({message = "+" ..card.ability.extra.vmod, colour = SMODS.Gradients["busterb_technopotentgradient"], card = joker})
            end
        end
        end
        if context.selling_card and context.card.ability.consumeable then
        SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "vmod",
                scalar_value = "vmod_mod",
                scaling_message = {
                message = "+"..card.ability.extra.vmod+card.ability.extra.vmod_mod,
                colour = SMODS.Gradients["busterb_technopotentgradient"]
                }})
        end
    end
}

--
SMODS.Joker{
    key = "alucard",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    atlas = "a_g",
    blueprint_compat = true,
    demicolon_compat = true,
    discovered = true,
    unlocked = true,
    eternal_compat = true,
    pos = { x = 0, y = 7 },
    soul_pos = { x = 2, y = 7, new = { x = 1, y = 7 } },
    cost = 500,
    attributes = { "all_bb", "bustj","hypermult", "enhancements", "scaling", "modify_card"},
    config = {
        extra = {
            eemult = 1,
            eemult_gain = 0.1,
        },
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_busterb_bloodmarked
        return {
            vars = {
                number_format(card.ability.extra.eemult),
                number_format(card.ability.extra.eemult_gain),
                colours = { HEX("BC1006") }
            },
        }
    end,

    calculate = function(self, card, context)
                if (context.before and not context.blueprint) or context.forcetrigger then
            local scalar = 0

            for _, card in ipairs(context.scoring_hand or {}) do
                if next(SMODS.get_enhancements(card)) and not card.debuff and not card.vampired then
                    scalar = scalar + 1
                    card.vampired = true
                    card:set_ability("c_base", nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            card:juice_up()
                            card.vampired = nil
                            return true
                        end,
                    }))
                end
            end
            SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "eemult",
                    scalar_value = "gain",
                    scalar_table = { gain = scalar * card.ability.extra.eemult_gain },
                })
        end
        if context.discard then
            context.other_card:set_ability('m_busterb_bloodmarked', nil, true)
        end
        if (context.joker_main or context.forcetrigger) and card.ability.extra.eemult > to_big(1) then
            return { eemult = card.ability.extra.eemult }
        end
    end,
}

SMODS.Joker{
    key = "vajram",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    atlas = "a_g",
    blueprint_compat = true,
    demicolon_compat = true,
    discovered = true,
    unlocked = true,
    eternal_compat = true,
    pos = { x = 0, y = 8 },
    soul_pos = { x = 2, y = 8, new = { x = 1, y = 8 } },
    cost = 500,
    attributes = { "all_bb", "bustj","hypermult", "emult", "scaling"},
    config = {
        extra = {
            eemult = 1,
            gauge = 1,
            gauge_gain = 0.5
        },
        immutable = {
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                number_format(card.ability.extra.eemult),
                number_format(card.ability.extra.gauge),
                number_format(card.ability.extra.gauge_gain),
                 " ",
                colours = { HEX("BC1006") }
            },
        }
    end,

    calculate = function(self, card, context)
            if context.individual and context.cardarea == G.play then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "gauge",
                scalar_value = "gauge_gain",
                scaling_message = {
                        message = ( card.ability.extra.gauge + card.ability.extra.gauge_gain ) .. " Mult",
                        colour = Spectrallib.emult,
                    },
            })
        end
    if context.end_of_round and context.main_eval and not context.blueprint then
        card.ability.extra.gauge = card.ability.extra.gauge * 0.25
        SMODS.calculate_effect ({
                    message = card.ability.extra.gauge .. " Mult",
                    colour = HEX("BC1006"),
                    card = card
                })
        SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "eemult",
                    scalar_value = "gain",
                    scalar_table = { gain = card.ability.extra.gauge * card.ability.extra.eemult },
                    scaling_message = {
                        message = "^^" .. ( card.ability.extra.gauge * card.ability.extra.eemult ) .. " Mult",
                        colour = Spectrallib.emult
                    },
                })
    end
        if context.joker_main or context.forcetrigger then
            return{
                emult = card.ability.extra.gauge,
                eemult = card.ability.extra.eemult,
                colour = HEX("BC1006")
            }
        end
end
}
--
SMODS.Joker{
    key = "caine",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    atlas = "a_g",
    blueprint_compat = true,
    demicolon_compat = true,
    discovered = true,
    unlocked = true,
    eternal_compat = true,
    pos = { x = 0, y = 9 },
    soul_pos = { x = 2, y = 9, new = { x = 1, y = 9 } },
    cost = 500,
    attributes = { "all_bb", "bustj","vouchers", "scaling"},
    config = {
        extra = {
        },
        immutable = {
            chance = 1,
            odds = 5,
            choice = 3
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                number_format(card.ability.immutable.choice)
            },
        }
    end,
    calculate = function(self, card, context)
        if context.create_shop_card then --1
            if pseudorandom('busterb_caine') < (card.ability.immutable.chance / card.ability.immutable.odds) then --2
            local setpool = {
                "Voucher",
                "Booster",
            }
            local g = pseudorandom_element(setpool, "busterb_caine")
                return {
                    shop_create_flags = {
                        set = g
                }
            }
        end--2
    end--1
end,
        add_to_deck = function(self, card, from_debuff)
            change_shop_size(card.ability.immutable.choice)
    end,
        remove_from_deck = function(self, card, from_debuff)
            change_shop_size(-card.ability.immutable.choice)
    end
}
SMODS.Joker{
    key = "bbd",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    atlas = "a_g",
    blueprint_compat = true,
    demicolon_compat = true,
    discovered = true,
    unlocked = true,
    eternal_compat = true,
    pos = { x = 0, y = 10 },
    soul_pos = { x = 2, y = 10, new = { x = 1, y = 10 } },
    cost = 500,
    attributes = { "all_bb", "bustj","hands", "hand_type", "emult", "echips"},
    config = {
        extra = {
            pokerhand = 2,
            asc = 5
        },
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                number_format(card.ability.extra.pokerhand),
                number_format(card.ability.extra.asc),
                 " ",
            },
        }
    end,
    calculate = function(self, card, context)
        if (context.before and G.GAME.current_round.hands_left == 0) or context.forcetrigger then
            update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3 },
            { handname = context.scoring_name, chips = '...', mult = '...', level = '' })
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
        update_hand_text({ delay = 0 }, { chips = '^'})
        ease_colour(G.C.UI_CHIPS, SMODS.Gradients["busterb_bigbang"])
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "   ^",
                scale = 1.2, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_chips').parent,
                cover_colour = G.C.BLACK,
                colour = SMODS.Gradients["busterb_bigbang"],
                align = 'cm',
                offset = { x = 0, y = 0.02}
              })
                play_sound('slib_echips')
                return true
            end
        }))
        delay(1.3)
        update_hand_text({ delay = 0 }, { mult = '^' })
        ease_colour(G.C.UI_MULT, SMODS.Gradients["busterb_bigbang"])
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "^   ",
                scale = 1.2, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_mult').parent,
                cover_colour = G.C.BLACK,
                colour = SMODS.Gradients["busterb_bigbang"],
                align = 'cm',
                offset = { x = 0, y = 0.02}
              })
                play_sound('slib_emult')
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
                        hands = context.scoring_name,
                        func = function (base, hand, param)
                            return to_big(base):pow(card.ability.extra.pokerhand)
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
}

SMODS.Joker{
    key = "superman",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    atlas = "a_g",
    blueprint_compat = true,
    demicolon_compat = true,
    discovered = true,
    unlocked = true,
    eternal_compat = true,
    pos = { x = 0, y = 11 },
    soul_pos = { x = 2, y = 11, new = { x = 1, y = 11 } },
    cost = 500,
    attributes = { "all_bb", "bustj","hands", "asc_power", "hand_type"},
    config = {
        immutable = {
            super = 5
        },
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                 " ", number_format(card.ability.immutable.super), colours = { HEX('237efc') }
            },
        }
    end,
    calculate = function(self, card, context)
        if (context.after and G.GAME.current_round.hands_left == 1) or context.forcetrigger then
                        update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3 },
            { handname = localize("k_all_hands"), chips = '...', mult = '...', level = '' })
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
        update_hand_text({ delay = 0 }, { chips = 'X'})
        ease_colour(G.C.UI_CHIPS, G.C.SECONDARY_SET.Planet)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "X"..card.ability.immutable.super,
                scale = 1, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_chips').parent,
                cover_colour = G.C.SECONDARY_SET.Planet,
                align = 'cm',
              })
                play_sound('button')
                return true
            end
        }))
        delay(1.3)
        update_hand_text({ delay = 0 }, { mult = 'X' })
        ease_colour(G.C.UI_MULT, G.C.SECONDARY_SET.Planet)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "X"..card.ability.immutable.super,
                scale = 1, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_mult').parent,
                cover_colour = G.C.SECONDARY_SET.Planet,
                align = 'cm',
              })
                play_sound('button')
                G.TAROT_INTERRUPT_PULSE = nil
                return true
            end
        }))
        delay(1.3)
                Spectrallib.x_levels({
                    instant = true,
                    level_up = card.ability.immutable.super,
                    from = card
                })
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
        local amt = amt or 0
        local me = copier or card
        delay(0.4)
        update_hand_text(
          { sound = "button", volume = 0.7, pitch = 0.8, delay = 0.3 },
          { handname = localize("k_all_hands"), chips = "...", mult = "...", level = "" }
        )
                    SMODS.upgrade_poker_hands{
                        from = card,
                        ascension_power = card.ability.immutable.super,
                        instant = true,
                    }
        delay(1.0)
        G.E_MANAGER:add_event(Event({
          trigger = "after",
          delay = 0.2,
          func = function()
            play_sound("tarot1")
            ease_colour(G.C.UI_CHIPS, copy_table(Spectrallib.get_asc_colour(1 * amt + card.ability.immutable.super)), 0.1)
            ease_colour(G.C.UI_MULT, copy_table(Spectrallib.get_asc_colour(1 * amt + card.ability.immutable.super)), 0.1)
            Spectrallib.pulse_flame(0.01, sunlevel)
            me:juice_up(0.8, 0.5)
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
            return true
          end,
        }))
        update_hand_text({ sound = "button", volume = 0.7, pitch = 0.9, delay = 0 }, { level = "+ ..." })
        delay(1.0)
        delay(2.6)
        update_hand_text(
          { sound = "button", volume = 0.7, pitch = 1.1, delay = 0 },
          { mult = 0, chips = 0, handname = "", level = "" }
        )
        end
    end,
--[[        add_to_deck = function(self, card, from_debuff)
            if next(SMODS.find_mod("Cryptid")) then
                if not next(SMODS.find_card("v_cry_hyperspacetether")) then
                Card.apply_to_run(nil, G.P_CENTERS.v_cry_hyperspacetether)
            end
        end
    end,
        remove_from_deck = function(self, card, from_debuff)
           if next(SMODS.find_mod("Cryptid")) then
                if next(SMODS.find_card("v_cry_hyperspacetether")) then
                Card.unapply_to_run(nil, G.P_CENTERS.v_cry_hyperspacetether)
            end
        end 
    end
]]}
--[[
local soup_or_man = Spectrallib.has_tether
function Spectrallib.has_tether()
    if next(SMODS.find_card('j_busterb_superman')) then
        return true
    end
    return soup_or_man()
end
]]

SMODS.Joker{
    key = "upgrade",
    atlas = "a_g",
    pos = { x = 0, y = 13 },
    soul_pos = { x = 2, y = 13, new = { x = 1, y = 13 } },
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = "busterb_Grandiose",
    cost = 500,
    blueprint_compat = false,
    eternal_compat = true,
    unlocked = true,
    discovered = true,
    attributes = { "all_bb", "bustj","value_manip", "scaling"},
    config = {
        extra = { max_uses = 1, use_gain = 1,
        },
        immutable = { use_minus = -1, rounds = 0, roundup = 1, goal = 10 }
    },
    loc_vars = function(self, info_queue, card)
                return { vars = {
            number_format(card.ability.extra.max_uses),
            number_format(card.ability.extra.use_gain),
            number_format(card.ability.immutable.rounds),
            number_format(card.ability.immutable.goal),
            } }
    end,
    
calculate = function(self, card, context)
if context.end_of_round and not context.individual and not context.repetition and not context.blueprint then
            if card.ability.immutable.rounds < card.ability.immutable.goal then
                card.ability.immutable.rounds = card.ability.immutable.rounds + card.ability.immutable.roundup
                if card.ability.immutable.rounds >= card.ability.immutable.goal then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "max_uses",
                scalar_value = "use_gain",
                scaling_message = {
                        message = "+"..card.ability.extra.use_gain,
                        colour = G.C.BBBLACK,
                        text_colour = G.C.GREEN
                }})
                card.ability.immutable.rounds = 0
                    return {
                    	message = localize("k_reset"),
                    	colour = G.C.BBBLACK,
                        text_colour = G.C.GREEN
                }
                else
                return {
                        message = (card.ability.immutable.rounds+card.ability.immutable.roundup).."/"..card.ability.immutable.goal,
                        colour = G.C.BBBLACK,
                        text_colour = G.C.GREEN
                }
                end
            end
        end
    end,
        can_use = function(self, card)
        return (G.jokers and G.jokers.cards and G.jokers.cards[1] and (G.jokers.cards[1] ~= self and G.jokers.cards[1] ~= card and G.jokers.cards[1] ~= "j_busterb_upgrade")) and card.ability.extra.max_uses > 0
        end,
        use = function(self, card, area, copier)
            if G.jokers and G.jokers.cards and G.jokers.cards[1] and (G.jokers.cards[1] ~= self and G.jokers.cards[1] ~= card and G.jokers.cards[1] ~= "j_busterb_upgrade") then
            BustB.upgrade_joker(G.jokers.cards[1])
            end
            card.ability.extra.max_uses = card.ability.extra.max_uses + card.ability.immutable.use_minus
    end,


--[[
calc_scaling = function(self, card, other, current_scaling, current_scalar, args)
		if not other.ability.cry_scaling_info then
			other.ability.cry_scaling_info = {
				[args.scalar_value] = current_scalar
			}
		elseif not other.ability.cry_scaling_info[args.scalar_value] then
			other.ability.cry_scaling_info[args.scalar_value] = current_scalar
		end

		local original_scalar = other.ability.cry_scaling_info[args.scalar_value]
        local new_scale = current_scalar
        card.ability.immutable.valuemodification = card.ability.immutable.valuemodification + new_scale
        return{ message = "+ ".. card.ability.immutable.valuemodification, colour = SMODS.Gradients["busterb_technopotentgradient"], card = card }
	end,

]]
}

SMODS.Sound{
    key = "lightning",
    path = "lightning.Wav",
    pitch = 1,
    volume = 0.25,
}

SMODS.Joker{
    key = "yd",
    atlas = "a_g",
    rarity = "busterb_Grandiose",
    pools = { ["Grandiose"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    pos = { x = 0, y = 14 },
    soul_pos = { x = 2, y = 14, new = { x = 1, y = 14 } },
    cost = 500,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    eternal_compat = true,
    attributes = { "all_bb", "bustj","asc", "easc", "xasc", "perma_bonus", "enhancements","modify_card", "gem"},
    config = {
        extra = {
            asc = 4,
            asc_mod = 0.1,
        },
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_busterb_electric
        return { vars = {
             number_format(card.ability.extra.asc),
             number_format(card.ability.extra.asc_mod),
             colours = {HEX('48A0F8'),SMODS.Gradients["busterb_eechipsgradient"]}
            } }
    end,
    calculate = function(self, card, context)
    if context.individual then
        if context.cardarea == "unscored" then
                context.other_card:set_ability("m_busterb_electric")
                context.other_card:juice_up(5,5)
                SMODS.calculate_effect({card = context.other_card, message = "!!!", exp_asc = card.ability.extra.asc, sound = "busterb_lightning", volume = 0.4, colour = G.C.BLACK, text_colour = SMODS.Gradients["busterb_GoldenFreddyGradient"] })
            end
            if context.cardarea == G.play then
                local v = context.other_card
                if SMODS.has_enhancement(v, 'm_busterb_electric') then
                    v.ability.slib_perma_plus_asc = (v.ability.slib_perma_plus_asc or 0) + card.ability.extra.asc
                    v.ability.slib_perma_x_asc = (v.ability.slib_perma_x_asc or 0) + card.ability.extra.asc_mod
                end
            end
        end

        if context.modify_scoring_hand and not context.blueprint then
                if SMODS.has_enhancement(context.other_card, 'm_busterb_electric') then
                    return {
                        add_to_hand = true,
                    }
                end
            end
        end

        
}