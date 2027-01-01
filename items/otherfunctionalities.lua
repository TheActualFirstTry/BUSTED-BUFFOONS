BustB.Food = {
  j_gros_michel = true,
  j_ice_cream = true,
  j_cavendish = true,
  j_turtle_bean = true,
  j_diet_cola = true,
  j_popcorn = true,
  j_ramen = true,
  j_selzer = true,
  j_egg = true,
}
if not SMODS.ObjectTypes.Food then
    SMODS.ObjectType {
        key = 'Food',
        default = 'j_gros_michel',
        cards = copy_table(BustB.Food)
    }
end

local attributes = {
    "consumeables", "pizza", "bootleg", "infinity", "bustj", "all_bb", "bustb_d", "bustb_s", "eldritch", "m_blind", "gem", "bonus_effects"
}

for _, v in ipairs(attributes) do
    SMODS.Attribute { key = v }
end

SMODS.Attribute{ key = "m_blind" }
--[[
function eldritchspawn(deez)
SMODS.add_card{ 
            set = "Joker", 
            attributes = {"eldritch"}, 
            area = G.jokers, 
            edition = 'e_negative', 
            stickers = {'busterb_omega'}, 
            force_stickers = true,
            key_append = deez }
end
--]]
BustB.clock = 30

G.E_MANAGER.queues.q = {}

--STOLEN FROM YAHIAMICE
function DTE(type,tick)
    if type == "Grandfind" and math.fmod(BustB.updoot,100) then
    ease_colour(G.C.DYN_UI.MAIN, SMODS.Gradients["busterb_grand"])
    ease_background_colour({new_colour = SMODS.Gradients["busterb_grand"], special_colour = darken(G.C.BLACK, 0.2), contrast = 1.5})
    end
    if type == "Gaiafind" and math.fmod(BustB.updoot,100) then
        ease_colour(HEX("f3f3f3"), SMODS.Gradients["busterb_technopotentgradient"])
		ease_background_colour({ new_colour = SMODS.Gradients["busterb_technopotentgradient"], special_colour = G.C.BBBLACK, contrast = 2 })
    end
    if type == "bgdark" and math.fmod(BustB.updoot,100) then
        ease_colour(HEX("181818"), HEX("3f3f3f"))
		ease_background_colour({ new_colour = HEX("181818"), special_colour = HEX("3f3f3f") })
    end
    --[[
    G.hermescheck = false
    if type == "G.hermesclock" and math.fmod(BustB.updoot,100) == 0 then
         if G.SETTINGS.paused == false and G.STATE ~= G.STATES.HAND_PLAYED and G.STATE ~= G.STATES.GAME_OVER then
        if G.hermescheck == false then
        if G.hermesclock >= 1 then
            G.hermesclock = G.hermesclock - 1
                                attention_text({
								text = tostring(math.abs(G.hermesclock)),
								scale = 2,
                                hold = 1,
								backdrop_colour = G.C.CLEAR,
                                major = G.play,
                                align = 'tm',
								offset = {x = 0, y = -.5}
							})
            play_sound("generic1",2,0.5)
        end
        if G.hermesclock <= 0 then
            ease_hands_played(-1)
            G.hermescheck = true
        end
    end
        if G.hermescheck == true then
            G.hermesclock = BustB.clock
            play_sound("generic1",2,0.5)
        end
    end
end
--]]
end
local updort = Game.update
function Game:update(dt)
    updort(self, dt)

    if BustB.updoot == nil then BustB.updoot = 0 end
    if BustB.dtc == nil then BustB.dtc = 0 end
    BustB.dtc = BustB.dtc+dt
    BustB.dt = dt

    while BustB.dtc >= 0.010 do
        BustB.updoot = BustB.updoot + 1
        BustB.dtc = BustB.dtc - 0.010
        if G.GAME.busterb_bgdark == true then DTE("bgdark",0) end
        if BustB.current_mod.config.BustedBuffoons.jokerbg == true then
        if G.jokers and G.jokers.cards then
        G.GAME.gfind = false
        G.GAME.gafind = false
        for k,v in ipairs(G.jokers.cards) do
            if (not (G.GAME.blind and G.GAME.blind.in_blind and G.GAME.blind.config.blind.mblind == true)) and (not(G.pack_cards and G.pack_cards.cards and #G.pack_cards.cards > 0 )) then
            if (v.config.center.rarity == "busterb_Grandiose" or v.config.center.rarity == "busterb_Eldritch") and v.config.center.rarity ~= "busterb_technopotent" then
                G.GAME.gfind = true
                G.GAME.gafind = false
                break
            else G.GAME.gfind = false end
            if (v.config.center.key == "j_busterb_codegaia" and G.GAME.busterb_gaia == true) then
                G.GAME.gfind = false
                G.GAME.gafind = true
                break
            end
        end
    end
    else G.GAME.gafind = false end
    if G.GAME.gfind == true and G.GAME.gafind == false then DTE("Grandfind",0) elseif G.GAME.gafind == true then DTE("Gaiafind",0) else return nil end
    end
        if G.GAME.blind and not G.GAME.blind.disabled then
--            if G.GAME.blind.name == 'Hermes' then DTE("G.hermesclock",0) end
        end
    end
end

function losekinda()
                G.E_MANAGER:add_event(Event({
                    func = function()
                        if G.STATE ~= G.STATES.SELECTING_HAND then
                            return
                        end
                        G.STATE = G.STATES.HAND_PLAYED
                        G.STATE_COMPLETE = false
                        G.STATE = G.STATES.GAME_OVER
                        end_round()
                    end
    }))
end

function legendarydefeat()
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
                    func = function()
--[[
local min = -10
local max = 10
local poop = 20
for i = 1, poop do
    local x = min + (i - 1) * ((max - min) / (poop - 1))    
    attention_text({
        text = tostring(""),
        scale = 0.25, 
        hold = 1,
        major = G.ROOM_ATTACH,
        backdrop_colour = G.C.BBBLACK,
        colour = G.C.WHITE,
        align = 'cm',
        offset = { x = x, y = -4 }
    })
    attention_text({
        text = tostring(""),
        scale = 0.25, 
        hold = 1,
        major = G.ROOM_ATTACH,
        backdrop_colour = G.C.BBBLACK,
        colour = G.C.WHITE,
        align = 'cm',
        offset = { x = x, y = 0 }
    })
end
--]]
local rad = 5
for y = -rad, rad do
    for x = -rad, rad do
        if math.abs(x) + math.abs(y) == rad then
            attention_text({
                text = " ",
                scale = 0.25,
                hold = 1,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.BBBLACK,
                colour = G.C.WHITE,
                align = "cm",
                offset = {
                    x = x,
                    y = y - 1
                }
            })
        end
    end
end

local rad2 = 10
for y = -rad2, rad2 do
    for x = -rad2, rad2 do
        if math.abs(x) + math.abs(y) == rad2 then
            attention_text({
                text = " ",
                scale = 0.25,
                hold = 1,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.RED,
                colour = G.C.WHITE,
                align = "cm",
                offset = {
                    x = x,
                    y = y - 1
                }
            })
        end
    end
end

local rad3 = 15
for y = -rad3, rad3 do
    for x = -rad3, rad3 do
        if math.abs(x) + math.abs(y) == rad3 then
            attention_text({
                text = " ",
                scale = 0.25,
                hold = 1,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.BLUE,
                colour = G.C.WHITE,
                align = "cm",
                offset = {
                    x = x,
                    y = y - 1
                }
            })
        end
    end
end
             attention_text({
                text = tostring(localize("k_busterb_mythical_blind_defeat")),
                scale = 2.5, 
                hold = 4,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.CLEAR,
                colour = G.C.RED,
                align = 'cm',
                offset = { x = 0, y = -2}
              })
              return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
               func = function()
                G.GAME.mdoubled = false
                SMODS.calculate_context({ boss_mythical_beaten = true })
               return true
           end
        }))
end

function eldritchspawn(deez)
if BustB.current_mod.config.BustedBuffoons.aura == true then
    legendarydefeat()
end
local c = SMODS.add_card{ 
            set = "Joker", 
            attributes = { "eldritch"}, 
            area = G.jokers, 
            edition = 'e_negative', 
            stickers = {'busterb_omega'}, 
            force_stickers = true,
            allow_duplicates = true,
            key_append = deez }
if BustB.current_mod.config.BustedBuffoons.aura == true then
    G.E_MANAGER:add_event(Event({
        func = function()
            attention_text({
                text = localize("k_busterb_mythical_blind_defeat2"),
                scale = 1, 
                hold = 4,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.CLEAR,
                colour = G.C.WHITE,
                align = 'cm',
                offset = { x = 0, y = 0.5}
              })
            attention_text({
                text = tostring(c.config.center.display.name),
--                text = "PLACEHOLDER",
                scale = 1.5, 
                hold = 4,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.CLEAR,
                colour = c.config.center.display.colour,
--                colour = G.C.WHITE,
                align = 'cm',
                offset = { x = 0, y = 2}
              })
            attention_text({
                text = localize("k_busterb_mythical_blind_defeat3"),
                scale = 1, 
                hold = 4,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.CLEAR,
                colour = G.C.WHITE,
                align = 'cm',
                offset = { x = 0, y = 3.5}
              })
              return true
            end
        }))
    end
end

BustB.DionysusDrunk = nil

BustB.mblinds = {}
function BustB.mblindstore()
    BustB.mblinds = {}
    for k, v in pairs(G.P_BLINDS) do
        if v.mblind then
            table.insert(BustB.mblinds, k)
        end
    end
    return BustB.mblinds
end

--[[
function BustB.m_blind_randomizer(k)
for k,v in pairs(G.P_BLINDS) do
    if v.mblind == true then
        BustB.mblinds[#BustB.mblinds+1] = v
    end
end
k = pseudorandom_element(BustB.mblinds, "busterb_m_blind_seed")
end
--]]

function blind_spawn(key, state)
    G.GAME.round_resets.blind_choices.Boss = key
    if G.STATE == G.STATES.BLIND_SELECT then
    local par = G.blind_select_opts.boss.parent
    G.blind_select_opts.boss = UIBox {
        T = {par.T.x, 0, 0, 0},
        definition = {
            n = G.UIT.ROOT,
            config = {
                align = "cm",
                colour = G.C.CLEAR
            },
            nodes = {UIBox_dyn_container({create_UIBox_blind_choice('Boss')}, false,
                get_blind_main_colour('Boss'), mix_colours(G.C.BLACK, get_blind_main_colour('Boss'), 0.8))}
        },
        config = {
            align = "bmi",
            offset = {
                x = 0,
                y = G.ROOM.T.y + 9
            },
            major = par,
            xy_bond = 'Weak'
        }
    }
    G.E_MANAGER:add_event(Event({
    func = function()
    par.config.object = G.blind_select_opts.boss
    par.config.object:recalculate()
    G.blind_select_opts.boss.parent = par
    G.blind_select_opts.boss.alignment.offset.y = 0
    return true
    end,
    }))
    if state == false then
        G.STATE_COMPLETE = false
    end
end
--[[
    for i = 1, #G.GAME.tags do
        if G.GAME.tags[i]:apply_to_run({
            type = 'new_blind_choice'
        }) then
            break
        end
    end
--]]
end
BustB.rarity_map = {
  Common = 'Rare',
  Uncommon = 'Rare',
  cry_cursed = 'cry_exotic',
  crp_self_insert = 'crp_mythic',
  crp_trash = 'crp_mythic',
  crp_abysmal = 'crp_mythic',
  crp_exomythic = "crp_mythic",
  crp_2exomythic4me = "crp_mythic",
  crp_22exomythic4mecipe = "crp_mythic",
  crp_exomythicepicawesomeuncommon2mexotic22exomythic4mecipe = "crp_mythic",
  crp_all = "crp_mythic",
  unik_detrimental = 'unik_ancient',
  valk_supercursed = 'valk_exquisite',
  jen_junk = 'Rare',
  jen_omegatranscendent = 'Legendary',
  jen_omnipotent = 'Legendary',
  jen_transcendent = 'Legendary',
  jen_ritualistic = 'Legendary',
  jen_miscellaneous = 'Rare',
  bos_transcendent = 'Legendary',
  bos_miscellaneous = 'Rare',
  gj_detri = "gj_uniq",
  ocstobal_challengeexclusive = "ocstobal_omega",
  ocstobal_absolute_curse = "ocstobal_beyondexotic",
  ocstobal_cursed = "ocstobal_unique",
  may_mythic = "may_paradoxical",
  may_transcendent = "may_paradoxical",
  may_interdimensional = "may_paradoxical",
  may_ethereal = "may_paradoxical",
  may_hyperascendant = "may_paradoxical",
  busterb_Eldritch = "busterb_Fantastic",
  busterb_Grandiose = "busterb_Fantastic",
  busterb_technopotent = "busterb_Fantastic"
}
function BustB.random_rarity_spawn(seed, edition)
local _, key = pseudorandom_element(SMODS.Rarities, seed)
    key = BustB.rarity_map[key] or key
    SMODS.add_card { set = "Joker", rarity = key, edition = edition or nil, area = G.jokers }
end

function BustB.rarespawn(seed, bool)
    BustB.rarepool = {}
    for _, v in ipairs(G.P_CENTER_POOLS.Consumeables) do
        if v.hidden and not (v.set == "jen_omegaconsumable" or v.set == "jen_ability") then
            if not (bool == true and v.key == "c_busterb_admin") then
                BustB.rarepool[#BustB.rarepool + 1] = v.key
            end
        end
    end

    local reseed = type(seed) == "string" and pseudoseed(seed) or seed
    BustB.rare_random_key = pseudorandom_element(BustB.rarepool, reseed)
    if BustB.rare_random_key then
        SMODS.add_card({ key = BustB.rare_random_key })
    end
end

function BustB.rndjkr(seed)
    local pool = {}
    for _, v in ipairs(G.P_CENTER_POOLS.Joker) do
        if not v.no_collection then
            pool[#pool + 1] = v.key
        end
    end

        local reseed = type(seed) == "string" and pseudoseed(seed) or seed
        local key = pseudorandom_element(pool, reseed)

    if key then
        return SMODS.add_card({ key = key, area = G.jokers })
    end
end
BustB.mythic = false

function mythical_blind_spawn()
                    BustB.mythic = true
                    G.E_MANAGER:add_event(Event({
                    func = function()
                        if not BustB.mblinds or #BustB.mblinds == 0 then
                        BustB.mblindstore()
                        end
                    local bl = "Small"
                    for i, v in pairs(G.GAME.round_resets.blind_states) do
                        if v == "Select" or v == "Current" then bl = i end
                    end
                    local g = pseudorandom_element(BustB.mblinds, pseudoseed("busterb_trial"))
                    G.GAME.round_resets.blind_choices[bl] = g
                            if BustB.current_mod.config.BustedBuffoons.aura == true then
                            end
                        if G.blind_select then
                            if BustB.current_mod.config.BustedBuffoons.aura == true then
                                    attention_text({
                                        text = tostring(G.P_BLINDS[g].name),
                                        scale = 3,
                                        hold = 1.5,
                                        backdrop_colour = G.C.CLEAR,
                                        colour = G.P_BLINDS[g].boss_colour,
                                        align = 'cm',
                                        major = G.ROOM_ATTACH,
                                        offset = { x = 0, y = -2 }
                                    })
                                    attention_text({
                                        text = localize("k_busterb_mythical_blind_select2"),
                                        scale = 2,
                                        hold = 1.5,
                                        backdrop_colour = G.C.CLEAR,
                                        align = 'cm',
                                        major = G.ROOM_ATTACH,
                                        offset = { x = 0, y = 0.5 }
                                    })                            
                        play_sound("busterb_weird")
                        play_sound("slib_forcetrigger", 0.4)
                        G.ROOM.jiggle = G.ROOM.jiggle + 35
                        end
                         G.blind_select:remove()
                        G.blind_prompt_box:remove()
                        G.STATE_COMPLETE = false
                            else                    
                        G.E_MANAGER:add_event(Event({
                        func = function()
                        if not BustB.mblinds or #BustB.mblinds == 0 then
                        BustB.mblindstore()
                        end
                        G.E_MANAGER:add_event(Event({
                        func = function()
                        G.GAME.mdoubled = true
                        G.GAME.blind:disable()
                        G.GAME.blind.loc_debuff_lines = {}
		                G.FUNCS.HUD_blind_debuff(G.HUD_blind:get_UIE_by_ID('HUD_blind_debuff'))
                        G.GAME.blind:set_blind(G.P_BLINDS[g])
                        if G.GAME.blind.name == "Hestia" then
                            if not G.GAME.blind.disabled then
                                        if G.GAME.blind.in_blind and G.jokers.config.card_limit > 0 then
                                        local empty = G.jokers.config.card_limit - #G.jokers.cards
                                            for i = 1, math.min(25, empty) do
                                            local c = SMODS.add_card{attributes = {"food"}, area = G.jokers, force_stickers = true, stickers = { "eternal" } }
                                            Spectrallib.add_bonus_effect(c, BustB.poll_hestia("busterb_hestia") )
                                        end
                                    end
                                end
                            end
                        if BustB.current_mod.config.BustedBuffoons.aura == true then
                                    ease_colour(G.C.BBBLACK, G.P_BLINDS[g].boss_colour)
                                    ease_background_colour({ new_colour = G.P_BLINDS[g].boss_colour, special_colour = HEX("3f3f3f") })
                                    attention_text({
                                        text = tostring(G.P_BLINDS[g].name),
                                        scale = 3,
                                        hold = 1.5,
                                        backdrop_colour = G.C.CLEAR,
                                        colour = G.P_BLINDS[g].boss_colour,
                                        align = 'cm',
                                        major = G.ROOM_ATTACH,
                                        offset = { x = 0, y = -2 }
                                    })
                                    attention_text({
                                        text = localize("k_busterb_mythical_blind_select2"),
                                        scale = 2,
                                        hold = 1.5,
                                        backdrop_colour = G.C.CLEAR,
                                        align = 'cm',
                                        major = G.ROOM_ATTACH,
                                        offset = { x = 0, y = 0.5 }
                                    })                            
                        play_sound("busterb_weird")
                        play_sound("slib_forcetrigger", 0.4)
                        G.ROOM.jiggle = G.ROOM.jiggle + 35
                        end
                        return true
                        end,
                        }))
                        return true
                        end,
                        }))
                        end
                return true
                end
                }))
end


--mythical_blind_spawn()

function BustB.n_tag()
	if not G.GAME.tags then return 0 end
	local tags = 0
	for k, v in pairs(G.GAME.tags) do
		tags = tags + 1
	end
	return tags
end

function BustB.bosscheck()
if next(SMODS.find_mod("NotJustYet")) then
    if 
    G.STATE_COMPLETE == true
    and G.STATE ~= G.STATES.GAME_OVER 
    and G.FUNCS.njy_endround == true 
    then
        return true end
    elseif 
    G.STATE_COMPLETE == true 
    and G.STATE ~= G.STATES.GAME_OVER 
    then
        return true
    end
end

function BustB.uht_snd(volume, pitch, delay)
    return {
        sound = "button", volume = volume,
        pitch = pitch, delay = delay
    }
end
function BustB.JUICE_CARD_EVENT(card, delay)
    Spectrallib.event{
        function ()
            if card and card.juice_up then
                card:juice_up(0.8, 0.5)
            end
            G.TAROT_INTERRUPT_PULSE = nil
            return true
        end,
        trigger = 'after',
        delay = delay or 0.9
    }
end


BustB.as_rate = 0.02

local ebl = function()
            G.hand_text_area.blind_chips:juice_up()
            G.GAME.blind.chips = (G.GAME.blind.chips) ^ (G.GAME.sdb_mult)
            attention_text({
            text = "^"..tostring(G.GAME.sdb_mult) .." ".. localize("k_busterb_bls"),
            scale = 1,
            hold = 1,
            backdrop_colour = Spectrallib.eblindsize,
            colour = G.C.WHITE,
            align = 'cm',
            major = G.ROOM_ATTACH,
            offset = {x = 0, y = -2}
            })
            play_sound("slib_eblindsize")
end

function BustB.flip_joker(card)
            Spectrallib.flip_then({card}, function()
            local _, key = pseudorandom_element(SMODS.Rarities, "BustB_flip")
                local jokerkey = pseudorandom_element(G.P_CENTER_POOLS.Joker, "BustB_flipjoker")
                card:set_ability(jokerkey)
            end)
        end

function Spectrallib.get_bg_colour()
    if G.GAME.dark_trial == true then
    return G.C.BBBLACK
    end
    return G.C.BLIND['Small']
end    

        
SMODS.current_mod.calculate = function(self, context)
    local trialuse = context.using_consumeable and context.consumeable.config.center.key == "c_busterb_trial" and not (G.GAME.blind and G.GAME.blind.in_blind)
    if trialuse then
        G.GAME.dark_trial = true
end    
    local asriel_count = #SMODS.find_card("j_busterb_asriel")
    for _, v in ipairs(G.P_CENTER_POOLS.Consumeables) do
        if v.hidden and v.soul_rate then
            v._og_soul_rate = v._og_soul_rate or v.soul_rate
            v.soul_rate = asriel_count > 0 and (BustB.as_rate * asriel_count) or v._og_soul_rate
        end
    end
    if context.fix_probability and Card.is(context.trigger_obj, Card) then
        if context.trigger_obj.ability.busterb_nilcard then
    return {denominator = 0}
        end
        if context.trigger_obj.ability.busterb_stevencard then
    return {numerator = 0}
        end
    end
    if G.GAME.blind and G.GAME.blind.in_blind then
        G.GAME.dark_trial = false
        local fanuse = context.using_consumeable and context.consumeable.config.center.key == "c_busterb_Fantasy" 
        if fanuse then
            ebl()
        end
        if to_big(G.GAME.sdb_buffer) > to_big(0) and not fanuse then
            G.GAME.sdb_buffer = 0
            ebl()
       end
        if G.GAME.blind.config.blind.mblind == true and G.GAME.blind.disabled and G.GAME.mdoubled ~= true then
            if BustB.current_mod.config.BustedBuffoons.aura == true then
            G.GAME.mdoubled = true
            G.ROOM.jiggle = G.ROOM.jiggle + 35
            attention_text({
            text = localize("k_busterb_mythical_blind_detect"),
            scale = 2,
            hold = 5,
            backdrop_colour = G.C.BBBLACK,
            colour = G.C.BLOODRED,
            align = 'cm',
            major = G.ROOM_ATTACH,
            offset = {x = 0, y = -2}
            })
            attention_text({
            text = localize("k_busterb_mythical_blind_detect2"),
            scale = 1.5,
            hold = 5,
            backdrop_colour = G.C.BBBLACK,
            colour = G.C.BLOODRED,
            align = 'cm',
            major = G.ROOM_ATTACH,
            offset = {x = 0, y = 1}
            })
            play_sound("busterb_weird")
            play_sound("slib_forcetrigger", 0.4)
            end
            return { eeblindsize = 1.5, card = G.GAME.blind }
        end
    end
end

SMODS.Joker:take_ownership('cavendish', {
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if SMODS.pseudorandom_probability(card, 'vremade_cavendish', 1, card.ability.extra.odds) then
                G.GAME.pool_flags.busterb_cavendish_extinct = true
            end
        end
    end
}, true)

function AstroPower()

end

-- Convert a card or set of cards into the card(s) after it, with the order being based on the Collection.
---@param cards Card|Card[]
---@param from_card Card The card causing the conversion.
---@return nil
function BustB.increase_cards(cards, from_card)
    if cards.ability then cards = {cards} end
    Spectrallib.flip_then(cards, function(cardd)
        local ind = BustB.increment_index(cardd, cardd.config.center.set, true)
        if G.P_CENTER_POOLS.Joker[ind] then
            cardd:set_ability(G.P_CENTER_POOLS.Joker[ind])
        end
        cardd.area:remove_from_highlighted(from_card)
    end)
end

---@param card Card
---@param pool string Index of G.P_CENTER_POOLS
---@param strict? boolean If true, the card considered "next" must actually be able to appear in gameplay.
---@return integer
function BustB.increment_index(card, pool, strict)
    local i = 0
    for x, v in pairs(G.P_CENTER_POOLS[pool]) do
        if card.config and v.key == card.config.center_key then
            i = x + 1 -- next
            break
        end
    end
    if strict then
        while (
            G.P_CENTER_POOLS[pool]
            and G.P_CENTER_POOLS[pool][i]
            and (
                G.P_CENTER_POOLS[pool][i].no_doe
                or G.P_CENTER_POOLS[pool][i].no_collection
            )
        )
        do i = i + 1 end
    end
    if i > 1 then i = 1 end
    return i
end

function get_next_rarity(c)
    local current_rarity = c.config.center.rarity
    local target_rarity = nil
    if current_rarity == 1 then
        target_rarity = 2
    elseif current_rarity == 2 then
        target_rarity = 3
    elseif current_rarity == 3 then
        target_rarity = "busterb_Dreamy"
    elseif current_rarity == "busterb_Dreamy" or current_rarity == "cry_epic" or current_rarity == "entr_void" or current_rarity == "valk_renowned" then
        target_rarity = 4
    elseif current_rarity == 4 then
        target_rarity = "busterb_Fantastic"
    elseif current_rarity == "busterb_Fantastic" or current_rarity == "cry_exotic" or current_rarity == "entr_entropic" or current_rarity == "valk_exquisite" or current_rarity == "unik_ancient" then
        target_rarity = "busterb_Grandiose"
    elseif current_rarity == "busterb_Grandiose" then
        target_rarity = "busterb_Eldritch"
    else
        target_rarity = "busterb_Eldritch"
    end

    local pool = {}
    for k, v in pairs(G.P_CENTERS) do
        if v.set == "Joker" and v.rarity == target_rarity and not v.unlocked == false then
            table.insert(pool, k)
        end
    end

    if #pool > 0 then
        return pseudorandom_element(pool, pseudoseed("transcend"))
    end

    return nil
end

function BustB.upgrade_joker(card)
    local next_key = get_next_rarity(card)
    if next_key and G.P_CENTERS[next_key] then
        local target_center = G.P_CENTERS[next_key]
        
        Spectrallib.flip_then({card}, function()
            card:set_ability(target_center)
--            SMODS.calculate_effect({message = localize("k_busterb_upgrade"), colour = G.C.BBBLACK, text_colour = G.C.GRANDIOSE},card)
        end)
    end
end

function BustB.tagspawning(seed)
-- I'm gonna fucking kill whoever was responsible for this
    if next(SMODS.find_mod("Cryptid")) then
        			local tag_key
			repeat
				tag_key = get_next_tag_key("cry_pity_prize")
			until tag_key ~= "tag_boss" and tag_key ~= "tag_cry_gambler" --I saw pickle not generating boss tags because it apparently causes issues, so I did the same here

			local tag = Cryptid.get_next_tag()
			if tag then
				tag_key = tag
			end
			-- this is my first time seeing repeat... wtf
			-- ^^ using repeat...until in this economy? absurd!
			local tag = Tag(tag_key)
			tag.ability.shiny = Cryptid.is_shiny()
			if tag.name == "Orbital Tag" then
				local _poker_hands = {}
				for k, v in pairs(G.GAME.hands) do
					if v.visible then
						_poker_hands[#_poker_hands + 1] = k
					end
				end
				tag.ability.orbital_hand = pseudorandom_element(_poker_hands, pseudoseed("cry_pity_prize"))
			end
			add_tag(tag)
			if
				Card.get_gameset(card) == "modest"
				and ((not context.blueprint and not context.retrigger_joker) or context.forcetrigger)
			then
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
				card_eval_status_text(
					card,
					"extra",
					nil,
					nil,
					nil,
					{ message = localize("k_extinct_ex"), colour = G.C.FILTER }
				)
			end
			return nil, true
    else
        local tag_pool = get_current_pool('Tag')
        local selected_tag = pseudorandom_element(tag_pool, 'busterb_grahkon')
        local it = 1
        while selected_tag == 'UNAVAILABLE' do
            it = it + 1
            selected_tag = pseudorandom_element(tag_pool, 'busterb_grahkon_resample'..it)
        end
        add_tag(Tag(selected_tag, false, 'Small'))
    end
end

function SMODS.current_mod.reset_game_globals(run_start)
    if run_start then
        G.GAME.dark_trial = nil
        G.GAME.fan_used = 0
        G.GAME.sdb_mult = 1.5
        G.GAME.machina_rate = 0
        G.GAME.busterb_hatestart = false
    end
    reset_busterb_isaac_rarity()
end

-- SUMMONING GAIA AT 3AM (GONE WRONG)

BustB.adminchatter = {
    "DOESN'T THIS FEEL FAMILIAR?",
    "REMEMBER THIS?",
    "KOSMOS COULD NEVER",
    "HERE WE GO...",
    "SOMEBODY STOP ME!!!",
    "INTRODUCING, THE MARY SUE HERSELF...",
    "ONLY I CAN BEAT GOKU",
    "TO INFINITY AND BEYOND",
    "HAPPY FEET, WOMBO COMBO",
    "DAT AIN'T FALCO",
    "SCREW THE LAWS OF BALANCE!",
    "I AM REAWAKENED",
    "FUCK YOU",
    "UH OH!!!",
    "HIT ME!",
    "CHROMAKOPIA GREEN LIKE PICKLE RICK",
    "> HORSE WALKS IN",
    "I CAN DELIBERATELY SAVE YOUR VOLUME TO ZERO",
    "I CAN ALSO DELIBERATELY FORCE YOUR VOLUME TO A SET VALUE",
    "DRAMATIC ENTRANCE",
    "HI POLTERWORX FANS, HERE'S A NEAT LITTLE HOMAGE",
    "I FUCKING LOVE XCHIPS"
}


function BustB.gaia_spawningtest()
            ease_colour(HEX("FF1818"), HEX("3f3f3f"))
		ease_background_colour({ new_colour = HEX("FF1818"), special_colour = HEX("3f3f3f") })
        local storedvol = G.SETTINGS.SOUND.music_volume
        G.SETTINGS.SOUND.music_volume = 0
        play_sound("busterb_weird")
        play_sound("slib_forcetrigger", 0.4)
            attention_text({
            text = BustB.adminchatter[math.random(#BustB.adminchatter)],
            scale = .75,
            hold = 4,
            backdrop_colour = G.C.BBBLACK,
            colour = HEX('FF1818'),
            align = 'cm',
            major = G.ROOM_ATTACH,
            offset = {x = 0, y =0}
            })
        G.E_MANAGER:add_event(Event({
        delay = 4,
        trigger = 'before',
        func = function()
        return true
        end,
        }))
        G.E_MANAGER:add_event(Event({
        func = function()
        ease_colour(HEX("f3f3f3"), SMODS.Gradients["busterb_technopotentgradient"])
		ease_background_colour({ new_colour = SMODS.Gradients["busterb_technopotentgradient"], special_colour = G.C.BBBLACK, contrast = 2 })
        return true
        end,
        }))
        for i = 1, 10 do
        G.E_MANAGER:add_event(Event({
        delay = 1,
        func = function()
            for i = 1, 10 do
            attention_text({
            text = tostring(math.random(0,9)),
            scale = tostring(math.random(0.1,9.9)),
            hold = 0.5,
            backdrop_colour = G.C.CLEAR,
            colour = G.C.TECHNO,
            align = 'cm',
            major = G.ROOM_ATTACH,
            offset = {x = math.random(-19.999, 19.999), y = math.random(-19.999, 19.999)}
            })
        end
            return true
        end,
        }))
                                G.E_MANAGER:add_event(Event({
						trigger = 'before',
						delay = 0.4,
						func = function()
							attention_text({
                                text = BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)]..BustB.charUNT[math.random(#BustB.charUNT)],
								scale = math.random(0.01,5),
                                hold = 0.5,
                                backdrop_colour = HEX("3f3f3f"),
								align = 'cm',
        						major = G.ROOM_ATTACH,
								offset = {x = math.random(-5,5), y = math.random(-5,5)}
							})
                            	attention_text({
                                text = "+"..math.random(1,100000).." Mult",
								scale = math.random(0.01,5),
                                hold = 0.5,
                                backdrop_colour = G.C.TECHNO,
								align = 'cm',
        						major = G.ROOM_ATTACH,
								offset = {x = math.random(-5,5), y = math.random(-5,5)}
							})
                            	attention_text({
                                text = "+"..math.random(1,100000),
								scale = math.random(0.01,5),
                                hold = 0.5,
                                backdrop_colour = G.C.TECHNO,
								align = 'cm',
        						major = G.ROOM_ATTACH,
								offset = {x = math.random(-5,5), y = math.random(-5,5)}
							})                            	
                            attention_text({
                                text = localize("slib_forcetrigger_ex"),
								scale = math.random(0.01,5),
                                hold = 0.5,
                                backdrop_colour = G.C.TECHNO,
								align = 'cm',
        						major = G.ROOM_ATTACH,
								offset = {x = math.random(-5,5), y = math.random(-5,5)}
							})
							play_sound('slib_forcetrigger')
							play_sound('chips1',math.random(0.6,1.2))
							play_sound('multhit1',math.random(0.6,1.2))
							play_sound('busterb_mystery',1, 0.5)
							G.ROOM.jiggle = G.ROOM.jiggle + 15
							return true
                        end
						}))  
    end
        G.E_MANAGER:add_event(Event({
        delay = 0,
        trigger = 'after',
        func = function()
        G.GAME.busterb_bgdark = true
        return true
        end,
        }))
        G.E_MANAGER:add_event(Event({
        delay = 4,
        trigger = 'before',
        func = function()
        return true
        end,
        }))
        delay(2)
                        G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.2,
                           func = function()
                            play_sound("busterb_bang")
                            G.GAME.busterb_bgdark = false
                           return true
                       end
                    }))
                    delay(0.4)
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.2,
                           func = function()
                            local c = SMODS.add_card{key="j_busterb_codegaia"}
                            c:juice_up(100,100)
                            G.SETTINGS.SOUND.music_volume = storedvol
                            G.GAME.busterb_gaia = true
                            play_sound("busterb_note")
                            play_sound("busterb_gonerlaugh")
                            G.ROOM.jiggle = G.ROOM.jiggle + 100
                           return true
                       end
                    }))

            G.E_MANAGER:add_event(Event({
                    func = function()
local rad = 5
for y = -rad, rad do
    for x = -rad, rad do
        if math.abs(x) + math.abs(y) == rad then
            attention_text({
                text = " ",
                scale = 0.25,
                hold = 1,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.BBBLACK,
                colour = G.C.WHITE,
                align = "cm",
                offset = {
                    x = x,
                    y = y - 1
                }
            })
        end
    end
end

local rad2 = 10
for y = -rad2, rad2 do
    for x = -rad2, rad2 do
        if math.abs(x) + math.abs(y) == rad2 then
            attention_text({
                text = " ",
                scale = 0.25,
                hold = 1,
                major = G.ROOM_ATTACH,
                backdrop_colour = HEX("1ac282"),
                colour = G.C.WHITE,
                align = "cm",
                offset = {
                    x = x,
                    y = y - 1
                }
            })
        end
    end
end

local rad3 = 15
for y = -rad3, rad3 do
    for x = -rad3, rad3 do
        if math.abs(x) + math.abs(y) == rad3 then
            attention_text({
                text = " ",
                scale = 0.25,
                hold = 1,
                major = G.ROOM_ATTACH,
                backdrop_colour = HEX("97f1cf"),
                colour = G.C.WHITE,
                align = "cm",
                offset = {
                    x = x,
                    y = y - 1
                }
            })
        end
    end
end
for i = 1, 5 do
    for i = 1, 5 do
            attention_text({
            text = tostring(math.random(0,9)),
            scale = tostring(math.random(0.1,9.9)),
            hold = 0.5,
            backdrop_colour = G.C.CLEAR,
            colour = G.C.TECHNO,
            align = 'cm',
            major = G.ROOM_ATTACH,
            offset = {x = math.random(-19.999, 19.999), y = math.random(-19.999, 19.999)}
            })
    end
                    end

    G.E_MANAGER:add_event(Event({
        func = function()
            G.ROOM.jiggle = G.ROOM.jiggle + 100
            attention_text({
                text = tostring(localize("k_busterb_gaia2")),
                scale = 2.5, 
                hold = 4,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.CLEAR,
                colour = HEX('FF1818'),
                align = 'cm',
                offset = { x = 0, y = -2}
              })
            attention_text({
                text = localize("k_busterb_gaia1"),
                scale = 1, 
                hold = 4,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.CLEAR,
                colour = G.C.WHITE,
                align = 'cm',
                offset = { x = 0, y = 0.5}
              })
            attention_text({
                text = localize("k_busterb_gaia"),
--                text = "PLACEHOLDER",
                scale = 1.5, 
                hold = 4,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.BBBLACK,
                colour = G.C.TECHNO,
--                colour = G.C.WHITE,
                align = 'cm',
                offset = { x = 0, y = 2}
              })
            attention_text({
                text = localize("k_busterb_mythical_blind_defeat3"),
                scale = 1, 
                hold = 4,
                major = G.ROOM_ATTACH,
                backdrop_colour = G.C.CLEAR,
                colour = G.C.WHITE,
                align = 'cm',
                offset = { x = 0, y = 3.5}
              })
              return true
            end
        }))
              return true
            end
        }))
end

BustB.busterb_steve_chance = 0.25

local create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    if _type == 'Joker' and not forced_key and next(SMODS.find_card('j_busterb_steve')) then
        if pseudorandom('food_boost' .. G.GAME.round_resets.ante) < BustB.busterb_steve_chance then
            local food_keys = SMODS.get_attribute_pool('food')
            local valid_foods = {}

            for _, key in ipairs(food_keys) do
                local center = G.P_CENTERS[key]
                if center and center.unlocked and (not G.GAME.used_jokers[key] or next(SMODS.find_card('j_ring_master'))) then
                    if not center.in_pool or center:in_pool() then
                        table.insert(valid_foods, key)
                    end
                end
            end

            if #valid_foods > 0 then
                forced_key = pseudorandom_element(valid_foods, pseudoseed('food_pick' .. G.GAME.round_resets.ante))
            end
        end
    end
    return create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
end

SMODS.current_mod.ui_config = {
  colour = darken(G.C.BBBLACK, .2),
  author_colour = G.C.GRANDIOSE,
  bg_colour = adjust_alpha(G.C.BBBLACK, 0.90),
  back_colour = G.C.GRANDIOSE,
  tab_button_colour = G.C.GRANDIOSE,
  collection_option_cycle_colour = G.C.GRANDIOSE,
  outline_colour = G.C.GRANDIOSE,
}

-- EPILEPSY WARNING CODE

-- The UIBox

local page_map = { "options", "options2" }

local page_map = { "options", "options2" }

BustB.create_config_menu1 = function()
    local settings = { n = G.UIT.C, config = { align = "tl", padding = 0.05 }, nodes = {} }
    settings.nodes[#settings.nodes + 1] = { n = G.UIT.R, config = { align = "cm", padding = 0.1 }, nodes = { { n = G.UIT.T, config = { text = localize("b_busterb_music_intro"), colour = G.C.UI.TEXT_LIGHT, scale = 0.5 } } } }
    settings.nodes[#settings.nodes + 1] = create_toggle({
        active_colour = G.C.FANTASTIC,
        label = localize("k_busterb_calzone"),
        ref_table = BustB.current_mod.config.BustedBuffoons,
        ref_value = "fantastic_theme",
    })
    settings.nodes[#settings.nodes + 1] = create_toggle({
        active_colour = G.C.GRANDIOSE,
        label = localize("k_busterb_ni4ni"),
        ref_table = BustB.current_mod.config.BustedBuffoons,
        ref_value = "grandiose_theme",
    })
    settings.nodes[#settings.nodes + 1] = create_toggle({
        active_colour = G.C.BBSECRET,
        label = localize("k_busterb_event_horizon"),
        ref_table = BustB.current_mod.config.BustedBuffoons,
        ref_value = "eldritch_theme",
    })
    settings.nodes[#settings.nodes + 1] = create_toggle({
        active_colour = G.C.BALATRO,
        label = localize("k_busterb_impasta"),
        ref_table = BustB.current_mod.config.BustedBuffoons,
        ref_value = "mythical_theme",
    })
    settings.nodes[#settings.nodes + 1] = create_toggle({
        active_colour = G.C.GRAHKON,
        label = localize("k_busterb_march"),
        ref_table = BustB.current_mod.config.BustedBuffoons,
        ref_value = "techno_theme",
    })
    settings.nodes[#settings.nodes + 1] = { n = G.UIT.R, config = { align = "cm", padding = 0.1 }, nodes = { { n = G.UIT.T, config = { text = localize("k_busterb_music_desc"), colour = G.C.UI.TEXT_LIGHT, scale = 0.5 } } } }
    
    return { n = G.UIT.R, config = { align = "tm", padding = 0 }, nodes = { settings } }
end

BustB.create_config_menu2 = function()
    local settings = { n = G.UIT.C, config = { align = "tl", padding = 0.05 }, nodes = {} }
    settings.nodes[#settings.nodes + 1] = { n = G.UIT.R, config = { align = "cm", padding = 0.1 }, nodes = { { n = G.UIT.T, config = { text = localize("b_busterb_fx_intro"), colour = G.C.UI.TEXT_LIGHT, scale = 0.5 } } } }
    settings.nodes[#settings.nodes + 1] = create_toggle({
        active_colour = G.C.EPILEPSY,
        label = localize("k_busterb_jokerbg"),
        ref_table = BustB.current_mod.config.BustedBuffoons,
        ref_value = "jokerbg",
    })
    settings.nodes[#settings.nodes + 1] = create_toggle({
        active_colour = G.C.EPILEPSY,
        label = localize("b_busterb_aurafarm"),
        ref_table = BustB.current_mod.config.BustedBuffoons,
        ref_value = "aura",
    })
    settings.nodes[#settings.nodes + 1] = { n = G.UIT.R, config = { align = "cm", padding = 0.1 }, nodes = { { n = G.UIT.T, config = { text = localize("k_busterb_fx_desc"), colour = G.C.UI.TEXT_LIGHT, scale = 0.5 } } } }
    
    return { n = G.UIT.R, config = { align = "tm", padding = 0 }, nodes = { settings } }
end

function BustB.busterb_tutorial(n)
    G.busterb_current_tutorial_page = n
    local extra_nodes = {}

    if n == "options" then
        G.busterb_settings = CardArea(
            0, 0, 1.2 * G.CARD_W, 0.95 * G.CARD_H,
            { card_limit = 1, type = 'title', highlight_limit = 0, collection = true }
        )
        extra_nodes[#extra_nodes + 1] = {
            n = G.UIT.C,
            config = { align = 'cm' },
            nodes = { BustB.create_config_menu1() }
        }
    elseif n == "options2" then
        G.busterb_settings = CardArea(
            0, 0, 1.2 * G.CARD_W, 0.95 * G.CARD_H,
            { card_limit = 1, type = 'title', highlight_limit = 0, collection = true }
        )
        extra_nodes[#extra_nodes + 1] = {
            n = G.UIT.C,
            config = { align = 'cm' },
            nodes = { BustB.create_config_menu2() }
        }
    end

    return {
        n = G.UIT.ROOT,
        config = {
            emboss = 0.05,
            minh = 6,
            r = 0.1,
            minw = 10,
            align = "cm",
            padding = 0.2,
            colour = G.C.BBBLACK,
            outline = 2,
            outline_colour = G.C.GRANDIOSE,
        },
        nodes = {
            { n = G.UIT.R, config = { align = "cm" }, nodes = extra_nodes },
            BustB.busterb_tutorial_buttons()
        }
    }
end

BustB.startupUI = function()
    G.SETTINGS.paused = true
    G.FUNCS.overlay_menu({
        definition = BustB.busterb_tutorial(page_map[1]),
        config = {
            align = 'cm',
            offset = { x = 0, y = 10 },
            major = G.ROOM_ATTACH,
            bond = 'Weak',
            no_esc = true
        }
    })
end


G.FUNCS.busterb_tutorial_end = function()
    G:save_settings()
    G.SETTINGS.paused = false
    G.FUNCS.exit_overlay_menu()
end

BustB.busterb_tut_box = function(page)
    G.SETTINGS.paused = true
    G.FUNCS.overlay_menu({
        definition = BustB.busterb_tutorial(page),
        config = {
            align = 'cm',
            offset = { x = 0, y = 10 },
            major = G.ROOM_ATTACH,
            bond = 'Weak',
            no_esc = true
        }
    })
    return true
end

G.FUNCS.busterb_advance_tutorial = function()
    local n = 0
    for k, v in ipairs(page_map) do if v == G.busterb_current_tutorial_page then n = k end end
    BustB.busterb_tut_box(page_map[n + 1])
end

G.FUNCS.busterb_back_tutorial = function()
    local n = 0
    for k, v in ipairs(page_map) do if v == G.busterb_current_tutorial_page then n = k end end
    BustB.busterb_tut_box(page_map[n - 1])
end


G.FUNCS.busterb_back = function(e)
    if G.busterb_current_tutorial_page == page_map[1] then
        e.config.button = 'busterb_tutorial_end'
    else
        e.config.colour = G.C.RED
        e.config.button = 'busterb_back_tutorial'
    end
end

G.FUNCS.busterb_next = function(e)
    if G.busterb_current_tutorial_page == page_map[#page_map] then
        e.config.button = 'busterb_tutorial_end'
    else
        e.config.button = 'busterb_advance_tutorial'
    end
end


BustB.busterb_tutorial_buttons = function()
    local buttons = {}
        buttons[#buttons + 1] = {
        n = G.UIT.C,
        config = { id = 'busterb_tutorial_back', align = 'cm', minw = 2.5, padding = 0.1, r = 0.1, hover = true, colour = HEX("1ac282"), button = 'busterb_back_tutorial', func = 'busterb_back', shadow = true, focus_args = { nav = 'wide', button = 'b' } },
        nodes = { {
            n = G.UIT.R,
            config = { align = 'cm', padding = 0, no_fill = true },
            nodes = { {
                n = G.UIT.T, config = { text = G.busterb_current_tutorial_page == page_map[1] and localize('b_busterb_shut_up') or localize('b_busterb_back'), scale = 0.5, colour = G.C.UI.TEXT_LIGHT, shadow = true, func = 'set_button_pip' or nil, focus_args = { button = 'b' } or nil }
            } }
        } }
    }
    buttons[#buttons + 1] = { n = G.UIT.C, config = { minw = 0.05 } }
    buttons[#buttons + 1] = {
        n = G.UIT.C,
        config = { id = 'busterb_tutorial_continue', align = 'cm', minw = 2.5, padding = 0.1, r = 0.1, hover = true, colour = HEX("1ac282"), button = 'busterb_advance_tutorial', func = 'busterb_next', shadow = true, focus_args = { nav = 'wide', button = 'b' } },
        nodes = { {
            n = G.UIT.R,
            config = { align = 'cm', padding = 0, no_fill = true },
            nodes = { {
                n = G.UIT.T, config = { text = (G.busterb_current_tutorial_page == page_map[#page_map] and localize('b_busterb_continue') or localize('b_busterb_next')), scale = 0.5, colour = G.C.UI.TEXT_LIGHT, shadow = true, func = 'set_button_pip' or nil, focus_args = { button = 'b' } or nil }
            } }
        } }
    }
    return { n = G.UIT.R, config = { align = 'cm' }, nodes = buttons }
end


-- Thx Squeax for the base.
--[[]]
local mmhook = Game.main_menu
function Game:main_menu(ctx)
    local ret = mmhook(self,ctx)
    if not G.PROFILES[G.SETTINGS.profile].busterb_setup and not G.OVERLAY_MENU then
        G.E_MANAGER:add_event(Event({
            func = function()
                G.PROFILES[G.SETTINGS.profile].busterb_setup = true
                G:save_settings()
                BustB.startupUI()
                return true
            end
        }))
    end
    return ret
end
--]]

-- thanks aij

function BustB.owned_vouchers()
	if G.GAME and G.GAME.used_vouchers then
		local used = 0
		for k, _ in pairs(G.GAME.used_vouchers) do
			used = used + 1
		end
		if used > 0 then
			return used
		end
    end
end
function BustB.forcecon(val, type, leg, rar, skip, soul, key, seed, bool)
        BustB.rpool = {}
    for _, v in ipairs(G.P_CENTER_POOLS.Consumeables) do
        if v.hidden and not (v.set == "jen_omegaconsumable" or v.set == "jen_ability") then
            if not (bool == true and v.key == "c_busterb_admin") then
                BustB.rpool[#BustB.rpool + 1] = v.key
            end
        end
    end
            G.E_MANAGER:add_event(Event{
                trigger = "after",
                func = function()
                    local area
                    if G.STATE == G.STATES.HAND_PLAYED then
                        if not G.redeemed_vouchers_during_hand then
                            G.redeemed_vouchers_during_hand =
                                CardArea(G.play.T.x, G.play.T.y, G.play.T.w, G.play.T.h, { type = "play", card_limit = 5 })
                        end
                        area = G.redeemed_vouchers_during_hand
                    else
                        area = G.play
                    end
                    for i = 1, (math.max(1,val)) do
                        local reseed = type(seed) == "string" and pseudoseed(seed) or seed
                        local r = pseudorandom_element(BustB.rpool, reseed)
                        local card = create_card(type, G.play, leg, rar, skip, soul, "hidden" and r or key, seed or "busterb_forcecon")
                        if card.config.center.key == "j_joker" then
                            card:set_ability(G.P_CENTERS.c_aura)
                        end
                        card:add_to_deck()
                        area:emplace(card)

                        local top_dynatext = nil
                        
                        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
                                top_dynatext = DynaText({string = localize{type = 'name_text', set = card.config.center.set, key = card.config.center.key}, colours = {G.C.WHITE}, rotate = 1,shadow = true, bump = true,float=true, scale = 0.9, pop_in = 0.6/G.SPEEDFACTOR, pop_in_rate = 1.5*G.SPEEDFACTOR})
                                card:juice_up(0.3, 0.5)
                                play_sound('card1')
                                play_sound('coin1')
                                card.children.top_disp = UIBox{
                                    definition =    {n=G.UIT.ROOT, config = {align = 'tm', r = 0.15, colour = G.C.CLEAR, padding = 0.15}, nodes={
                                                        {n=G.UIT.O, config={object = top_dynatext}}
                                                    }},
                                    config = {align="tm", offset = {x=0,y=0},parent = card}
                                }
        
                            return true end }))
                        --G.GAME.current_round.voucher = nil


                        delay(0.6)
                        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 2.6, func = function()
                            top_dynatext:pop_out(4)
                            return true end }))
                        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.5, func = function()
                            card.children.top_disp:remove()
                            card.children.top_disp = nil
                        return true end }))

                        Spectrallib.forcetrigger({
                            card = card, 
                            silent = true
                        })
                        G.E_MANAGER:add_event(Event{
                            trigger = "after",
                            func = function()
                                card:start_dissolve()
                                return true
                            end
                        })
                    end
                    return true
                end
            })
            return nil, true
        end