if SMODS.DynaTextEffect then
SMODS.DynaTextEffect {
    key = "rotating",
    func = function (self, index, letter)
        letter.r = math.sin((G.TIMERS.REAL + index)*1.9443) * math.pi / 7
    end
}

-- Stolen from MAYHEM w MAYHEM

SMODS.DynaTextEffect {
    key = "crazy_ahh",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        -- jitter shit!!!
        letter.offset.x = (math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))
        letter.offset.y = (math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))
        letter.scale = letter.scale + (math.random(-0.001,0.001))
        if math.random() < 0.09 then
            letter.offset.x = math.tan(letter.offset.x * (math.random() * 10))
            letter.offset.y = math.tan(letter.offset.y * (math.random() * 10))
            letter.scale = letter.scale + .1
        end
    end
}

SMODS.DynaTextEffect {
    key = "virusdyna",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        -- jitter shit!!!
        letter.offset.x = (math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))
        letter.offset.y = (math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))
        letter.scale = letter.scale + (math.random(-0.001,0.001))
        if math.random() < 0.09 then
            letter.offset.x = math.tan(letter.offset.x * (math.random() * 10))
            letter.offset.y = math.tan(letter.offset.y * (math.random() * 10))
            letter.scale = letter.scale + .1
        end
        local progress = G.TIMERS.REAL * 0.4 - index * 0.12
        letter.colour = BustB.grad(SMODS.Gradients["busterb_virusgrad"].colours, progress)
    end
}

SMODS.DynaTextEffect {
    key = "evil",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        -- jitter shit!!!
        letter.offset.x = math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))
        letter.offset.y = math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))
        letter.scale = letter.scale + (math.random(-0.01,0.01))
        if math.random() < 0.09 then
            letter.offset.x = (letter.offset.x/letter.offset.y) * math.tan(letter.offset.x * (math.random(math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))) * 10))
            letter.offset.y = (letter.offset.y/letter.offset.x) * math.tan(letter.offset.y * (math.random(math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))) * 10))
            letter.scale = letter.scale + ((.1*letter.offset.x)*(.1*letter.offset.y))
        end
    end
}

SMODS.DynaTextEffect {
    key = "testrun",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 3.5
        -- tilting idk
        letter.r = math.cos(t) * 0.08
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.05
        -- why tf isn't this working
        local progress = G.TIMERS.REAL * 0.5 - index * 0.12
        letter.colour = BustB.grad(SMODS.Gradients["busterb_epileptic"].colours, progress)
    end
}

SMODS.DynaTextEffect {
    key = "evilgrad",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        -- jitter shit!!!
        letter.offset.x = math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))
        letter.offset.y = math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))
        letter.scale = letter.scale + (math.random(-0.01,0.01))
        if math.random() < 0.09 then
            letter.offset.x = (letter.offset.x/letter.offset.y) * math.tan(letter.offset.x * (math.random(math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))) * 10))
            letter.offset.y = (letter.offset.y/letter.offset.x) * math.tan(letter.offset.y * (math.random(math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))) * 10))
            letter.scale = letter.scale + ((.1*letter.offset.x)*(.1*letter.offset.y))
        end
        local progress = G.TIMERS.REAL * 0.4 - index * 0.12
        letter.colour = BustB.grad(SMODS.Gradients["busterb_technopotentgradient"].colours, progress)
    end
}

SMODS.DynaTextEffect {
    key = "vess",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        -- jitter shit!!!
        letter.offset.x = math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))
        letter.offset.y = math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))
        letter.scale = letter.scale + (math.random(-0.01,0.01))
        if math.random() < 0.09 then
            letter.offset.x = (letter.offset.x/letter.offset.y) * math.tan(letter.offset.x * (math.random(math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))) * 10))
            letter.offset.y = (letter.offset.y/letter.offset.x) * math.tan(letter.offset.y * (math.random(math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))) * 10))
            letter.scale = letter.scale + ((.1*letter.offset.x)*(.1*letter.offset.y))
        end
        local progress = G.TIMERS.REAL * 0.4 - index * 0.12
        letter.colour = BustB.grad(SMODS.Gradients["busterb_unstable"].colours, progress)
    end
}

SMODS.DynaTextEffect {
    key = "cane",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        -- jitter shit!!!
        letter.offset.x = math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))
        letter.offset.y = math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))
        letter.scale = letter.scale + (math.random(-0.01,0.01))
        if math.random() < 0.09 then
            letter.offset.x = (letter.offset.x/letter.offset.y) * math.tan(letter.offset.x * (math.random(math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))) * 10))
            letter.offset.y = (letter.offset.y/letter.offset.x) * math.tan(letter.offset.y * (math.random(math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))) * 10))
            letter.scale = letter.scale + ((.1*letter.offset.x)*(.1*letter.offset.y))
        end
        local progress = G.TIMERS.REAL * 0.4 - index * 0.12
        letter.colour = BustB.grad(SMODS.Gradients["busterb_grand"].colours, progress)
    end
}

SMODS.DynaTextEffect {
    key = "gen_tilt",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 2.5
        -- tilting idk
        letter.r = math.cos(t) * 0.1
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.08
    end
}

SMODS.DynaTextEffect {
    key = "elder",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 2.5
        -- tilting idk
        letter.r = math.cos(t) * 0.05
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.01
        -- why tf isn't this working
        local progress = G.TIMERS.REAL * 0.5 - index * 0.12
        letter.colour = BustB.grad(SMODS.Gradients["busterb_bigbang"].colours, progress)
    end
}

SMODS.DynaTextEffect {
    key = "the",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 2.5
        -- tilting idk
        letter.r = math.cos(t) * 0.05
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.01
        -- why tf isn't this working
        local progress = G.TIMERS.REAL * 0.5 - index * 0.12
        letter.colour = BustB.grad(SMODS.Gradients["busterb_GoldenFreddyGradient"].colours, progress)
    end
}


SMODS.DynaTextEffect {
    key = "just_ass",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 50
        -- tilting idk
        letter.r = math.cos(t) * 0.08
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.05
    end
}

SMODS.DynaTextEffect {
    key = "evilgrr",
    func = function(self, index, letter)
        -- Pick a random character from the pool every frame
                local t = G.TIMERS.REAL * 4 + index * 0.5
        -- jitter shit!!!
        letter.offset.x = math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))
        letter.offset.y = math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))
        letter.scale = letter.scale + (math.random(-0.01,0.01))
        if math.random() < 0.09 then
            letter.offset.x = (letter.offset.x/letter.offset.y) * math.tan(letter.offset.x * (math.random(math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))) * 10))
            letter.offset.y = (letter.offset.y/letter.offset.x) * math.tan(letter.offset.y * (math.random(math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))) * 10))
            letter.scale = letter.scale + ((.1*letter.offset.x)*(.1*letter.offset.y))
        end
        local table = {}
        table.rand_char = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char2 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char3 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char4 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char5 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char6 = BustB.charUNT[math.random(#BustB.charUNT)]
        letter.letter:set(pseudorandom_element(table,pseudoseed("idk")))
        end
}
SMODS.DynaTextEffect {
    key = "vessgrr",
    func = function(self, index, letter)
        -- Pick a random character from the pool every frame
                local t = G.TIMERS.REAL * 4 + index * 0.5
        -- jitter shit!!!
        letter.offset.x = math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))
        letter.offset.y = math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))
        letter.scale = letter.scale + (math.random(-0.01,0.01))
        if math.random() < 0.09 then
            letter.offset.x = (letter.offset.x/letter.offset.y) * math.tan(letter.offset.x * (math.random(math.random(math.cos((index * 10) + G.TIMERS.REAL * 10) * 5 + (math.tan(index + G.TIMERS.REAL)))) * 10))
            letter.offset.y = (letter.offset.y/letter.offset.x) * math.tan(letter.offset.y * (math.random(math.random(math.sin(-((index * 25) + G.TIMERS.REAL * 8)) * 0.4) - (math.tan(index + G.TIMERS.REAL * 0.4))) * 10))
            letter.scale = letter.scale + ((.1*letter.offset.x)*(.1*letter.offset.y))
        end
        local table = {}
        table.rand_char = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char2 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char3 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char4 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char5 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char6 = BustB.charUNT[math.random(#BustB.charUNT)]
        letter.letter:set(pseudorandom_element(table,pseudoseed("idk")))
        local progress = G.TIMERS.REAL * 0.4 - index * 0.12
        letter.colour = BustB.grad(SMODS.Gradients["busterb_unstable"].colours, progress)
        end
}

SMODS.DynaTextEffect {
    key = "grr",
    func = function(self, index, letter)
        -- Pick a random character from the pool every frame
        local table = {}
        table.rand_char = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char2 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char3 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char4 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char5 = BustB.charUNT[math.random(#BustB.charUNT)]
        table.rand_char6 = BustB.charUNT[math.random(#BustB.charUNT)]
        letter.letter:set(pseudorandom_element(table,pseudoseed("idk")))
    end
}

-- stolen from aikoshen w aikoshen

        SMODS.DynaTextEffect {
        key = "snaking",
        func = function (dynatext, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
            letter.offset.x = math.sin(t) * 50
            letter.offset.y = math.cos(t) * 50
        end
    }
            SMODS.DynaTextEffect {
        key = "assral",
        func = function (dynatext, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.4
--            letter.offset.x = math.sin(t) * 25
            letter.offset.y = math.cos(-t) * 25
        local progress = G.TIMERS.REAL * 0.4 - index * 0.12
            letter.colour = BustB.grad(SMODS.Gradients["busterb_epileptic"].colours, progress)
        end
    }
    SMODS.DynaTextEffect {
        key = "jimb",
        func = function (dynatext, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.4
--            letter.offset.x = math.sin(t) * 25
            letter.offset.y = math.cos(-t) * 25
        local progress = G.TIMERS.REAL * 0.4 - index * 0.12
            letter.colour = BustB.grad(SMODS.Gradients["busterb_balatro"].colours, progress)
        end
    }
    SMODS.DynaTextEffect {
        key = "greddy",
        func = function (dynatext, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.4
--            letter.offset.x = math.sin(t) * 25
            letter.offset.y = math.cos(-t) * 25
        local progress = G.TIMERS.REAL * 0.4 - index * 0.12
            letter.colour = BustB.grad(SMODS.Gradients["busterb_GoldenFreddyGradient"].colours, progress)
        end
    }
        SMODS.DynaTextEffect {
        key = "gr_shift",
        func = function (dynatext, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.4
            letter.offset.x = math.sin(t) * 25
            letter.offset.y = math.cos(-t) * 25
        local progress = G.TIMERS.REAL * 0.4 + index * 0.12
            letter.colour = BustB.grad(SMODS.Gradients["busterb_grahkongradient"].colours, progress)
        end
    }

    SMODS.DynaTextEffect {
    key = "crimb",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 3.5 - index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 50
        -- tilting idk
        letter.r = math.cos(t) * 0.04
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.05
        local progress = G.TIMERS.REAL * 0.5 - index * 0.12
            letter.colour = BustB.grad(SMODS.Gradients["busterb_crimbograd"].colours, progress)
    end
}

    SMODS.DynaTextEffect {
    key = "gaw",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 3.5 - index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 50
        -- tilting idk
        letter.r = math.cos(t) * 0.04
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.05
        local progress = G.TIMERS.REAL * 0.5 - index * 0.12
            letter.colour = BustB.grad(SMODS.Gradients["slib_echips"].colours, progress)
    end
}

    SMODS.DynaTextEffect {
    key = "gen_wave",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.cos(t) * 50
        -- tilting idk
        letter.r = math.cos(t) * 0.04
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.05
    end
}

SMODS.DynaTextEffect {
    key = "aph",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 50
        -- tilting idk
--        letter.r = math.cos(t) * 0.04
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.05
        local progress = G.TIMERS.REAL * 0.6 + index * 0.12
            letter.colour = BustB.grad(SMODS.Gradients["busterb_hedera"].colours, progress)
    end
}

SMODS.DynaTextEffect {
    key = "tom",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 50
        -- tilting idk
--        letter.r = math.cos(t) * 0.04
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.05
        local progress = G.TIMERS.REAL * 0.6 + index * 0.12
            letter.colour = BustB.grad(SMODS.Gradients["busterb_Thomasgradient"].colours, progress)
    end
}

SMODS.DynaTextEffect {
    key = "cupcake",
    func = function(self, index, letter)
        local t = G.TIMERS.REAL * 4 + index * 0.5
        --wavy wavy ooo
        letter.offset.y = math.sin(t) * 50
        -- tilting idk
        letter.r = math.cos(t) * 0.04
        --pulse thing
        letter.scale = letter.scale + math.sin(t * 2) * 0.05
        local progress = G.TIMERS.REAL * 0.6 + index * 0.12
            letter.colour = BustB.grad(SMODS.Gradients["busterb_grand"].colours, progress)
    end
}
end