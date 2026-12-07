SMODS.Atlas{
    key = "sleeve_atlas",
    path = "sleeves.png",
    px = 73,
    py = 95
}

CardSleeves.Sleeve {
    key = "truekinda",
    name = "True Kinda Love Sleeve",
    atlas = "sleeve_atlas",
    pos = { x = 0, y = 0 },
    unlocked = true,
    loc_vars = function(self)
        local key
        local vars = {}
        if self.get_current_deck_key() == "b_busterb_truekinda" then
            key = self.key .. "_alt"
--            self.config =  { lv = 2, c = 20, m = 4 }
        else
            key = self.key
            self.config =  { lv = 1, c = 10, m = 2 }
        end
        return { key = key, vars = vars }
    end,
        calculate = function(self, sleeve, context)
    if self.get_current_deck_key() == "b_busterb_truekinda" then
        if context.pre_discard then
        local unique = {}
        local check = {}

        for _, c in ipairs(G.hand.highlighted) do
        for suit, _ in pairs(SMODS.Suits) do
            if c:is_suit(suit) and not unique[suit] then
                unique[suit] = true
                table.insert(check, suit)
            end
        end
    end

    if #check == 2 then
        local suit1 = check[1]
        local suit2 = check[2]
        local lv, c, m = self.config.lv, self.config.c, self.config.m
        Spectrallib.level_suit(suit1, sleeve, lv, c, m)
        Spectrallib.level_suit(suit2, sleeve, lv, c, m)
        end
    end
            else
        if context.discard and context.other_card then
            local card = context.other_card
            if card:is_suit('Clubs') then
                card:change_suit('Spades')
                card:juice_up(0.3, 0.5)
                card_eval_status_text(card, 'extra', nil, nil, nil, {
                    message = "Change!",
                    colour = G.C.SUITS.Spades
                })
            elseif card:is_suit('Hearts') then
                card:change_suit('Diamonds')
                card:juice_up(0.3, 0.5)
                card_eval_status_text(card, 'extra', nil, nil, nil, {
                    message = "Change!",
                    colour = G.C.SUITS.Diamonds
                })
            elseif card:is_suit('Spades') then
                card:change_suit('Clubs')
                card:juice_up(0.3, 0.5)
                card_eval_status_text(card, 'extra', nil, nil, nil, {
                    message = "Change!",
                    colour = G.C.SUITS.Clubs
                })
            elseif card:is_suit('Diamonds') then
                card:change_suit('Hearts')
                card:juice_up(0.3, 0.5)
                card_eval_status_text(card, 'extra', nil, nil, nil, {
                    message = "Change!",
                    colour = G.C.SUITS.Hearts
                })
            end
        end
        if context.before then
        local unique = {}
        local check = {}

        for _, c in ipairs(context.full_hand) do
        for suit, _ in pairs(SMODS.Suits) do
            if c:is_suit(suit) and not unique[suit] then
                unique[suit] = true
                table.insert(check, suit)
            end
        end
    end

    if #check == 2 then
        local suit1 = check[1]
        local suit2 = check[2]
        local lv, c, m = self.config.lv, self.config.c, self.config.m
        Spectrallib.level_suit(suit1, sleeve, lv, c, m)
        Spectrallib.level_suit(suit2, sleeve, lv, c, m)
        end
    end
end
end,

}

CardSleeves.Sleeve {
    key = "hate",
    name = "Hateful Sleeve",
    atlas = "sleeve_atlas",
    pos = { x = 1, y = 0 },
    unlocked = true,
    config = { trigger = nil },
    loc_vars = function(self)
        local key
        local vars = {}
        if self.get_current_deck_key() == "b_busterb_hate" then
            key = self.key .. "_alt"
            G.GAME.busterb_hatestart = false
        else
            key = self.key
            G.GAME.busterb_hatestart = false
        end
        return { key = key, vars = vars }
    end,
    apply = function(self, sleeve)
        CardSleeves.Sleeve.apply(self)
        G.GAME.busterb_hatestart = false
    if self.get_current_deck_key() == "b_busterb_hate" then
   if G.STATE == G.STATES.BLIND_SELECT and G.GAME.busterb_hatestart ~= true then
                G.GAME.busterb_hatestart = true
                G.GAME.modifiers.scaling = (G.GAME.modifiers.scaling or 1) + 100
            G.E_MANAGER:add_event(Event({
            func = function()
				play_sound('busterb_mus',1)
				G.ROOM.jiggle = G.ROOM.jiggle + 35
                change_operator(1)
                G.HUD:get_UIE_by_ID('hand_operator_container').children[1].config.colour = G.C.GRANDIOSE
                G.HUD:get_UIE_by_ID('hand_operator_container').children[1]:juice_up(15,15)
                return true
            end
        }))
        end
    else
    G.E_MANAGER:add_event(Event({
        func = function()
        SMODS.add_card({ key = "c_busterb_trial" })
        SMODS.add_card({ key = "c_busterb_mugen" })
        ease_hyper_ante_win(1e100,1e100)
        return true
    end
}))
    end
    end,
        calculate = BustB.hatedeck.calculate
}

CardSleeves.Sleeve {
    key = "sttgl",
    name = "Super Tengen Toppa Sleeve",
    atlas = "sleeve_atlas",
    pos = { x = 2, y = 0 },
    unlocked = true,
    config = { joker_slot = 4, start = true },
    loc_vars = function(self, info_queue)
        local key
        local vars = {}
        if self.get_current_deck_key() == "b_busterb_sttgl" then
            key = self.key .. "_alt"
        else
            key = self.key
        end
        return { key = key, vars = vars }
    end,
    apply = function(self, sleeve)
            if self.get_current_deck_key() == "b_busterb_sttgl" then
                return else
    G.GAME.starting_params.joker_slots = G.GAME.starting_params.joker_slots - self.config.joker_slot
        G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
       func = function()
        G.SETTINGS.paused = true

        local selectable_jokers = {}

        for _, v in ipairs(G.P_CENTER_POOLS.Joker) do
          if (   
                 v.rarity == "busterb_Eldritch"
            ) then
            selectable_jokers[#selectable_jokers + 1] = v
          end
        end

        -- If the list of jokers is empty, we want at least one option so the user can leave the menu
        if #selectable_jokers <= 0 then
          selectable_jokers[#selectable_jokers + 1] = G.P_CENTERS.j_joker
        end

        G.FUNCS.overlay_menu {
          config = { no_esc = true },
          definition = mugen_apostle_of_wands_collection_UIBox(
            selectable_jokers,
            { 5, 5, 5 },
            {
              no_materialize = true,
              modify_card = function(other_card, center)
                other_card.sticker = get_joker_win_sticker(center)
                busterb_create_select_card_ui(other_card, G.jokers, "e_negative")
              end,
              h_mod = 1.05,
            }
          ),
        }
           return true
       end
    }))
        end
    end,
        calculate = function(self, sleeve, context)
            if self.get_current_deck_key() == "b_busterb_sttgl" then
                if context.modify_shop_card and self.config.start == true then
                    self.config.start = false
                    G.E_MANAGER:add_event(Event({
                    func = function()
                    context.card:set_edition("e_negative",nil,true)
                    context.card.ability.couponed = true
                    context.card:set_cost()
                    context.card:juice_up(.3,.5)
                    play_sound("negative",1.5,0.4)
                    return true
                    end,
                    }))
                end
            if context.ending_shop then
                self.config.start = true
            end
        end
end
}

CardSleeves.Sleeve {
    key = "pep",
    name = "Peppino's Play Box",
    atlas = "sleeve_atlas",
    pos = { x = 3, y = 0 },
    unlocked = true,
    config = { multiuse = 2, joker_slot = -1 },
    loc_vars = function(self, info_queue)
        local key
        local vars = {}
        if self.get_current_deck_key() == "b_busterb_pep" then
            key = self.key .. "_alt"
        else
            key = self.key
            vars = { self.config.multiuse, self.config.joker_slot }
        end
        return { key = key, vars = vars }
    end,
    apply = function(self, sleeve)
		if G.GAME.selected_back and G.GAME.selected_back.effect.center.original_key == "pep" then
                    G.E_MANAGER:add_event(Event({
                    func = function()
                        G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card{key = "j_busterb_peppino",area = G.jokers}
                        return true
                        end,
                        }))
                    return true
                    end,
                    }))
                else
			G.GAME.pizza_rate = G.GAME.pizza_rate * 100
		end
    end,
        calculate = BustB.pepdeck.calculate
}