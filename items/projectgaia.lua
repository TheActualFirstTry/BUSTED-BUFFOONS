local admin = {
SMODS.Consumable{
    set = "Machina",
	name = "admin",
	key = "admin",
	pos = { x = 0, y = 0 },
	cost = 4,
	atlas = "atlas_Admin",
    soul_rate = 1.7e-308,
    hidden = true,
	no_collection = true,
	can_repeat_soul = false,
    soul_set = 'Bootleg',
	config = { immutable = { state = 1, ctr = 0, ante = 1} },
	use = function(self, card, area, copier)
		if BustB.current_mod.config.BustedBuffoons.aura == true then
        BustB.gaia_spawningtest()
	else
		G.E_MANAGER:add_event(Event({
		func = function()
		SMODS.add_card{key="j_busterb_codegaia"}
		play_sound("timpani")
		return true
		end,
		}))
    end
end
,
	demicolon_compat = true,
	force_use = function(self, card, area)
		self:use(card, area)
	end,
	can_use = function(self, card)
		return not next(SMODS.find_card("j_busterb_codegaia"))
    end,
}}
--[[
		function create_UIBox_admin(card)
			G.E_MANAGER:add_event(Event({
				blockable = false,
				func = function()
					G.REFRESH_ALERTS = true
					return true
				end,
			}))
			local t = create_UIBox_generic_options({
				no_back = true,
				colour = HEX('0b0d11'),
				outline_colour = HEX("1ac282"),
				contents = {
					{
						n = G.UIT.R,
						nodes = {
							create_text_input({
								colour = HEX("1ac282"),
								hooked_colour = darken(copy_table(HEX("1ac282")), 0.3),
								w = 4.5,
								h = 1,
								max_length = 2500,
								extended_corpus = true,
								prompt_text = "???",
								ref_table = G,
								ref_value = "ACECHECK",
								keyboard_offset = 1,
							}),
						},
					},
					{
						n = G.UIT.R,
						config = { align = "cm" },
						nodes = {
							UIBox_button({
								colour = HEX("1ac282"),
								button = "ca",
								label = { "EXECUTE" },
								minw = 4.5,
								focus_args = { snap_to = true },
							}),
						},
					},
				},
			})
			return t
		end
		G.FUNCS.ca = function()
			loadstring(G.ACECHECK)()
			G.CHOOSE_ACE:remove()
			G.ACECHECK = nil
		end
--        G.GAME.USING_CODE = true
		G.ACECHECK = ""
		G.CHOOSE_ACE = UIBox({
			definition = create_UIBox_admin(card),
			config = {
				align = "bmi",
				offset = { x = 0, y = G.ROOM.T.y + 29 },
				major = G.jokers,
				bond = "Weak",
				instance_type = "POPUP",
			},
		})
]]

SMODS.Atlas{
	key = "gaia",
	path = "gaia.png",
	px = 71,
	py = 95
}

local gaiatable1 = {
  "Man",
  "Shut the fuck up"
}
local GaiaYap = {
  "I think Chance The Rapper is corny",
  "Let me kiss you on the big fat lips",
  "My name is Gaia and i am green",
  "",
  ":v",
  "Astro thinks he's sillier than me",
  "inside jokes suck balls",
  "Red Dog",
  ">.>",
  "",
  "key = 'gaia_badge'",
  "path = 'gaia.fs'",
  "SMODS.add_card{key='j_busterb_thomas'}",
  "The table error was intentional",
  "tick tock mothaf-",
  "tick tock heavy like a brink's truck",
  "hickory dickory dock",
  "PLEASE PLEASE PLEASE PLAY MEGABONK",
  "My favorite character isn't Sonic or Tails, it's Silver",
  "Jimbo can suck it!!!",
  "M",
  "!! SMODS.add_card{'j_busterb_codegaia'};",
  "!! G.GAME.busterb_gaia = true",
  "Thomas and Theia are really good friends of mine!",
  "That's right i heard the story over and over again",
  "Thomas a loser for liking Spinel XDDDDDDDD",
  "Yea Theia can actually cook bro, she done own a fastfood business and everything",
  "Ok i guess i'm also a loser for liking Spinel",
  "We both love Spinel... :/",
  "I'm sorry for dissing you Thomas",
  "Hey, got any grapes?",
  "King Bach pulls out comically large spoon",
  "Gee it's swell to finally meet her other friends",
  "Hi Murphy",
  "Hi Unseen",
  "Hi Roffle",
  "Hi Dr.",
  "Hi Exattox",
  "Hi Nightmare",
  "Hi Bean",
  "Hi Yahiamice",
  "Hi Watto",
  "Hi Marq",
  "Hi Robbi",
  "Yo Astro",
  "Yo Ruby",
  "Yo Aiko",
  "Yo Revo",
  "Yo Crystal",
  "Yo Grahkon",
  "Yo Sappy",
  "Yo Hawaii",
  "Yo Thomas",
  "Yo Theia",
  "Yo Kori",
  "Yo Vessel",
  "Yo Hedera",
  "Yo SMG",
  "Yo Crimbo",
  gaiatable1
}

SMODS.Joker{
    key = "codegaia",
    atlas = "gaia",
    pos = { x = 0, y = 0 },
    soul_pos = { x = 2, y = 0, new = { x = 1, y = 0 } },
    pools = {["Bootleg"] = true },
    attributes = {"all_bb"},
    rarity = "busterb_technopotent",
    can_sell = function(self, card, context)
      return false
    end,
    cost = math.huge,
    no_collection = true,
    blueprint_compat = false,
    eternal_compat = true,
    unlocked = true,
    discovered = true,
    config = {
        extra = { vm = 2
        },
        immutable = { odds = 25, timer = 0, interval = .1, superodds = 5 }, extra_slots_used = -1e100
    },
    loc_vars = function(self, info_queue, card)
      local gaiarare, gaiaodds = SMODS.get_probability_vars(card, 1, card.ability.immutable.odds, 'busterb_gaiarare')
        return { key = G.GAME.busterb_gaia == true and "j_busterb_gaia_true" or "j_busterb_codegaia" ,vars = { 
          " ",
          GaiaYap[math.random(#GaiaYap)], gaiarare, gaiaodds,
          colours = {SMODS.Gradients["busterb_technopotentgradient"], SMODS.Gradients["busterb_epileptic"]}} }
    end,
    add_to_deck = function(self, card, from_debuff)
      card:add_sticker("busterb_omega",true)
      if not card.ability.busterb_omega then
        card.ability.busterb_omega = true
        card:set_omega(true)
      end
    end,
    remove_from_deck = function(self, card, from_debuff)
		G.E_MANAGER:add_event(Event({
		func = function()
		SMODS.add_card{key="j_busterb_codegaia"}
		play_sound("timpani")
		return true
		end,
		}))
    end,
  update = function(self, card, dt)
	if BustB.current_mod.config.BustedBuffoons.aura == true then
    if G.GAME.busterb_gaia == true then
    if G.SETTINGS.paused == false and G.STATE ~= G.STATES.HAND_PLAYED and G.STATE ~= G.STATES.GAME_OVER then
    card.ability.immutable.timer = card.ability.immutable.timer + G.real_dt
    if card.ability.immutable.timer >= card.ability.immutable.interval then
    card.ability.immutable.timer = card.ability.immutable.timer - card.ability.immutable.interval
              attention_text({
                text = tostring(math.random(0,9)),
								scale = math.random(0.5,1),
                hold = math.random(0.1,1),
                backdrop_colour = G.C.CLEAR,
                colour = G.C.BBBLACK,
								align = 'cm',
        				major = card,
								offset = {x = math.random(-G.CARD_W*.5,G.CARD_W*.5), y = math.random(-G.CARD_H*.5,G.CARD_H*.5)}
							})
              attention_text({
                text = tostring(math.random(0,9)),
								scale = math.random(0.5,1),
                hold = math.random(0.5,1),
                backdrop_colour = G.C.CLEAR,
                colour = G.C.GREEN,
								align = 'cm',
        				major = card,
								offset = {x = math.random(-G.CARD_W*.5,G.CARD_W*.5), y = math.random(-G.CARD_H*.5,G.CARD_H*.5)}
							})
              attention_text({
                text = '',
								scale = math.random(0.01,10),
                hold = math.random(0.5,1),
                backdrop_colour = G.C.GREEN,
								align = 'cm',
        				major = card,
								offset = {x = math.random(-G.CARD_W,G.CARD_W), y = math.random(-G.CARD_H,G.CARD_H)}
							})
              attention_text({
                text = '',
								scale = math.random(0.01,10),
                hold = math.random(0.5,1),
                backdrop_colour = G.C.BBBLACK,
								align = 'cm',
        				major = card,
								offset = {x = math.random(-G.CARD_W,G.CARD_W), y = math.random(-G.CARD_H,G.CARD_H)}
							})
            end
        end
    end
end
end,
--[[
use = function(self, card, area, copier)
    function create_UIBox_admin(card)
			G.E_MANAGER:add_event(Event({
				blockable = false,
				func = function()
					G.REFRESH_ALERTS = true
					return true
				end,
			}))
			local t = create_UIBox_generic_options({
				no_back = true,
				colour = HEX('3f3f3f'),
				outline_colour = HEX("1ac282"),
				contents = {
					{
						n = G.UIT.R,
						nodes = {
							create_text_input({
								colour = HEX("1ac282"),
								hooked_colour = darken(copy_table(HEX("1ac282")), 0.3),
								w = 4.5,
								h = 1,
								max_length = 2500,
								extended_corpus = true,
								prompt_text = "???",
								ref_table = G,
								ref_value = "ENTERED_ACE",
								keyboard_offset = 1,
							}),
						},
					},
					{
						n = G.UIT.R,
						config = { align = "cm" },
						nodes = {
							UIBox_button({
								colour = HEX("1ac282"),
								button = "ca",
								label = { "EXECUTE" },
								minw = 4.5,
								focus_args = { snap_to = true },
							}),
						},
					},
				},
			})
			return t
		end
		G.FUNCS.ca = function()
			loadstring(G.ENTERED_ACE)()
			G.CHOOSE_ACE:remove()
			G.ENTERED_ACE = nil
		end
--        G.GAME.USING_CODE = true
		G.ENTERED_ACE = ""
		G.CHOOSE_ACE = UIBox({
			definition = create_UIBox_admin(card),
			config = {
				align = "bmi",
				offset = { x = 0, y = G.ROOM.T.y + 29 },
				major = G.jokers,
				bond = "Weak",
				instance_type = "POPUP",
			},
		})
end,
can_use = function(self,card)
 return true  
end,
--]]
--[[
use = function(self, card, area, copier)
      if G.GAME.busterb_gaia == true then
                local c = SMODS.add_card({ key = "c_busterb_admin" })
                play_sound('busterb_vineboom',1,1.2)
                play_sound('busterb_fahhh1',1,1.2)
                attention_text({
								text = "> <",
								scale = 5,
                hold = 1.5,
                backdrop_colour = G.C.BLACK,
								colour = G.C.SECONDARY_SET.Spectral,
								align = 'cm',
								major = c,
								offset = {x = 0, y = 0}
							})

      else
                    if SMODS.pseudorandom_probability(card, 'busterb_gaiarare', 1, card.ability.immutable.odds, 'busterb_gaiarare', true) then
                local c = SMODS.add_card({ key = "c_busterb_admin" })
                play_sound('busterb_vineboom',1,1.2)
                play_sound('busterb_fahhh1',1,1.2)
                attention_text({
								text = "> <",
								scale = 5,
                hold = 1.5,
                backdrop_colour = G.C.BLACK,
								colour = G.C.SECONDARY_SET.Spectral,
								align = 'cm',
								major = c,
								offset = {x = 0, y = 0}
							})
            else
            local c = SMODS.add_card({ set = "Bootleg", area = G.consumeables})
            play_sound('holo1', 1, 0.5)
            SMODS.calculate_effect{
                    message = "Added!",
                    colour = G.C.GREEN,
                    card = c
                }
            end
          end
    end,
        can_use = function(self, card)
        return true
        end,
--]]
calculate = function(self, card, context)
	if G.GAME.busterb_gaia ~= true then
		if context.end_of_round then
			G.GAME.busterb_gaia = true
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
								text = localize("k_busterb_gaia_fix"),
								scale = 2,
                                hold = 4,
                                backdrop_colour = HEX("3f3f3f"),
								colour = G.C.TECHNO,
								align = 'cm',
								major = G.ROOM_ATTACH,
								offset = {x = 0, y = -2}
							})
							attention_text({
								text = localize("k_busterb_gaia_fix2"),
								scale = 1,
                                hold = 4,
                                backdrop_colour = HEX("3f3f3f"),
								colour = G.C.TECHNO,
								align = 'cm',
								major = G.ROOM_ATTACH,
								offset = {x = 0, y = 0.5}
							})							play_sound('busterb_mus',1, 0.5)
							card:juice_up(10,10)
							SMODS.calculate_effect({message = localize("k_busterb_gaia_fix1"), colour = G.C.BBBLACK, text_colour = SMODS.Gradients["busterb_technopotentgradient"]},card)
							G.ROOM.jiggle = G.ROOM.jiggle + 35
							return true
                        end
						}))
					else
						SMODS.calculate_effect({message = localize("k_busterb_gaia_fix1"), colour = G.C.BBBLACK, text_colour = SMODS.Gradients["busterb_technopotentgradient"]},card)
					end
		end
	end
  if context.gaiaconsole then
        BustB.busterb_begin_test()
  end
-- Joker
    if context.gaiajoker then
      gjoker()
  end
--
-- Consumable
    if context.gaiaconsumable then
      gconsumable()
  end
--
    if context.gaiabooster then
      gbooster()
	end

    if context.gaiavoucher then
      gvoucher()
	end
  if context.gaiaability then
    if SMODS.pseudorandom_probability(card, 'busterb_gaiarare', 1, card.ability.immutable.superodds, 'busterb_gaiarare', true) then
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
						SMODS.calculate_effect({message = localize("k_busterb_upgrade"), colour = G.C.BBBLACK, text_colour = G.C.GRANDIOSE} ,card)
					end
    else
            Spectrallib.add_bonus_effect(card, BustB.poll_BB_effect_jade("busterb_jade") )
		if BustB.current_mod.config.BustedBuffoons.aura == true then
                        G.E_MANAGER:add_event(Event({
						trigger = 'before',
						delay = 0.5 + math.random() * 0.4,
						func = function()
							attention_text({
								text = localize("k_upgrade_ex"),
								scale = 5,
                                hold = 1.5,
                                backdrop_colour = HEX("3f3f3f"),
								colour = SMODS.Gradients["busterb_technopotentgradient"],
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
						SMODS.calculate_effect({message = localize("k_busterb_upgrade"), colour = G.C.BBBLACK, text_colour = G.C.TECHNO} ,card)
					end
          end
  end
end,
  in_pool = function()
    return false
  end
}
-- SMODS.add_card{key="j_busterb_spinel"}

--funny snippets

function joker10()
    for k,v in ipairs(G.jokers.cards) do
			        Spectrallib.manipulate(v, { value = 2 })
		        end
end

function items10()
    for k,v in ipairs(G.consumeables.cards) do
			        Spectrallib.manipulate(v, { value = 2 })
		        end
end
function hands10()
for k,v in ipairs(G.hand.cards) do
			        Spectrallib.manipulate(v, { value = 2 })
		        end
end

function krillin()
  joker10()
  items10()
  hands10()
end