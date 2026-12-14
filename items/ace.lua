-- THANK YOU ASTRO
BustB.has_ace = true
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
    } --[[1]]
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
--]]

G.FUNCS.busterb_web = function()
        love.system.openURL("https://docs.smods.dev/")
end

if next(SMODS.find_mod("Cryptid")) then return nil else
local ace = { 
	admin,
}
		G.FUNCS.text_input_key = function(args)
			local pasting_clipboard = G.CONTROLLER.pasting_clipboard or false
			args = args or {}
			if pasting_clipboard == false then
				-- Ctrl+V clipboard paste support
				local is_ctrl = false
				if G.CONTROLLER and G.CONTROLLER.held_keys then
					is_ctrl = G.CONTROLLER.held_keys["lctrl"]
						or G.CONTROLLER.held_keys["rctrl"]
						or G.CONTROLLER.held_keys["lgui"]
						or G.CONTROLLER.held_keys["rgui"]
				end
				if not is_ctrl and love.keyboard then
					is_ctrl = love.keyboard.isDown("lctrl", "rctrl", "lgui", "rgui")
				end
				if args and (args.key == "v" or args.key == "V") and is_ctrl then
					local clipboard = (
						G.F_LOCAL_CLIPBOARD and G.CLIPBOARD or (love.system and love.system.getClipboardText())
					) or ""
					if type(clipboard) == "string" and clipboard ~= "" and G.CONTROLLER.text_input_hook then
						G.CONTROLLER.pasting_clipboard = true
						for i = 1, #clipboard do
							local c = clipboard:sub(i, i)
							G.FUNCS.text_input_key({ key = c })
						end
						G.CONTROLLER.pasting_clipboard = false
						return
					end
				end
				-- Ctrl+V supported
			end
			local hook = G.CONTROLLER.text_input_hook
			if not hook.config.ref_table.extended_corpus then
				if args.key == "[" or args.key == "]" then
					return
				end
				if args.key == "0" then
					args.key = "o"
				end
			else
				if string.byte(args.key, 1) >= 128 then
					print(string.byte(args.key, 1))
					args.key = "?" --fix for lovely bugging out
				end
			end

			--shortcut to hook config
			local hook_config = G.CONTROLLER.text_input_hook.config.ref_table
			hook_config.orig_colour = hook_config.orig_colour or copy_table(hook_config.colour)

			args.key = args.key or "%"
			--capitalize if caps lock or hook requires
			args.caps = args.caps or G.CONTROLLER.capslock or hook_config.all_caps

			--Some special keys need to be mapped accordingly before passing through the corpus
			local keymap = {
				space = " ",
				backspace = "BACKSPACE",
				delete = "DELETE",
				["return"] = "RETURN",
				right = "RIGHT",
				left = "LEFT",
			}
			local corpus = "123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
				.. (hook.config.ref_table.extended_corpus and " 0!$&()<>?:{}+-=,.[]_" or "")

			if hook.config.ref_table.extended_corpus then
				local lower_ext = [[1234567890-=;',./]]
				local upper_ext = [[!@#$%^&*()_+:"<>?]]
				if args.caps then
					if args.key == "." then
						args.key = ">"
					end
					if args.key == "[" then
						args.key = "{"
					end
					if args.key == "]" then
						args.key = "}"
					end
					if args.key == "\\" then
						args.key = "|"
					end
				end

				pcall(function()
					if string.find(lower_ext, args.key) and args.caps then
						args.key = string.sub(string.sub(upper_ext, string.find(lower_ext, args.key)), 0, 1)
					end
				end)
			end
			local text = hook_config.text

			--set key to mapped key or upper if caps is true
			args.key = keymap[args.key] or (args.caps and string.upper(args.key) or args.key)

			--Start by setting the cursor position to the correct location
			TRANSPOSE_TEXT_INPUT(0)

			if string.len(text.ref_table[text.ref_value]) > 0 and args.key == "BACKSPACE" then --If not at start, remove preceding letter
				MODIFY_TEXT_INPUT({
					letter = "",
					text_table = text,
					pos = text.current_position,
					delete = true,
				})
				TRANSPOSE_TEXT_INPUT(-1)
			elseif string.len(text.ref_table[text.ref_value]) > 0 and args.key == "DELETE" then --if not at end, remove following letter
				MODIFY_TEXT_INPUT({
					letter = "",
					text_table = text,
					pos = text.current_position + 1,
					delete = true,
				})
				TRANSPOSE_TEXT_INPUT(0)
			elseif args.key == "RETURN" then --Release the hook
				if hook.config.ref_table.callback then
					hook.config.ref_table.callback()
				end
				hook.parent.parent.config.colour = hook_config.colour
				local temp_colour = copy_table(hook_config.orig_colour)
				hook_config.colour[1] = G.C.WHITE[1]
				hook_config.colour[2] = G.C.WHITE[2]
				hook_config.colour[3] = G.C.WHITE[3]
				ease_colour(hook_config.colour, temp_colour)
				G.CONTROLLER.text_input_hook = nil
			elseif args.key == "LEFT" then --Move cursor position to the left
				TRANSPOSE_TEXT_INPUT(-1)
			elseif args.key == "RIGHT" then --Move cursor position to the right
				TRANSPOSE_TEXT_INPUT(1)
			elseif
				hook_config.max_length > string.len(text.ref_table[text.ref_value])
				and (string.len(args.key) == 1)
				and (string.find(corpus, args.key, 1, true) or hook.config.ref_table.extended_corpus)
			then --check to make sure the key is in the valid corpus, add it to the string
				MODIFY_TEXT_INPUT({
					letter = args.key,
					text_table = text,
					pos = text.current_position + 1,
				})
				TRANSPOSE_TEXT_INPUT(1)
			end
		end
		local yc = G.FUNCS.your_collection
		G.FUNCS.your_collection = function(e)
			if G.CHOOSE_CARD then
				G.CHOOSE_CARD:remove()
				G.CHOOSE_CARD = nil
			end
			yc(e)
		end
		items = ace
	end

	
function gconsole()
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
end