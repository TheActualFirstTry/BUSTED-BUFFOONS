SMODS.Sound{
    key = "Atomic1",
    path = "Atomic1.ogg",
    volume = 0.8
}
SMODS.Sound{
    key = "Thunder1",
    path = "Thunder1.ogg",
    volume = 0.8
}
SMODS.Sound{
    key = "virus_sfx",
    path = "virus.ogg",
    volume = 1
}
SMODS.Edition {
    key = 'atomic',
    shader = 'atomic',
    prefix_config = {
        shader = "atomic"
    },
    config = {mult = 1.1 },
    in_shop = true,
    weight = 0.03,
    extra_cost = 0,
    sound = { sound = "busterb_Atomic1", per = 1.2, vol = 0.1 },
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.mult, colours = { SMODS.Gradients["busterb_Thomasgradient"]} } }
    end,
    get_weight = function(self)
		return G.GAME.edition_rate * self.weight
    end,
    calculate = function(self, card, context)
        if context.post_joker or (context.main_scoring and context.cardarea == G.play) then
            return {
                ee_mult = self.config.mult,
                message = "^^ "..self.config.mult, colour = SMODS.Gradients["busterb_Thomasgradient"], sound = "busterb_Atomic1"
            }
        end
    end
}

SMODS.Edition {
    key = 'nuclear',
    shader = 'nuclear',
    prefix_config = {
        shader = "nuclear"
    },
    config = { chips = 1.1 },
    in_shop = true,
    weight = 0.03,
    extra_cost = 0,
    sound = { sound = "busterb_Thunder1", per = 1.2, vol = 0.1 },
    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.chips, colours = { SMODS.Gradients["busterb_grahkongradient"]} } }
    end,
    get_weight = function(self)
		return G.GAME.edition_rate * self.weight
    end,
    calculate = function(self, card, context)
        if context.post_joker or (context.main_scoring and context.cardarea == G.play) then
            return {
                ee_chips = self.config.chips,
                message = "^^ "..self.config.chips, colour = SMODS.Gradients["busterb_grahkongradient"], sound = "busterb_Thunder1"
            }
        end
    end
}

SMODS.Edition {
    key = 'virus',
    shader = 'virus',
    prefix_config = {
        shader = "virus"
    },
    config = { val = .5, immutable = { default = 1 } },
    in_shop = true,
    weight = 0.03,
    extra_cost = 0,
    sound = { sound = "busterb_virus_sfx" },
    loc_vars = function(self, info_queue, card)
        local count = 0
        if G.I and G.I.CARD then
            for _, c in ipairs(G.I.CARD) do
                if c.area and c.edition and c.edition.key == self.key then
                    count = count + 1
                end
            end
        end
        return { vars = { self.config.val, self.config.val * count, self.config.immutable.default, colours = { SMODS.Gradients["busterb_virusgrad"]} } }
    end,
    get_weight = function(self)
		return G.GAME.edition_rate * self.weight
    end,
    calculate = function(self, card, context)
        if context.post_joker or (context.main_scoring and context.cardarea == G.play) then
            local count = 0
            for _, c in ipairs(G.I.CARD) do
                if c.area and c.edition and c.edition.key == self.key then
                    count = count + 1
                end
            end
            if count > 0 then
                return {
                    xmult = (count * self.config.val)
                }
            end
        end
end
}