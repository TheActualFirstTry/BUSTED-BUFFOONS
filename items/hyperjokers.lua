SMODS.Atlas {
    key = "Atlas_Fantastic",
    path = "Atlas_Fantastic.png",
    px = 71,
    py = 95,
}
-- Spinel
SMODS.Joker {
    key = "spinel",
    atlas = "Atlas_Fantastic",
    rarity = "busterb_Fantastic",
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    cost = 100,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    pos = { x = 0, y = 0 },
    soul_pos = { x = 0, y = 1 },
    attributes = { "bustb_d", "all_bb", "bustj", "xmult", "scaling", "ace", "face", "rank", "gem" },
    config = {
        extra = {
            xmult = 6,           
            xmult_mod = 6,       
            stack = 1,         
            stack_return = 1,
            stack_add = 1
        }
    },
    loc_vars = function(self, info_queue, card)
        return { 
            vars = { 
            number_format(card.ability.extra.xmult), 
            number_format(card.ability.extra.xmult_mod), 
            number_format(card.ability.extra.stack), 
            number_format(card.ability.extra.stack_return), 
            number_format(card.ability.extra.stack_add) },
        }
    end,
    calculate = function(self, card, context)

        -- Apply base xmult during main scoring
        if context.joker_main or context.forcetrigger then
            return {
                Xmult = card.ability.extra.xmult
            }
        end

        -- stack xmult for each played card
        if context.individual and context.cardarea == G.play then
            card.ability.extra.stack = card.ability.extra.stack * 2
            local total_xmult = (card.ability.extra.stack * card.ability.extra.xmult)
            if context.other_card == context.scoring_hand[#context.scoring_hand] then
                card:juice_up(0.5, 0.5)
                play_sound('holo1', 1, 0.5)
                return {
                    Xmult = total_xmult
                }
            end
            return {
                message = "X" .. number_format(total_xmult) .. " Mult",
                colour = G.C.RED,
                card = card
            }
    end
        -- Check for 4 Aces or 4 Face cards
        if context.before then
            local ace_count = 0
            local face_count = 0
            for _, playing_card in ipairs(context.scoring_hand) do
                local card_id = playing_card:get_id()
                if card_id == 14 then
                    ace_count = ace_count + 1
                elseif playing_card:is_face() then
                    face_count = face_count + 1
                end
            end
            if ace_count >= 4 or face_count >= 4 then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "xmult",
                scalar_value = "xmult_mod",
                scaling_message = {
                message = "X" ..(card.ability.extra.xmult + card.ability.extra.xmult_mod).. " Mult",
                colour = G.C.MULT
            }})
            end
        end

        -- Reset stack and cards_played after hand
        if context.after then
            card.ability.extra.stack = card.ability.extra.stack_return
            return {
                message = "Reset",
                colour = G.C.RED,
                card = card
            }
        end

        -- Adds stack power at the start of the round
        if context.setting_blind and context.main_eval and not context.blueprint and G.GAME.blind.boss then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "stack_return",
                scalar_value = "stack_add",
                scaling_message = {
                message = "+" .. card.ability.extra.stack_add .. " Power!",
                colour = G.C.DARK_EDITION,
            }})
            card.ability.extra.stack = card.ability.extra.stack_return
        end
    end
}
 -- Minos Prime

-- to_big = to_big or function(x) return x end

-- Register sounds for Minos Prime
SMODS.Sound{
    key = "judgement",
    path = "judgement.ogg",
}
SMODS.Sound{
    key = "die",
    path = "die.ogg",
}

SMODS.Joker {
    key = "minosprime",
    atlas = "Atlas_Fantastic",
    rarity = "busterb_Fantastic",
    cost = 100,
    discovered = true,
    unlocked = true,
    eternal_compat = true,
    blueprint_compat = true,
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    pos = { x = 1, y = 0 },
    soul_pos = { x = 1, y = 1 },
    attributes = { "bustb_d", "all_bb", "bustj", "xchips", "scaling", "spectral", "discard" },
    config = {
        extra = {
            xchips = 1,
            cards_per_discard = 2
        },
    },
    loc_vars = function(self, info_queue, card)
        local spec = 1
        if G.consumeables then
            for k,v in ipairs(G.consumeables.cards) do
                if v.config.center.set == "Spectral" then
                    spec = spec + 1
                end
            end
        else spec = 1 end
        return {
            vars = { 
            number_format(card.ability.extra.xchips),
            number_format(card.ability.extra.cards_per_discard),
            number_format(card.ability.extra.xchips*(spec or 1)),
         }
        }
    end,
calculate = function(self, card, context)
    if context.pre_discard and not context.blueprint then
        local total_created = 0
        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + card.ability.extra.cards_per_discard
        for _ = 1, math.min(card.ability.extra.cards_per_discard, 10) do
            local g = pseudorandom_element(G.P_CENTER_POOLS.Spectral, pseudoseed('minos')).key
            local spectral_card = SMODS.add_card({key = g, area = G.consumeables, edition = "e_negative", key_append = "minos"})
            if spectral_card then
                total_created = total_created + 1
            end
        end
        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - total_created
        end
    if context.joker_main or context.forcetrigger then
        local spec = 1
        for k,v in ipairs(G.consumeables.cards) do
            if v.config.center.set == "Spectral" then
                spec = spec + 1
            end
        end
        if to_big(card.ability.extra.xchips*spec) > to_big(1) then
            return {
                message = localize({
                    type = "variable",
                    key = "a_xchips",
                    vars = { number_format(card.ability.extra.xchips*spec) }
                }),
                xchips = to_big(card.ability.extra.xchips*(spec or 1)),
                sound = "busterb_judgement",
                colour = G.C.CHIPS,
                card = card
            }
        end
    end
end
}

-- Papyrus

SMODS.Joker {
  key = "papyrus",
  atlas = "Atlas_Fantastic",
  rarity = "busterb_Fantastic",
  cost = 100,
  discovered = true,
  unlocked = true,
  blueprint_compat = true,
  eternal_compat = true,
  pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
  pos = { x = 2, y = 0 },
  soul_pos = { x = 2, y = 1 },
    attributes = { "bustb_d", "all_bb", "bustj", "xmult", "scaling", "tarot" },
  config = {
    extra = {
      triggered = false,
      xmult = 1,
      multiplier = 2
    },
    immutable = { multiplier = 2 }
  },
  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue+1] = G.P_CENTERS.p_arcana_mega_1
    return { vars = { number_format(card.ability.extra.xmult), number_format(card.ability.extra.multiplier)} }
  end,
  calculate = function(self, card, context)
    if context.starting_shop and not card.ability.extra.triggered then
     local booster = SMODS.add_booster_to_shop("p_arcana_mega_1")
	 booster.cost = 0
      card.ability.extra.triggered = true
    end
    if context.open_booster then
      card.ability.extra.triggered = false
    end
    if context.skipping_booster and not context.blueprint then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "xmult",
                operation = "X",
                scalar_value = "multiplier",
                scaling_message = {
                message = "X" ..(card.ability.extra.xmult + card.ability.extra.multiplier).. " Mult",
                colour = G.C.MULT
            }})
    end
    if context.joker_main or context.forcetrigger then
        if to_big(card.ability.extra.mult) > to_big(1) then
      return {
        x_mult = card.ability.extra.xmult
      }
    end
  end
end
}
-- Rainbow Dash

SMODS.Joker {
    key = "rainbow_dash",
	atlas = "Atlas_Fantastic",
    unlocked = true,
	discovered = true,
    demicolon_compat = true,
    blueprint_compat = true,
    rarity = "busterb_Fantastic",
    cost = 100,
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    pos = { x = 3, y = 0 },
	soul_pos = { x = 3, y = 1 },
    config = { extra = { edition = 'e_polychrome', polyapply = true } },
    attributes = { "bustb_d", "all_bb", "bustj", "editions", "retrigger", "modify_card" },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_polychrome', set = 'Edition', config = { extra = 1.5 } }
        return { vars = { G.jokers and #G.jokers.cards or 1 } }
    end,
    calculate = function(self, card, context)
        if context.forcetrigger then
        local poly = 0
            for k, v in ipairs(G.hand.cards) do
                if v and not (v.edition and v.edition.polychrome) then
                v:set_edition('e_polychrome', nil, true)
                poly = poly + 1
                G.E_MANAGER:add_event(Event({
                        func = function()
                            play_sound('polychrome1')
                            v:juice_up()
                            return true
                        end
                    }))
            end
        end
if poly > 0 then
                return {
                    message = "Applied!",
                    colour = G.C.DARK_EDITION
                }
            end
    end
    if (context.before and G.GAME.current_round.hands_played == 1) then -- or context.after depending on when you want to apply Polychrome
        local poly = 0
            for k, v in ipairs(context.scoring_hand) do
                if v and not (v.edition and v.edition.polychrome) then
                v:set_edition('e_polychrome', nil, true)
                poly = poly + 1
                G.E_MANAGER:add_event(Event({
                        func = function()
                            play_sound('polychrome1')
                            v:juice_up()
                            return true
                        end
                    }))
            end
        end
if poly > 0 then
                return {
                    message = "Applied!",
                    colour = G.C.DARK_EDITION
                }
            end
    end
        
        if context.repetition and context.cardarea == G.play then
            if context.other_card.edition and context.other_card.edition.polychrome then
                return {
                    repetitions = #G.jokers.cards
                }
            end
        end
    end
}

-- Noisette

SMODS.Joker {
    key = "noisette",
    atlas = "Atlas_Fantastic",
    discovered = true,
    blueprint_compat = true,
    demicolon_compat = true,
    rarity = "busterb_Fantastic",
    cost = 100,
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    pos = { x = 4, y = 0 },
    soul_pos = { x = 4, y = 1 },
    attributes = { "bustb_d", "all_bb", "bustj", "copying", "scaling" },
    config = {
        extra = { repetitions = 1, morerepeat = 1 },
        immutable = { max_retriggers = 25, morerepeatmax = 5 }
    },
    loc_vars = function(self, info_queue, card)
        local maxre = math.min(card.ability.immutable.max_retriggers, card.ability.extra.repetitions)
        local morere = math.min(card.ability.immutable.morerepeatmax, card.ability.extra.morerepeat)
        if card.area and card.area == G.jokers then
            local other_joker
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then other_joker = G.jokers.cards[i + 1] end
            end
            local compatible = other_joker and other_joker ~= card and other_joker.config.center.blueprint_compat
            local main_end = {
                {
                    n = G.UIT.C,
                    config = { align = "bm", minh = 0.4 },
                    nodes = {
                        {
                            n = G.UIT.C,
                            config = { ref_table = card, align = "m", colour = compatible and mix_colours(G.C.GREEN, G.C.JOKER_GREY, 0.8) or mix_colours(G.C.RED, G.C.JOKER_GREY, 0.8), r = 0.05, padding = 0.06 },
                            nodes = {
                                { n = G.UIT.T, config = { text = ' ' .. localize('k_' .. (compatible and 'compatible' or 'incompatible')) .. ' ', colour = G.C.UI.TEXT_LIGHT, scale = 0.32 * 0.8 } },
                            }
                        }
                    }
                }
            }
      return { vars = { 
            number_format(maxre),
            number_format(morere)
         },
      main_end = main_end }
        else 
        return { vars = { 
            number_format(maxre),
            number_format(morere)
         }}

    end
end,
    calculate = function(self, card, context)
        if context.ante_change then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "repetitions",
                scalar_value = "morerepeat",
                colour = G.C.RED
            })
        end
        local other_joker
for k, v in pairs(G.jokers.cards) do
    if v == card then other_joker = G.jokers.cards[k+1] end
end
local effects = {}
for _ = 1, math.min(card.ability.immutable.max_retriggers, card.ability.extra.repetitions) do
    local effect = SMODS.blueprint_effect(card, other_joker, context)
    if effect then
        effect.colour = G.C.RED
        table.insert(effects, effect)
    end
end
return SMODS.merge_effects(effects)
    end,
}

--Sans


SMODS.Joker {
    key = "sans",
    atlas = "Atlas_Fantastic",
    pos = { x = 0, y = 2 },
    soul_pos = { x = 0, y = 3 },
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = "busterb_Fantastic",
    cost = 100,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    attributes = { "bustb_d", "all_bb", "bustj", "xmult", "scaling", "xchips", "economy", "clubs", "suit" },
    config = {
        extra = {
            xchips_mod = 2,
            xmult_mod = 2,
            prestige = 1,
            prestige_add = 1,
            xchips = 1,
            xmult = 1,
            dolar = 5
        },
        immutable = {
            max_prestige = 1000
        }
    },
    -- old loc_txt :)
--            "{B:1,C:white}*#9#human,#9#i#9#remember#9#i#9#gain#9#{B:1,C:chips}X#3#{}{B:1,C:white}#9#chips#9#and#9#{B:1,C:mult}X#4#{}{B:1,C:white}#9#mult#9#per#9#scored#9#{B:1,C:clubs}club{}{B:1,C:white}#9#card{}",
--			"{C:inactive,s:0.75}(jk, here lemme explain:{} {C:inactive,s:0.75}if you score a {}{C:clubs,s:0.75}club{} {C:inactive,s:0.75}card,{} {C:inactive,s:0.75}i gain {}{X:chips,C:white,s:0.75}X#3#{} {C:inactive,s:0.75}chips and {}{X:mult,C:white,s:0.75}X#4#{}{C:inactive,s:0.75} mult.{}",
  --          "{C:inactive,s:0.75}if you defeat a {}{C:attention,s:0.75}Boss Blind{}{C:inactive,s:0.75},{} {C:inactive,s:0.75}i gain {}{X:dark_edition,C:white,s:0.75}+#6#{} {C:dark_edition,s:0.75}prestige{}{C:inactive,s:0.75},{}",
    --        "{C:inactive,s:0.75}and {C:dark_edition,s:0.75}prestige{}{C:inactive,s:0.75} is permanent {}{}{X:chips,C:white,s:0.75}xchips{}{C:inactive} and {}{X:mult,C:white,s:0.75}xmult{}{C:inactive,s:0.75},{} {C:inactive,s:0.75}and the ceiling only goes as far as {}{X:dark_edition,C:white,s:0.75}#7#{}{C:inactive,s:0.75}.{}",
      --      "{C:inactive,s:0.75}so that's how the prestige system works, capisce?){}",
        --    "{C:gold}you also get flat $#8# for each club too btw but it's instant for some reason{}",
          --  "{C:inactive}(currently {}{X:chips,C:white}X#1#{} {C:inactive}and{} {X:mult,C:white}X#2#{}{C:inactive}){}",
            --"{C:inactive}(current {C:dark_edition}prestige{}{C:inactive}: {}{X:dark_edition,C:white}#5#{}{C:inactive}){}"
    loc_vars = function(self, info_queue, card)
        return {
            background_colour = G.C.BLACK,
            text_colour = G.C.WHITE,
            vars = { 
                card.ability.extra.xchips, 
                card.ability.extra.xmult, 
                card.ability.extra.xchips_mod, 
                card.ability.extra.xmult_mod, 
                card.ability.extra.prestige, 
                card.ability.extra.prestige_add, 
                card.ability.immutable.max_prestige,
                card.ability.extra.dolar,
                " ",
                colours = {HEX('000000')}
            }
        }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if context.other_card:is_suit("Clubs") then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "xchips",
                scalar_value = "xchips_mod",
                scaling_message = {
                message = "X" ..(card.ability.extra.xchips + card.ability.extra.xchips_mod).. " Chips",
                colour = G.C.CHIPS
            }})
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "xmult",
                scalar_value = "xmult_mod",
                scaling_message = {
                message = "X" ..(card.ability.extra.xmult + card.ability.extra.xmult_mod).. " Mult",
                colour = G.C.MULT
            }})
                ease_dollars(card.ability.extra.dolar)
            end
        end
        if context.joker_main or context.forcetrigger then
            return {
                x_chips = card.ability.extra.xchips,
                x_mult = card.ability.extra.xmult,
                colour = G.C.MULT
            }
        end
        -- prestige system, boss blind defeated = resets xchips and xmult, then prestige = prestige + prestige_add, prestige = permanent xchips and xmult, does not increase beyond max_prestige, use math.min
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint and G.GAME.blind.boss then
            card.ability.extra.prestige = math.min(card.ability.extra.prestige + card.ability.extra.prestige_add, card.ability.immutable.max_prestige)
            card.ability.extra.xchips = card.ability.extra.prestige
            card.ability.extra.xmult = card.ability.extra.prestige
            return {
                message = localize("k_upgrade_ex"),
                colour = G.C.DARK_EDITION,
                card = card
            }
        end
    end
}

-- Sisyphus Prime

SMODS.Sound {
    key = "destroy",
    path = "destroy.ogg",
}
SMODS.Sound {
    key = "keepemcoming",
    path = "keepemcoming.ogg",
}
SMODS.Sound {
    key = "yesthatsit",
    path = "yesthatsit.ogg",
}


SMODS.Joker {
    key = "sisyphus",
    atlas = "Atlas_Fantastic",
    rarity = "busterb_Fantastic",
    cost = 100,
    discovered = true,
    unlocked = true,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    pos = { x = 1, y = 2 },
    soul_pos = { x = 1, y = 3 },
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    attributes = { "bustb_d", "all_bb", "bustj", "asc", "economy" },
    config = {
        extra = {
            money = 2,
        },
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { number_format(math.abs(G.GAME.dollars)/2), number_format(card.ability.extra.money) } }
    end,

    calculate = function(self, card, context)
        if (context.joker_main or context.forcetrigger) and G.GAME.dollars ~= 0 then
            return {
                asc = (math.abs(G.GAME.dollars) / 2),
                message = "Destroy!",
                sound = "busterb_destroy",
                colour = G.C.GOLD
            }
        end
        if context.setting_blind and context.main_eval and G.GAME.blind.boss then
            ease_x_dollars(math.abs(card.ability.extra.money))
            play_sound("busterb_keepemcoming")
        end
    end
}

-- Dark Donald

to_big = to_big or function(x) return x end

SMODS.Sound{
    key = "laugh",
    path = "laugh.ogg",
}

SMODS.Sound{
    key = "makudonarudo",
    path = "makudonarudo.ogg",
}

SMODS.Sound{
    key = "lovin",
    path = "lovin.ogg",
}

SMODS.Sound{
    key = "intro",
    path = "intro.ogg",
}


SMODS.Joker {
    key = "dd1",
    atlas = "Atlas_Fantastic",
    rarity = "busterb_Fantastic",
    cost = 100,
    discovered = true,
    unlocked = true,
    eternal_compat = true,
    demicolon_compat = true,
    blueprint_compat = true,
    pos = { x = 2, y = 2 },
    soul_pos = { x = 2, y = 3 },
    attributes = { "bustb_d", "all_bb", "bustj", "spectral", "planet", "hand_type", "boss_blind", "scaling", "xmult", "xchips" },
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    config = {
        extra = {
            multiplier = 2,
            add = 1,
            active = false
        }
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.c_black_hole
        return {
            vars = { number_format(card.ability.extra.multiplier), number_format(card.ability.extra.add) }
        }
    end,
	 add_to_deck = function(self, card, from_debuff)
        play_sound("busterb_intro")
        if G.GAME.blind and G.GAME.blind.boss and not G.GAME.blind.disabled then
            G.GAME.blind:disable()
            play_sound('timpani')
            SMODS.calculate_effect({ message = localize('ph_boss_disabled') }, card)
        end
    end,
    calculate = function(self, card, context)
        if context.using_consumeable and context.consumeable.config.center.key == "c_black_hole" then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "multiplier",
                scalar_value = "add",
                scaling_message = {
                message = "X" ..(card.ability.extra.multiplier + card.ability.extra.add),
                colour = G.C.DARK_EDITION,
                sound = "busterb_lovin"
            }})
        end
        if (context.setting_blind and context.main_eval and G.GAME.blind.boss and not context.repetition) or context.forcetrigger then
    G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    G.GAME.blind:disable()
                    play_sound('busterb_laugh', 1, 0.5)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            SMODS.calculate_effect{
                message = localize('k_disabled_ex'),
                colour = G.C.RED,
                sound = "busterb_laugh",
                card = card
            }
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
        ease_colour(G.C.UI_CHIPS, G.C.PURPLE)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "X"..card.ability.extra.multiplier,
                scale = 1, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_chips').parent,
                cover_colour = G.C.PURPLE,
                align = 'cm',
              })
                play_sound('button')
                return true
            end
        }))
        delay(1.3)
        update_hand_text({ delay = 0 }, { mult = 'X' })
        ease_colour(G.C.UI_MULT, G.C.PURPLE)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
            attention_text({
                text = "X"..card.ability.extra.multiplier,
                scale = 1, 
                hold = 1,
                cover = G.HUD:get_UIE_by_ID('hand_mult').parent,
                cover_colour = G.C.PURPLE,
                align = 'cm',
              })
                play_sound('button')
                G.TAROT_INTERRUPT_PULSE = nil
                return true
            end
        }))
        delay(1.3)
                SMODS.upgrade_poker_hands({
                    instant = true, 
                    func = function (base, hand, param)
                    return base * card.ability.extra.multiplier
                    end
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
        end
    end,
    can_use = function(self, card)
        return true
    end
}

-- Garnet

SMODS.Joker {
    name = "Garnet",
    key = "garnet",
    atlas = "Atlas_Fantastic",
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    attributes = { "bustb_d", "all_bb", "bustj", "xmult", "xchips", "scaling", "hearts", "clubs", "suit", "gem" },
    config = {
        extra = {
            Sapphire = 1.5,
            Ruby = 1.5,
            Garnet = 2,
            BaseSapphire = 1.5,
            BaseRuby = 1.5,
            emc = 1.5
        }
    },
    pos = {
        x = 3,
        y = 2
    },
    soul_pos = {
        x = 3,
        y = 3
    },
    cost = 100,
    rarity = "busterb_Fantastic",
    blueprint_compat = true,
    eternal_compat = true,
    demicolon_compat = true,
    unlocked = true,
    discovered = true,

    loc_vars = function(self, info_queue, card)
        return { vars = { number_format(card.ability.extra.emc) } }
    end,


    calculate = function(self, card, context)
		if context.other_joker and context.other_joker.ability.set == "Joker" and context.other_joker:has_attribute("gem") then
            SMODS.calculate_effect({
				emult = lenient_bignum(card.ability.extra.emc),
				echips = lenient_bignum(card.ability.extra.emc),
                card = context.other_joker
			}, context.other_joker)
		end
		if context.forcetrigger then
			return {
				emult = lenient_bignum(card.ability.extra.emc),
				echips = lenient_bignum(card.ability.extra.emc),
			}
		end
--[[
        if context.forcetrigger then
            card.ability.extra.Sapphire = card.ability.extra.Sapphire * card.ability.extra.Garnet
            card.ability.extra.Ruby = card.ability.extra.Ruby * card.ability.extra.Garnet
			card_eval_status_text(card, "extra", nil, nil, nil, { message = localize("k_upgrade_ex"), colour = G.C.PURPLE })
            G.E_MANAGER:add_event(Event({
                func = function()
                    card:juice_up(0.5, 0.5)
                    return true
                end
            }))
            return {
            xchips = card.ability.extra.Sapphire,
            xmult = card.ability.extra.Ruby,
			card = card
            }
        end
    if context.individual and context.cardarea == G.play and not context.other_card.debuff then
        if context.other_card:is_suit("Clubs") then
                            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "BaseSapphire",
                scalar_value = "Sapphire",
                scaling_message = {
                message = "X" ..(card.ability.extra.BaseSapphire + card.ability.extra.Sapphire).. " Chips",
                colour = G.C.CHIPS
            }})
        end
        if context.other_card:is_suit("Hearts") then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "BaseRuby",
                scalar_value = "Ruby",
                scaling_message = {
                message = "X" ..(card.ability.extra.BaseRuby + card.ability.extra.Ruby).. " Mult",
                colour = G.C.MULT
            }})
        end
    end
    if context.joker_main then
        local has_clubs = false
        local has_hearts = false
        for _, c in ipairs(context.full_hand) do
            if c:is_suit("Clubs") then has_clubs = true end
            if c:is_suit("Hearts") then has_hearts = true end
            if has_clubs and has_hearts then break end
        end
        if has_clubs and has_hearts then
            card.ability.extra.Sapphire = card.ability.extra.Sapphire * card.ability.extra.Garnet
            card.ability.extra.Ruby = card.ability.extra.Ruby * card.ability.extra.Garnet
			card_eval_status_text(card, "extra", nil, nil, nil, { message = localize("k_upgrade_ex"), colour = G.C.PURPLE })
            G.E_MANAGER:add_event(Event({
                func = function()
                    card:juice_up(0.5, 0.5)
                    return true
                end
            }))
        end
        return {
            xchips = card.ability.extra.Sapphire,
            xmult = card.ability.extra.Ruby,
			card = card
 }
    end
--]]
end
}

-- Peacock

SMODS.Joker {
    key = "peacock",
    atlas = "Atlas_Fantastic",
    pos = { x = 4, y = 2 },
    soul_pos = { x = 4, y = 3 },
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    cost = 100,
    rarity = "busterb_Fantastic",
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    unlocked = true,
    discovered = true,
    attributes = { "bustb_d", "all_bb", "bustj", "modify_card", "scaling", "asc", "chance", "editions" },
    config = {
        extra = {
            SA2Asc = 11,
            SA2Mod = 1,
            odds = 4
        }
    },

    in_pool = function(self, args)
        return true
    end,

    loc_vars = function(self, info_queue, card)
        local polychance, polyodds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'busterb_peacock_polychrome')
        return {
            vars = {
                number_format(card.ability.extra.SA2Asc),
                number_format(card.ability.extra.SA2Mod),
                number_format(polychance),
                number_format(polyodds)
            }
        }
    end,

    calculate = function(self, card, context)
        if context.forcetrigger then
            for k, v in ipairs (G.hand.cards) do
                v:set_edition({polychrome = true}, true)
            end
        end
        if context.individual and context.cardarea == G.play and not context.blueprint then
            local is_polychrome = context.other_card.edition and context.other_card.edition.polychrome
            if is_polychrome then
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "SA2Asc",
                scalar_value = "SA2Mod",
                scaling_message = {
                message = "+" ..(card.ability.extra.SA2Asc + card.ability.extra.SA2Mod).. " Asc Power",
                colour = G.C.GOLD
            }})
            else
                if SMODS.pseudorandom_probability(card, 'busterb_peacock_polychrome', 1, card.ability.extra.odds, 'busterb_peacock_polychrome') then
                    context.other_card:set_edition({ polychrome = true }, true)
                SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "SA2Asc",
                scalar_value = "SA2Mod",
                scaling_message = {
                message = "+" ..(card.ability.extra.SA2Asc + card.ability.extra.SA2Mod).. " Asc Power",
                colour = G.C.GOLD
            }})
 
                else
                end
            end
        end
        if context.joker_main and context.cardarea == G.jokers then
            return {
                asc = card.ability.extra.SA2Asc,
                card = card
            }
        end
    end
}


SMODS.Joker {
    key = "true_hyper_sonic",
    atlas = "Atlas_Fantastic",
    rarity = "busterb_Fantastic",
    cost = 20,
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    blueprint_compat = true,
    demicolon_compat = true,
    perishable_compat = false,
    discovered = true,
    unlocked = true,
    eternal_compat = true,
    pos = {
        x = 0,
        y = 4
    },
    soul_pos = {
        x = 0,
        y = 5
    },
    attributes = { "bustb_d", "all_bb", "bustj", "emult", "scaling" },
    config = {
        extra = {
            scale = 3,
        },
        immutable = {
            scale = 3
        }
    },
    
    loc_vars = function(self, info_queue, card)
        return {
            vars = { 
                number_format(card.ability.extra.scale),
                number_format(card.ability.extra.scale*1),
                number_format(card.ability.extra.scale*2),
                number_format(card.ability.extra.scale*3),
                number_format(card.ability.extra.scale*4),
            }
        }
    end,
    
    calculate = function(self, card, context)
    if context.scaling_card and context.scalar > 0 then
            context.scalar_table[context.scalar_value] = context.scalar * card.ability.extra.scale
            local new_scalar = context.scalar_table[context.scalar_value]
				return {
            override_scalar = new_scalar,
            override_message = {
            message = localize("k_busterb_upgrade"),
            text_colour = G.C.GRANDIOSE,
            colour = G.C.BBBLACK,
            sound = "slib_forcetrigger"
            }
		}
    end
end
}

-- The Unholy Joker that is Sisyphus Prime v2, it's not finished yet, and i don't plan to finish it anytime soon, so i will leave it here to rot as if it was a dead god.

--SMODS.Joker {
--    key = "new_sisyphus",
--    atlas = "placeholder",
--    rarity = "busterb_Fantastic",
--    cost = 100,
--    discovered = true,
--    unlocked = true,
--    eternal_compat = true,
--    blueprint_compat = true,
    --pos = { x = 0, y = 0 },
  --  soul_pos = { x = 0, y = 1 },
--    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    --config = {
      --  extra = {
    --        xchipsndollar_mod = 1, --1
  --          xchips = 1, --2
--            money_value = 1, --3
            --stack = 1, --4
          --  add = 1, --5
        --    stack_return = 1, --6
      --      gold_seal_retrigger = 1, --7
    --        { first_hand_triggered = false },
  --           { seal = 'Gold' }
--        }
--    },
--    loc_txt = {
--        name = "{C:gold,E:1,s:2}Sisyphus Prime v2 (wip){}",
--        text = {
--            "This Joker applies gold seals on first played hand,",
--            "gains {X:chips,C:white}X#1#{} Chips and {C:money}$#1#{} Money.",
--            "each time a card with a {C:gold}gold seal{} is played.",
--            "Retriggers played cards with a {C:gold}gold seal{}",
--            "stacks {X:chips,C:white}XChips{} and {C:money}Money{} for each played card,",
            --"which also resets on the final card.",
          --  "Gains an extra Stockpiling Power of {X:dark_edition,C:white}+#4#{} whenever a boss blind is selected.",
        --    "{C:inactive}Currently {}{X:chips,C:white}X#2#{}{C:inactive} Chips and {}{C:money}$#3#{C:inactive} Money.",
      --      "{C:inactive}Stockpiling Power: {}{X:dark_edition,C:white}X#5#{}{C:inactive}.){}"
     --   }
--    },
   -- loc_vars = function(self, info_queue, card)
       -- info_queue[#info_queue + 1] = { seal = 'Gold', config = { extra = 1.5 } }
        --return {
            --vars = {
--                card.ability.extra.xchipsndollar_mod,
             --   card.ability.extra.xchips,
           --     card.ability.extra.money_value,
         --       card.ability.extra.add,
         --       card.ability.extra.stack_return,
        --        card.ability.extra.stack,
      --          card.ability.extra.gold_seal_retrigger,
    --            card.ability.extra.stack_add,
  --          }
--        }
 --   end,
--    calculate = function(self, card, context)
--        -- stack XChips and money 
--        if context.individual and context.cardarea == G.play then
--            local is_talisman = context.other_card.seal and context.other_card.seal == 'Gold'
--            if is_talisman then
--                card.ability.extra.xchips = card.ability.extra.xchips + card.ability.extra.xchipsndollar_mod
--                card.ability.extra.money_value = card.ability.extra.money_value + card.ability.extra.xchipsndollar_mod
--                card_eval_status_text(card, 'extra', nil, nil, nil, {
--                    message = localize('k_upgrade_ex'),
--                    colour = G.C.GOLD,
--                    card = card
--                })
--            end
--            card.ability.extra.stack = card.ability.extra.stack * 2
--            local total_xchips = card.ability.extra.stack * card.ability.extra.xchips
--            local total_dollar = card.ability.extra.stack * card.ability.extra.money_value
--            if context.other_card == context.scoring_hand[#context.scoring_hand] then
--                card.ability.extra.stack = card.ability.extra.stack_return
--                card:juice_up(0.5, 0.5)
--                play_sound('holo1', 1, 0.5)
--                return {
--                    xchips = total_xchips,
--                    dollars = total_dollar,
--                }
--            end
--            return {
--                message = "Stockpiling X" .. total_xchips .. " Chips and $" .. total_dollar .. "!",
--                colour = G.C.GOLD,
--                card = card
--            }
--        end
--        -- Reset stack
--        if context.after then
--            card.ability.extra.stack = card.ability.extra.stack_return
--            return {
--                message = "Reset",
--                colour = G.C:inactive,
--                card = card
--            }
--        end
--        if context.setting_blind and G.GAME.blind.boss then
--            card.ability.extra.stack_return = card.ability.extra.add + card.ability.extra.stack_return
--            card.ability.extra.gold_seal_retrigger = card.ability.extra.gold_seal_retrigger + card.ability.extra.add
--            return {
--                message = localize('k_upgrade_ex'),
--                colour = G.C.EDITION,
--                card = card
--            }
--        end
--        -- Applies gold seals to the first played hand
--        if context.before and context.main_eval and G.GAME.current_round.hands_played == 0 and not card.ability.extra.first_hand_triggered then
--            local talisman_cards = 0
--            for _, playing_card in ipairs(context.scoring_hand) do
--               if not playing_card.seal or not playing_card.seal == 'Gold' then
--                    playing_card:set_seal('Gold', true)
--                    talisman_cards = talisman_cards + 1
--                end
--            end
--            if talisman_cards > 0 then
--                return {
--                    message = "Applied!",
--                    colour = G.C.GOLD
--                }
--            end
--        end
        
--        -- Retriggers gold seals
--        if context.repetition and context.cardarea == G.play and G.GAME.current_round.hands_played == 0 and not card.ability.extra.first_hand_triggered then
--            if context.other_card.seal and context.other_card.seal == 'Gold' then
--                return {
--                    repetitions = card.ability.extra.gold_seal_retrigger
--                }
--            end
--        end
--        -- Reset first hand trigger
--        if context.joker_main and G.GAME.current_round.hands_played == 0 and not card.ability.extra.first_hand_triggered then
--            card.ability.extra.first_hand_triggered = true
--            return nil, true
--        end
--        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
--            card.ability.extra.first_hand_triggered = false
--            return nil, true
--        end
--    end,
--     add_to_deck = function(self, card, from_debuff)
--        if not G.GAME.current_round.new_sisyphus_reset then
--            G.GAME.current_round.new_sisyphus_reset = true
--                    end
--                end
--}

--
-- This context is for when a voucher is bought/redeemed, don't forget this.
--
-- `context.buying_card and context.card.ability.set == "Voucher"`
--

-- ENA


SMODS.Joker {
    key = "dreamena",
    atlas = "Atlas_Fantastic",
    pos = { x = 1, y = 4 },
    soul_pos = { x = 1, y = 5 },
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = "busterb_Fantastic",
    cost = 100,
    blueprint_compat = true,
    demicolon_compat = true,
    eternal_compat = true,
    unlocked = true,
    discovered = true,
    attributes = { "bustb_d", "all_bb", "bustj", "joker_slot", "economy", "vouchers", "passive" },
    config = {
        extra = {
            joker_slots = 2,
            money_multiplier = 1,
            triggered = false,
            dollars = 4,
        },
},
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                number_format(math.min(1e100,card.ability.extra.money_multiplier)),
                math.min(100, card.ability.extra.joker_slots),
				number_format(card.ability.extra.dollars),
				number_format(to_big(card.ability.extra.dollars * (math.max(G.vouchers and #G.vouchers.cards+1 or 1,1)*math.min(1e100,card.ability.extra.money_multiplier)))),
            }
        }
    end,

    calculate = function(self, card, context)
        if context.starting_shop and not card.ability.extra.triggered then
    local pool = {}
    for _, v in ipairs(G.P_CENTER_POOLS.Voucher) do
        if not v.no_collection then
            pool[#pool + 1] = v.key
        end
    end

        local reseed = type(seed) == "string" and pseudoseed(seed) or seed
        local key = pseudorandom_element(pool, reseed)

    if key then            
                local voucher = SMODS.add_voucher_to_shop(key, false)
                voucher.cost = 0
    end
                card.ability.extra.triggered = true
        end
        -- Buying a voucher increases moneys and joker slots
        if (context.buying_card and context.card.ability.set == "Voucher") or context.forcetrigger then
            G.jokers:change_size(math.min(100, card.ability.extra.joker_slots))
            G.consumeables:change_size(math.min(100, card.ability.extra.joker_slots))
            card.ability.extra.triggered = false
--[[
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "dollars",
                scalar_value = "money_multiplier",
                operation = "X",
                scaling_message = { message = "$"..card.ability.extra.dollars, sound = "busterb_cashregister", colour = G.C.GOLD }
            })
--]]
        end
    end,
       calc_dollar_bonus = function(self, card)
		return lenient_bignum(to_big(card.ability.extra.dollars * (math.max(#G.vouchers.cards+1,1)*math.min(1e100,card.ability.extra.money_multiplier))))
    end
}
-- Maxwell

SMODS.Joker {
    key = "maxwell",
    atlas = "Atlas_Fantastic",
    pos = { x = 3, y = 4 },
    soul_pos = { x = 3, y = 5 },
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = "busterb_Fantastic",
    cost = 100,
    blueprint_compat = true,
    eternal_compat = true,
    unlocked = true,
    discovered = true,
    attributes = { "bustb_d", "all_bb", "bustj", "consumeables", "planet", "tarot", "spectral", "generation" },
    loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = { key = 'e_negative_consumable', set = 'Edition', config = { extra = 1 } }
        info_queue[#info_queue+1] = {key = "c_busterb_dream", set = "Spectral"}
		return { vars = { colours = {HEX('b00b69')} } }
    end,
    calculate = function(self, card, context)
        -- For every card held in hand, create a random negative consumable
    if context.joker_main then
        for k, v in ipairs(context.full_hand) do
            local c = SMODS.create_card({set = "Consumeables", soulable = true, edition = "e_negative"})
                    c:add_to_deck()
                    G.consumeables:emplace(c)
        end
    end
        -- sell this joker to create a negative dream card.
        if context.selling_self then
            SMODS.add_card({ key = "c_busterb_dream", edition = 'e_negative' })
        end
    end
}

SMODS.Joker{
   key = "neometalsonic",
    atlas = "Atlas_Fantastic",
    pos = { x = 2, y = 4 },
    soul_pos = { x = 2, y = 5},
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = "busterb_Fantastic",
    cost = 100,
    config = {
        extra = {
        },
        immutable = {
        }
    },
    blueprint_compat = true,
    eternal_compat = true,
    unlocked = true,
    discovered = true,
    attributes = { "bustb_d", "all_bb", "bustj", "retrigger" },
    loc_vars = function(self, info_queue, card)
        return { vars = { 
        } }
    end,
    calculate = function(self, card, context) 
        if context.retrigger_joker_check and not context.retrigger_joker then
			local num_retriggers = 0
			for i = 1, #G.jokers.cards do
				if
				card.T
				and context.other_card.T
				and (card.T.x + card.T.w / 2 > context.other_card.T.x + context.other_card.T.w / 2)
				then
					num_retriggers = num_retriggers + 1
				end
			end
			if
				card.T
				and context.other_card.T
				and (card.T.x + card.T.w / 2 > context.other_card.T.x + context.other_card.T.w / 2)
			then
				return {
					message = localize("k_again_ex"),
					repetitions = num_retriggers,
					card = card,
                    colour = G.C.BLUE
				}
			end
		end
    end
}

-- 15th Fantastic Joker: "" - Destroys the joker to the right to create a random negative joker of any rarity.


 SMODS.Joker {
 key = "spy",
    atlas = "Atlas_Fantastic",
    pos = { x = 4, y = 4 },
    soul_pos = { x = 4, y = 5 },
    pools = { ["Fantastic"] = true, ["bustjokers"] = true, ["all_bb_joker"] = true },
    rarity = "busterb_Fantastic",
    cost = 100,
    blueprint_compat = true,
    eternal_compat = true,
    unlocked = true,
    discovered = true,
    attributes = { "bustb_d", "all_bb", "bustj","destroy_card", "generation"},
    loc_vars = function(self, info_queue, card)
		return { vars = { " ", colours = { SMODS.Gradients["busterb_epileptic"] } } }
    end,
calculate = function(self, card, context)
    if context.setting_blind and not context.blueprint then
            local my_pos = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    my_pos = i
                    break
                end
            end
            if my_pos and G.jokers.cards[my_pos + 1] and not SMODS.is_eternal(G.jokers.cards[my_pos + 1], card) and not G.jokers.cards[my_pos + 1].getting_sliced then
                local sliced_card = G.jokers.cards[my_pos + 1]
                sliced_card.getting_sliced = true
                G.GAME.joker_buffer = G.GAME.joker_buffer - 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.GAME.joker_buffer = 0
                        card:juice_up(0.8, 0.8)
                        sliced_card:start_dissolve({ HEX("57ecab") }, nil, 1.6)
                        play_sound('busterb_crit', 0.96 + math.random() * 0.08)
                        return true
                    end
                }))
                card_eval_status_text(card, "extra", nil, nil, nil, {
				message = "Critical Hit!",
				colour = G.C.GREEN,
				no_juice = true,
			})
        local rarity_map = {
  busterb_Grandiose = 'busterb_Dreamy',
  busterb_Eldritch = 'busterb_Fantastic',
  busterb_technopotent = "busterb_Fantastic",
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

local _, key = pseudorandom_element(SMODS.Rarities, "cogito")
           key = rarity_map[key] or key
        local card = SMODS.add_card { set = "Joker", rarity = key, edition = 'e_negative', area = G.jokers }
			return nil, true
		    end
        end
    end
}


-- SMODS.Atlas {
--    key = "",
--    path = "",
--    px = 71,
--    py = 95
-- }
