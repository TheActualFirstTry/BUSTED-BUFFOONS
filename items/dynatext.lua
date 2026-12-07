SMODS.DynaTextEffect {
    key = "rotating",
    func = function (self, index, letter)
        letter.r = math.sin((G.TIMERS.REAL + index)*1.9443) * math.pi / 7
    end
}

SMODS.DynaTextEffect {
    key = "evil_ahh",
    func = function (self, index, letter)
    end
}