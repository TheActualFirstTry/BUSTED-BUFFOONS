-- THANK YOU ASTRO

function BustB.busterb_test()
    			G.E_MANAGER:add_event(Event({
				blockable = false,
				func = function()
					G.REFRESH_ALERTS = true
					return true
				end,
			}))
    return { -- [[1]]
        n = G.UIT.ROOT,
        config = { align = 'cm', padding = 0.2, colour = HEX('3F3F3F'), outline = 1, outline_colour = HEX("1ac282"), r = 0.1 },
        nodes = { --[[2]] { --[[3]]
            
            n = G.UIT.C,
            config = { align = 'cm' },
            nodes = { --[[4]] {
                n = G.UIT.R,
                config = { align = 'cl', minw = 1, minh = 1, padding = 0.15, colour = HEX('3F3F3F')},
                nodes = { {
                n = G.UIT.R,
                config = { align = 'cl' },
                nodes = { { n = G.UIT.T, config = { text = localize('k_busterb_cmd'), colour = G.C.WHILE, scale = 2 * 0.35 } } }
            },
            {
                n = G.UIT.R,
                config = { align = 'cl' },
                nodes = { { n = G.UIT.T, config = { text = localize('k_busterb_cmd_desc'), colour = G.C.WHILE, scale = 1 * 0.35 } } }
            }, },
            }, {
                n = G.UIT.R,
                config = {align = 'cm', minw = 1, minh = 1, padding = 0.15, colour = HEX('3F3F3F')},
                nodes = {{
						n = G.UIT.R,
						nodes = {
							create_text_input({
								colour = HEX("1ac282"),
								hooked_colour = darken(copy_table(HEX("1ac282")), 0.3),
								w = 8,
								h = 1,
								max_length = 2500,
								extended_corpus = true,
								prompt_text = localize("k_busterb_cmd_empty"),
								ref_table = G,
								ref_value = "ACECHECK",
								keyboard_offset = 1,
							}),
						},
					},},
            }, { -- [[5]]
                n = G.UIT.R,
                config = { align = 'cl' },
                nodes = { --[[6]] { --[[7]]
                n = G.UIT.R,
                config = { align = 'cl' },
                nodes = { --[[8]] {
                    n = G.UIT.C,
                    config = {minw = 1, minh = 1, padding = 0.15, colour = HEX('3F3F3F')},
                    nodes = { {
                        n = G.UIT.R,
                        config = { id = 'BBB', align = 'cm', minw = 2.5, padding = 0.1, r = 0.1, hover = true, colour = G.C.UI.BACKGROUND_INACTIVE, button = nil, func = 'busterb_can_go_back', shadow = true, focus_args = { nav = 'wide', button = 'b' } },
                        nodes = { {
                            n = G.UIT.C,
                            config = { align = 'cm', padding = 0, no_fill = true },
                            nodes = { {
                                n = G.UIT.T, config = { bond = "Strong", text = localize("k_busterb_back"), scale = 0.5, colour = G.C.UI.TEXT_LIGHT, shadow = true, func = 'set_button_pip' or nil, focus_args = { button = 'b' } or nil }
                            } }
                        } }
                    } }
                }, {
                    n = G.UIT.C,
                    config = {minw = 1, minh = 1, padding = 0.15, colour = HEX('3F3F3F')},
                    nodes = {
                        {
                        n = G.UIT.R,
                        config = { id = 'BBE', align = 'cm', minw = 2.5, padding = 0.1, r = 0.1, hover = true, colour = G.C.UI.BACKGROUND_INACTIVE, button = nil, func = 'busterb_can_enter', shadow = true, focus_args = { nav = 'wide', button = 'b' } },
                        nodes = { {
                            n = G.UIT.C,
                            config = { align = 'cm', padding = 0, no_fill = true },
                            nodes = { {
                                n = G.UIT.T, config = { Bond = "Strong", text = localize("k_busterb_enter"), scale = 0.5, colour = G.C.UI.TEXT_LIGHT, shadow = true, func = 'set_button_pip' or nil, focus_args = { button = 'b' } or nil }
                            } }
                        } } 
                    },
                }
                },--[[{ -- Doesn't fucking work for some reason
                    n = G.UIT.C,
                    config = {minw = 1, minh = 1, padding = 0.15, colour = HEX('3F3F3F')},
                    nodes = {
                        {
                        n = G.UIT.R,
                        config = { id = 'BBE', align = 'cm', minw = 2.5, padding = 0.1, r = 0.1, hover = true, colour = G.C.UI.BACKGROUND_INACTIVE, button = nil, func = 'busterb_can_clear', shadow = true, focus_args = { nav = 'wide', button = 'b' } },
                        nodes = { {
                            n = G.UIT.C,
                            config = { align = 'cm', padding = 0, no_fill = true },
                            nodes = { {
                                n = G.UIT.T, config = { Bond = "Strong", text = localize("k_busterb_clear"), scale = 0.5, colour = G.C.UI.TEXT_LIGHT, shadow = true, func = 'set_button_pip' or nil, focus_args = { button = 'b' } or nil }
                            } }
                        } } 
                    },
                }
                },]] { --[[9]]
                    n = G.UIT.C,
                    config = {minw = 1, minh = 1, padding = 0.15, colour = HEX('3F3F3F')},
                    nodes = { --[[10]]
                        { --[[11]]
                        n = G.UIT.R,
                        config = { id = 'BBH', align = 'cm', minw = 2.5, padding = 0.1, r = 0.1, hover = true, colour = G.C.UI.BACKGROUND_INACTIVE, button = nil, func = 'busterb_help', shadow = true, focus_args = { nav = 'wide', button = 'b' } },
                        nodes = { --[[12]] { --[[13]]
                            n = G.UIT.C,
                            config = { align = 'cm', padding = 0, no_fill = true },
                            nodes = { --[[14]] { --[[15]]
                                n = G.UIT.T, config = { bond = "Strong", text = localize("k_busterb_help"), scale = 0.5, colour = G.C.UI.TEXT_LIGHT, shadow = true, func = 'set_button_pip' or nil, focus_args = { button = 'b' } or nil }
                            } --[[15]] } -- [[14]]
                        } --[[13]] }  --[[12]]
                    }, -- [[11]]
                } --[[10]]
                } --[[9]] } --[[8]]
                } --[[7]] } --[[6]]
            } --[[5]] } --[[4]]
        } --[[3]] } -- [[2]]
    } -- [[1]]
end
BustB.busterb_begin_test = function()
        G.SETTINGS.paused = true
        G.ACECHECK = ""
		G.FUNCS.overlay_menu({
        definition = BustB.busterb_test(),
        config = {
            align = 'cm',
            offset = { x = 0, y = 10 },
            major = G.ROOM_ATTACH,
			bond = "Weak",
			instance_type = "POPUP",
        }
    })
    return true
end

G.FUNCS.execute_string = function()
            G.SETTINGS.paused = false
            loadstring(G.ACECHECK)()
            G.SETTINGS.paused = false
            G.FUNCS.exit_overlay_menu()
            G.SETTINGS.paused = false
			G.ACECHECK = nil
            G.SETTINGS.paused = false
        end

G.FUNCS.back_button = function()
            G.SETTINGS.paused = false
            G.FUNCS.exit_overlay_menu()
            G.SETTINGS.paused = false
			G.ACECHECK = nil
            G.SETTINGS.paused = false
        end
G.FUNCS.clear_string = function()
            G.ACECHECK = nil
            G.ACECHECK = ""
        end



G.FUNCS.busterb_help = function(e)
--    local func = true
--    if func then
        e.config.button = 'busterb_web'
        e.config.colour = HEX("1ac282")
--    else
--        e.config.button = nil
--    end
end

G.FUNCS.busterb_can_go_back = function(e)
    local func = true
    if func then
        e.config.button = 'back_button'
        e.config.colour = HEX("1ac282")
    else
        e.config.button = nil
    end
end

G.FUNCS.busterb_can_enter = function(e)
    local func = true
    if func then
        e.config.button = 'execute_string'
        e.config.colour = HEX("1ac282")
    else
        e.config.button = nil
    end
end
G.FUNCS.busterb_can_clear = function(e)
    local func = true
    if func then
        e.config.button = 'clear_string'
        e.config.colour = HEX("1ac282")
    else
        e.config.button = nil
    end
end


G.FUNCS.busterb_web = function()
        love.system.openURL("https://docs.smods.dev/")
end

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
        BustB.gaia_spawningtest()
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
