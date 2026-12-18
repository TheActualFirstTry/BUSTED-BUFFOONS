SMODS.Sound{
    key = "fahhh1",
    path = "fah.ogg",
}

SMODS.Sound{
    key = "mystery",
    path = "snd_mysterygo.wav",
}

BustB = {}
BustB.current_mod = SMODS.current_mod
BustB.current_mod.config = SMODS.current_mod.config or {} --is this nil check needed? idk but i saw crash reports related to this

SMODS.current_mod.spectrallib_features = { "ascension_power" }

-- Mod Badge Shader
SMODS.Atlas{
	key = "mask",
	path = "mask.png",
	px = 240,
	py = 263
}

SMODS.Atlas{
	key = "non",
	path = "nonjoker.png",
	px = 71,
	py = 95
}

SMODS.Atlas {
    key = "a_pack",
    path = "Packs.png",
    px = 71,
    py = 95
}

SMODS.Shader({ key = 'atomic', path = 'atomic.fs' })
SMODS.Shader({ key = 'nuclear', path = 'nuclear.fs' })
SMODS.Shader({ key = 'virus', path = 'virus.fs' })

SMODS.Atlas({
	key = 'atlas_Admin',
	path = 'ls.png',
	px = 71, py = 95,
	atlas_table = 'ANIMATION_ATLAS',
	frames = 2,
	fps = 2
})


SMODS.Atlas {
  key = "mblinds",
  path =  "MythBlinds.png",
  px = 34,
  py = 34,
  atlas_table = 'ANIMATION_ATLAS',
  frames = 8,
  fps = 8,
}

SMODS.Sound{
    key = "maltigi",
    path = "maltigi.ogg"
}
SMODS.Sound{
    key = "bear5",
    path = "Bear5.ogg",
    volume = 0.1
}
SMODS.Sound{
    key = "cast",
    path = "cast.wav",
}
SMODS.Sound{
    key = "star",
    path = "star.wav",
}
SMODS.Sound{
    key = "gigapunch",
    path = "gigapunch.wav",
}


 SMODS.Sound {
    key = "crit",
    path = "crit.ogg",
}

SMODS.Sound {
    key = "susielaugh",
    path = "laughsusie.ogg"
}

SMODS.Sound{
    key = "bang",
    path = "mus_explosion.wav"
}
SMODS.Sound{
    key = "gigatalk",
    path = "mus_sfx_a_gigatalk.wav",
}

SMODS.Sound{
    key = "orch",
    path = "mus_f_orchhit.wav"
}

SMODS.Sound{
    key = "gonerlaugh",
    path = "mus_sfx_hypergoner_laugh.ogg"
}

SMODS.Sound{
    key = "note",
    path = "mus_f_endnote.wav"
}


SMODS.Sound{
    key = "mus",
    path = "mus_create.wav"
}


SMODS.Sound{
    key = "locknload",
    path = "shotgunload.ogg"
}
SMODS.Sound{
    key = "gunshot",
    path = "shotgunshot.ogg"
}
SMODS.Sound{
    key = "vigi",
    path = "vigi1.ogg"
}

SMODS.Sound{
    key = "token",
    path = "e_gilded.ogg"
}

SMODS.Sound{
    key = "weird",
    path = "snd_ominous.wav"
}


SMODS.Gradient{
    key = "technopotentgradient",
    colours = {
        HEX("1ac282"),
        HEX("97f1cf")
    },
    cycle = 1,
    interpolation = 'trig',
}

SMODS.Gradient{
    key = "crimbograd",
    colours = {
        HEX("a10000"),
        HEX("00ffff")
    },
    cycle = 1,
    interpolation = 'trig',
}


SMODS.Gradient{
    key = "tgdark",
    colours = {
        HEX("FF16A36D"),
        HEX("FF83D2B4")
    },
    cycle = 1,
    interpolation = 'trig',
}

SMODS.Gradient{
    key = "mach",
    colours = {
        HEX("23327f"),
        HEX("664aaa")
    },
    cycle = 1,
    interpolation = 'trig',
}

SMODS.Gradient{
    key = "mach2",
    colours = {
        HEX("664aaa"),
        HEX("23327f")
    },
    cycle = 1,
    interpolation = 'trig',
}

SMODS.Atlas{
	key = "modicon",
	path = "Logo.png",
	px = 34,
	py = 34
}

SMODS.Atlas {
    key = "placeholder",
    path = "placeholder.png",
    px = 71,
    py = 95,
}
SMODS.Atlas{
    key = "Grandholder",
    path = "Grandholder.png",
    px = 71,
    py = 95
}
-- Epileptic color for Grandiose
SMODS.Gradient{
    key = "epileptic",
    colours = {
        HEX('FF0000'),
        HEX('FF7F00'),
        HEX('FFFF00'),
        HEX('00FF00'),
        HEX('00FFFF'),
        HEX('0000FF'),
        HEX('8B00FF'),
        HEX('FF00FF')
    },
    cycle = 0.75,
    interpolation = 'trig',
}
SMODS.Gradient{
    key = "grand",
    colours = {
        G.C.SECONDARY_SET.Spectral,
        G.C.PURPLE,
        G.C.SECONDARY_SET.Tarot,
        G.C.RED,
        G.C.FILTER,
        G.C.GOLD,
        G.C.GREEN,
        G.C.SECONDARY_SET.Planet,
        G.C.CHIPS
    },
    cycle = 4,
    interpolation = update_exp_colour,
}
SMODS.Gradient{
    key = "SecretG",
    colours = {
        G.C.SUITS.Spades,
        G.C.SECONDARY_SET.Enhanced
    },
    cycle = 1,
    interpolation = 'trig',
}
SMODS.Gradient{
    key = "eemultgradient",
    colours = {
        G.C.RED,
        HEX('f7b4c6'),
    },
    cycle = 4,
    interpolation = 'trig',
}
SMODS.Gradient{
    key = "eechipsgradient",
    colours = {
        G.C.SECONDARY_SET.Spectral,
        HEX('00FFFF'),
    },
    cycle = 4,
    interpolation = 'trig',
}
SMODS.Gradient{
    key = "grahkongradient",
    colours = {
        G.C.GOLD,
        G.C.GREEN,
    },
    cycle = 4,
    interpolation = 'trig',
}
SMODS.Gradient{
    key = "balatro",
    colours = {
        G.C.MULT,
        G.C.GOLD,
        G.C.CHIPS,
        G.C.GREEN
    },
    cycle = 1,
    interpolation = 'linear',
}
SMODS.Gradient{
    key = "Thomasgradient",
    colours = {
        G.C.SUITS.Spades,
        G.C.SECONDARY_SET.Spectral,
        G.C.GOLD,
        G.C.SUITS.Hearts
    },
    cycle = 1,
    interpolation = 'trig',
}
SMODS.Gradient{
    key = "GoldenFreddyGradient",
    colours = {
        G.C.SUITS.Diamonds,
        G.C.GOLD,
        G.C.WHITE,
        G.C.MONEY,
        G.C.FILTER,
    },
    cycle = 1,
    interpolation = 'trig',
}
SMODS.Gradient{
    key = "hedera",
    colours = {
        HEX('5e7297'),
        HEX('b0a8e0'),
        HEX('c1c8f9'),
        HEX('b0a8e0'),
    },
    cycle = 4,
    interpolation = 'trig',
}
SMODS.Gradient{
    key = "bigbang",
    colours = {
        HEX('262626'),
        HEX('BC1006'),
        HEX('DB4026'),
        HEX('FF7031'),
        HEX('FFDE74'),
        HEX('FFFFC2'),
        HEX('FFFFFF'),
        HEX('FFFFC2'),
        HEX('FFDE74'),
        HEX('FF7031'),
        HEX('DB4026'),
        HEX('BC1006'),
    },
    cycle = 1,
    interpolation = 'trig',
}
SMODS.Gradient{
    key = "unstable",
    colours = {
        HEX('1b0033'),
        HEX('3d0075'),
        HEX('5e00b8'),
        HEX('7f00ff'),
        HEX('5e00b8'),
        HEX('3d0075'),
        HEX('1b0033'),
        HEX('3d0075'),
        HEX('5e00b8'),
        HEX('7f00ff'),
    },
    cycle = 1,
    interpolation = 'trig',
}

SMODS.Gradient{
    key = "virusgrad",
    colours = {
        HEX('4358cc'),
        HEX('9e62ad'),
    },
    cycle = 1,
    interpolation = 'trig',
}
----------------Other Colours------------------
loc_colour("inactive")
G.ARGS.LOC_COLOURS.busterb_epileptic = SMODS.Gradients["busterb_epileptic"]
G.ARGS.LOC_COLOURS.busterb_grand = SMODS.Gradients["busterb_grand"]
G.ARGS.LOC_COLOURS.busterb_secret = SMODS.Gradients["busterb_secret"]
G.ARGS.LOC_COLOURS.busterb_eemult = SMODS.Gradients["busterb_eemultgradient"]
G.ARGS.LOC_COLOURS.busterb_eechips = SMODS.Gradients["busterb_eechipsgradient"]
G.ARGS.LOC_COLOURS.busterb_dreamy = HEX('5e7297')
G.ARGS.LOC_COLOURS.busterb_fantastic = HEX('b00b69')
G.ARGS.LOC_COLOURS.busterb_Thomas = SMODS.Gradients["busterb_Thomasgradient"]
G.ARGS.LOC_COLOURS.busterb_gfreddy = SMODS.Gradients["busterb_GoldenFreddyGradient"]
G.ARGS.LOC_COLOURS.busterb_balatro = SMODS.Gradients["busterb_balatro"]
G.ARGS.LOC_COLOURS.busterb_bbblack = HEX('3F3F3F')
G.ARGS.LOC_COLOURS.busterb_infinity = HEX('E36956')
G.ARGS.LOC_COLOURS.busterb_pizza = HEX('bc1006')
G.ARGS.LOC_COLOURS.busterb_hedra = SMODS.Gradients["busterb_hedera"]
G.ARGS.LOC_COLOURS.busterb_bigbang = SMODS.Gradients["busterb_bigbang"]
G.ARGS.LOC_COLOURS.busterb_unstable = SMODS.Gradients["busterb_unstable"]
G.ARGS.LOC_COLOURS.busterb_secrets = SMODS.Gradients["busterb_SecretG"]
G.ARGS.LOC_COLOURS.busterb_technopotent = SMODS.Gradients["busterb_technopotentgradient"]
G.ARGS.LOC_COLOURS.busterb_grahkon = SMODS.Gradients["busterb_grahkongradient"]
G.ARGS.LOC_COLOURS.busterb_crimbograd = SMODS.Gradients["busterb_crimbograd"]
G.ARGS.LOC_COLOURS.busterb_virusgrad = SMODS.Gradients["busterb_virusgrad"]
G.ARGS.LOC_COLOURS.busterb_bloodred = HEX("FF1818")
G.C.BLOODRED = HEX("FF1818")
G.C.BBBLACK = HEX('3F3F3F')
G.C.INFINITY = HEX('E36956')
G.C.PIZZA = HEX('bc1006')
G.C.DREAMY = HEX('5e7297')
G.C.FANTASTIC = HEX('b00b69')
G.C.THOMAS = SMODS.Gradients["busterb_Thomasgradient"]
G.C.GRANDIOSE = SMODS.Gradients["busterb_grand"]
G.C.BALATRO = SMODS.Gradients["busterb_balatro"]
G.C.EPILEPSY = SMODS.Gradients["busterb_epileptic"]
G.C.GRAHKON = SMODS.Gradients["busterb_grahkongradient"]
G.C.BBSECRET = SMODS.Gradients["busterb_SecretG"]
G.C.TECHNO = SMODS.Gradients["busterb_technopotentgradient"]
G.C.CRIMBO = SMODS.Gradients["busterb_crimbograd"]
G.C.VIRUS = SMODS.Gradients["busterb_virusgrad"]
-- Jokers Pool

SMODS.ObjectType{
    key = "all_bb_joker",
    default = "j_busterb_thomas",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "bustjokers",
    default = "j_busterb_spinel",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
-- Secret Jokers
SMODS.ObjectType{
    key = "Eldritch",
    default = "j_busterb_astro",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.Atlas {
    key = "atlas_undiscovered_pizza",
    path = "UndiscoveredPizza.png",
    px = 71,
    py = 95
}
SMODS.UndiscoveredSprite {
    key = "Pizza",
    atlas = "atlas_undiscovered_pizza",
    pos = {
        x = 0,
        y = 0
    }
}
SMODS.ConsumableType{
    key = "Pizza",
    default = "c_busterb_plain",
    cards = {},
    collection_rows = { 5, 5 },
    primary_colour = HEX('bc1006'),
    secondary_colour = HEX('7d0000'),
    shop_rate = 0.5,
}

SMODS.Atlas {
    key = "atlas_undiscovered_inf",
    path = "UndiscoveredInf.png",
    px = 71,
    py = 95
}
SMODS.UndiscoveredSprite {
    key = "Infinity",
    atlas = "atlas_undiscovered_inf",
    pos = {
        x = 0,
        y = 0
    }
}
SMODS.ConsumableType{
    key = "Infinity",
    default = "c_busterb_marshall",
    cards = {},
    collection_rows = { 4, 4 },
    primary_colour = HEX('E36956'),
    secondary_colour = HEX('FFB570'),
    shop_rate = 0.05,
    select_card = 'consumeables'
}

SMODS.UndiscoveredSprite {
    key = "Machina",
    atlas = "atlas_undiscovered_boot",
    pos = {
        x = 0,
        y = 0
    },
}
SMODS.ConsumableType{
    key = "Machina",
    default = "c_busterb_admin",
    cards = {},
    collection_rows = { 4, 4 },
    primary_colour = SMODS.Gradients["busterb_mach"],
    secondary_colour = SMODS.Gradients["busterb_mach2"],
    shop_rate = 0.05,
}

SMODS.Atlas({
    key = "atlas_undiscovered_boot",
    path = "UndiscoveredBootleg.png",
	px = 71, py = 95,
	atlas_table = 'ANIMATION_ATLAS',
	frames = 2,
	fps = 2
})

SMODS.UndiscoveredSprite {
    key = "Bootleg",
    atlas = "atlas_undiscovered_boot",
    pos = {
        x = 0,
        y = 0
    },
}
SMODS.ConsumableType{
    key = "Bootleg",
    default = "c_busterb_flag",
    cards = {},
    collection_rows = { 4, 4 },
    primary_colour = HEX('138f60'),
    secondary_colour = HEX('1ac282'),
    shop_rate = 0.05,
    select_card = 'consumeables'
}
SMODS.ObjectType{
    key = "Fantastic",
    default = "j_busterb_spinel",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
--    shop_rate = 0.000000000001
}
SMODS.ObjectType{
    key = "Grandiose",
    default = "j_busterb_igor",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
--    shop_rate = 0.000000000000000000001
}
SMODS.ObjectType{
    key = "Dreamy",
    default = "j_busterb_saitama",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
--    shop_rate = 0.1
}
SMODS.ObjectType{
    key = "Other",
    default = "j_busterb_hilgard",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "inf_packs",
    default = "inf_pack_1",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "s_packs",
    default = "s_pack_1",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "pizzaboxes",
    default = "pizzabox1",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
SMODS.ObjectType{
    key = "bustpacks",
    default = "bbpack_1",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
--SMODS.ObjectType{
--    key = "Anti",
--    default = "j_busterb_thrash",
--    cards = {},
--    inject = function(self)
--        SMODS.ObjectType.inject(self)
--    end,
--}
--[[
SMODS.ObjectType{
    key = "technopotent",
    default = "j_busterb_gaia",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
}
]]
-- nvm this is useless actually
--[[
local card_stop_hover_ref = Card.stop_hover
function Card:stop_hover()
    if not (self.config.center.key == "j_busterb_aikoyori" and self.highlighted) then
        card_stop_hover_ref(self)
    end
end

G.FUNCS.busterb_use_aiko = function(e)
    local func = true
    if func then
        e.config.button = 'busterb_aiko_button'
    end
end

G.FUNCS.busterb_aiko_button = function(e)
	play_sound('cardFan2', 1, 0.75)
	love.system.openURL("https://github.com/Aikoyori/Balatro-Aikoyoris-Shenanigans")
end
--]]

local start_dissolveref = Card.start_dissolve
function Card:start_dissolve(...)
    if ((not self.ability.busterb_omega) or self.ability.bypass_omega or self.bypass_selfdestruct or self.children.price ) and (self.config.center.key ~= "j_busterb_codegaia" or self.config.center.key ~= "j_busterb_gaia_true") then
        return start_dissolveref(self, ...)
    end
end

function moony_planet(card, new_card, area)
    if not card then return nil end
    local area = area or (new_card and new_card.area) or card.area or G.consumeables
    local cardwasindeck = new_card and new_card.added_to_deck or nil
    local copy = copy_card(card, new_card)
    if new_card and cardwasindeck then copy:remove_from_deck() end
    if card.playing_card then
        G.playing_card = (G.playing_card and G.playing_card + 1) or 1
        copy.playing_card = G.playing_card
        G.deck.config.card_limit = G.deck.config.card_limit + 1
        table.insert(G.playing_cards, copy)
    end
    if (new_card and cardwasindeck) or not new_card then copy:add_to_deck() end
    if not new_card then area:emplace(copy) end
    return copy
end

-- I will probably forget ever learning how to make something like this again, i just followed a tutorial.
function BustB.grad(colours, t)
    local n = #colours
    local pos = (t % 1) * n
    local idx1 = math.floor(pos) + 1
    local idx2 = (idx1 % n) + 1
    local frac = pos - math.floor(pos)

    local c1, c2 = colours[idx1], colours[idx2]
    return {
        c1[1] + (c2[1] - c1[1]) * frac,
        c1[2] + (c2[2] - c1[2]) * frac,
        c1[3] + (c2[3] - c1[3]) * frac,
        (c1[4] or 1) + ((c2[4] or 1) - (c1[4] or 1)) * frac,
    }
end

BustB.charUNT = {
    "",
    " ",
    "  ",
    "   ",
    "    ",
    "     ",
    "      ",
    "       ",
    "        ",
    "+",
    "X",
    "/",
    "<",
    ">",
    "#",
    "^",
    "!",
    "-",
    "%",
    "?",
    "||",
    "$",
    "*",
    ";",
    "[",
    "(",
    "{",
    "]",
    ")",
    "}",
    ":",
    "--",
    "--@",
    "<@>",
    "table:[",
    "table:{",
    "table:",
    "invalid",
    "table",
    "@",
    "lovely",
    "version",
    "Version",
    "ver",
    "SMODS",
    "global",
    "double",
    "func(",
    "func",
    "func()",
    "int",
    "string",
    "busterb",
    "_busterb_",
    "BustB.",
    "BustB",
    "local",
    "()",
    "print",
    "print(",
    "print()",
    "debug",
    "blind",
    "score",
    "mult",
    "chips",
    "card",
    "bool",
    "false",
    "true",
    "none",
    "missing",
    "???",
    "ERR",
    "nil",
    "nan",
    "inf",
    "ERROR",
    "a",
    "b",
    "c",
    "d",
    "e",
    "f",
    "g",
    "h",
    "i",
    "j",
    "k",
    "l",
    "m",
    "n",
    "o",
    "p",
    "q",
    "r",
    "s",
    "t",
    "u",
    "v",
    "w",
    "x",
    "y",
    "z",
    "A",
    "B",
    "C",
    "D",
    "E",
    "F",
    "G",
    "H",
    "I",
    "J",
    "K",
    "L",
    "M",
    "N",
    "O",
    "P",
    "Q",
    "R",
    "S",
    "T",
    "U",
    "V",
    "W",
    "X",
    "Y",
    "Z",
    "1",
    "2",
    "3",
    "4",
    "5",
    "6",
    "7",
    "8",
    "9",
    "0",
}


-- Loads

assert(SMODS.load_file("items/newcalcs.lua"))()
assert(SMODS.load_file("items/otherfunctionalities.lua"))()
assert(SMODS.load_file("items/bonuses.lua"))()
assert(SMODS.load_file("items/stickers.lua"))()
assert(SMODS.load_file("items/thanks900n1.lua"))()
assert(SMODS.load_file("items/rarities.lua"))()
assert(SMODS.load_file("items/thanksrattlingsnow.lua"))()
assert(SMODS.load_file("items/spectrals.lua"))()
assert(SMODS.load_file("items/infinity.lua"))()
assert(SMODS.load_file("items/enhancement.lua"))()
assert(SMODS.load_file("items/seals.lua"))()
assert(SMODS.load_file("items/tarots.lua"))()
assert(SMODS.load_file("items/packs.lua"))()
assert(SMODS.load_file("items/common.lua"))()
assert(SMODS.load_file("items/uncommon.lua"))()
assert(SMODS.load_file("items/rarejoker.lua"))()
assert(SMODS.load_file("items/pizza.lua"))()
assert(SMODS.load_file("items/dreamyjokers.lua"))()
assert(SMODS.load_file("items/legendary.lua"))()
assert(SMODS.load_file("items/evilbuttons.lua"))()
assert(SMODS.load_file("items/hyperjokers.lua"))()
assert(SMODS.load_file("items/deck.lua"))()
assert(SMODS.load_file("items/grandjokers.lua"))()
assert(SMODS.load_file("items/secret_jokers.lua"))()
assert(SMODS.load_file("items/bootleg.lua"))()
assert(SMODS.load_file("items/edition.lua"))()
assert(SMODS.load_file("items/voucher.lua"))()
assert(SMODS.load_file("items/summusic.lua"))()
assert(SMODS.load_file("items/tag.lua"))()
assert(SMODS.load_file("items/blinds.lua"))()
assert(SMODS.load_file("items/dynatext.lua"))()
assert(SMODS.load_file("items/projectgaia.lua"))()
--assert(SMODS.load_file("unused for now/testingjokers.lua"))() -- for future jokers
--assert(SMODS.load_file("unused for now/buttonjoker.lua"))()
--assert(SMODS.load_file("unused for now/evilconsumable.lua"))()

--Requires ace.lua, if you want access to Gaia's scrapped A.C.E. ability, the console button is located in evilbuttons.lua but the file to make it actually work should be in a repo.
--assert(SMODS.load_file("items/ace.lua"))()


SMODS.current_mod.optional_features = function()
    return {
        post_trigger = true,
        retrigger_joker = true,
        quantum_enhancements = true,
		cardareas = {
            discard = true,
            deck = true
        }
}
end

SMODS.Sound{
    key = "cashregister",
    path = "cashregister.ogg"
}
SMODS.Sound{
    key = "huh",
    path = "huh.ogg"
}
SMODS.Sound{
    key = "fahhh",
    path = "fahhh.ogg"
}
SMODS.Sound{
    key = "vineboom",
    path = "vine-boom.ogg"
}
SMODS.Sound{
    key = "pepsiman",
    path = "pepsiman.ogg"
}
to_big = to_big or function(x) return x end
to_number = to_number or function(x) return x end
function deckset()
    for i = 1, #G.deck.cards do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    local pool = {}
                    for _,v in ipairs(G.P_CENTER_POOLS.Consumeables) do
                      if v.hidden  and not ( v.set == "jen_omegaconsumable" or v.set == "jen_ability" ) then pool[#pool+1] = v.key end
                end
                local random_key = pseudorandom_element(pool, "random_rare_consumeable")
            G.deck.cards[i]:set_ability(random_key, true, nil, pool)
                    return true
                end
            }))
        end
end
--purely for testing tags
function rosespawn()
    local rose = Tag("tag_busterb_rose")
    add_tag(rose)
    rose:apply_to_run({ type = "new_blind_choice" })
end
function rarespawn()
local pool = {}
                    for _,v in ipairs(G.P_CENTER_POOLS.Consumeables) do
                      if v.hidden  and not ( v.set == "jen_omegaconsumable" or v.set == "jen_ability" ) then pool[#pool+1] = v.key end
                end
                local random_key = pseudorandom_element(pool, "random_rare_consumeable")
                    if random_key then SMODS.add_card{key = random_key, edition = "e_negative"} end
            end

SMODS.Shader({
    key = "mod_badge",
    path = "shiny.fs",
    send_vars = function (element, ...)
--        if math.random() < 0.01 then print("shader's working") end
        local tile_scale = G.TILESCALE*G.TILESIZE*G.CANV_SCALE
        local vt = {x=element.VT.x, y=element.VT.y, w=element.VT.w, h=element.VT.h}
        vt.x = vt.x + (element.container and element.container.T.x or 0)
        vt.y = vt.y + (element.container and element.container.T.y + 0.018 or 0)
        local pos = {vt.x * tile_scale, vt.y * tile_scale}
        local size = {vt.w * tile_scale, vt.h * tile_scale}
        return {
            badge_pos = pos,
            badge_size = size,
            mask = SMODS.Atlases.busterb_mask.image,
        }
    end
})
--[[
local badgeHook = SMODS.create_mod_badges
function SMODS.create_mod_badges(obj, badges)
    badgeHook(obj, badges)
    if obj then
        for i = 1, #badges do
            if badges[i].nodes[1].nodes[2].config.object.content and badges[i].nodes[1].nodes[2].config.object.content.string == BustB.current_mod.display_name then
                if not obj.no_shader_on_modbadge then
                    -- badges[i].nodes[1].config.minw = 2
                    badges[i].nodes[1].config.shader = "busterb_mod_badge"
                end
            end
        end
    end
end
--]]


SMODS.Atlas{
	key = "gaiamask",
	path = "gaiamask.png",
	px = 240,
	py = 263
}

SMODS.Shader({
    key = "gaia_badge",
    path = "gaia.fs",
    send_vars = function (element, ...)
--        if math.random() < 0.01 then print("shader's working") end
        local tile_scale = G.TILESCALE*G.TILESIZE*G.CANV_SCALE
        local vt = {x=element.VT.x, y=element.VT.y, w=element.VT.w, h=element.VT.h}
        vt.x = vt.x + (element.container and element.container.T.x or 0)
        vt.y = vt.y + (element.container and element.container.T.y + 0.018 or 0)
        local pos = {vt.x * tile_scale, vt.y * tile_scale}
        local size = {vt.w * tile_scale, vt.h * tile_scale}
        return {
            badge_pos = pos,
            badge_size = size,
            mask = SMODS.Atlases.busterb_gaiamask.image,
        }
    end
})

local create_badge_ref = create_badge
function create_badge(_string, _badge_col, _text_col, scaling)
    local badge = create_badge_ref(_string, _badge_col, _text_col, scaling)
    local target_rarity = localize("k_busterb_technopotent")
--    print("_string: ".._string)
--    print("target: "..target_rarity)
    if _string == target_rarity  then
        badge.nodes[1].config.shader = "busterb_gaia_badge"
    end
    return badge
end


-- CROSSMODS

-- 900n1 Gambapack
if next(SMODS.find_mod("900N1GAMBLE")) then assert(SMODS.load_file("items/crossmodshit/silencedenhancement.lua"))() assert(SMODS.load_file("items/crossmodshit/crk.lua"))() end

-- Paradox's Stupid Ideas
if next(SMODS.find_mod("paradox_ideas")) then assert(SMODS.load_file("items/crossmodshit/ritualistic.lua"))() assert(SMODS.load_file("items/crossmodshit/thrash.lua"))() end

-- Starspace
if next(SMODS.find_mod("starspace")) then assert(SMODS.load_file("items/crossmodshit/universal.lua"))() assert(SMODS.load_file("items/crossmodshit/ralsei.lua"))() end

-- UNIK's Mod
if next(SMODS.find_mod("unik")) then assert(SMODS.load_file("items/crossmodshit/awakened.lua"))() assert(SMODS.load_file("items/crossmodshit/UNIK.lua"))() end

-- Mayhem

-- Discarded the Crossmod for the time being until i can think of another person to replace Mr. Problematic Medias Man...

-- if next(SMODS.find_mod("mayhem")) then assert(SMODS.load_file("items/crossmodshit/mayhem.lua"))() end

-- Cryptid
--if next(SMODS.find_mod("Cryptid")) then return nil else assert(SMODS.load_file("items/uiforace.lua"))() end

-- CardSleeves
if next(SMODS.find_mod("CardSleeves")) then assert(SMODS.load_file("items/crossmodshit/sleeves.lua"))() end

-- Entropy
--[[
if next(SMODS.find_mod("entr")) then 
    Entropy.EnhancementPoints = {
        m_busterb_electric = 3.7,
        m_busterb_crystallized = 4.8,
        m_busterb_nanotech = 5,
        m_busterb_bloodmarked = 7.7,
        m_busterb_frost = 7.7,
        m_busterb_glittery = 15,
        m_busterb_solar = 6.5,
        m_busterb_nebular = 6,
}
    assert(SMODS.load_file("items/crossmodshit/entropydefinitions.lua"))() 
    assert(SMODS.load_file("items/crossmodshit/invert.lua"))()
    assert(SMODS.load_file("items/crossmodshit/alternateentropy.lua"))() 
    end
--]]
BustB.bbTabs = function()
	return {
		{
			label = localize("k_busterb_music"),
			tab_definition_function = function()
				bb_nodes = {
					{
						n = G.UIT.R,
						config = { align = "cm" },
						nodes = {
						},
					},
				}
				settings = { n = G.UIT.C, config = { align = "tl", padding = 0.05 }, nodes = {} }
				settings.nodes[#settings.nodes + 1] = {n = G.UIT.R, config = {align = "cm", padding = 0.1}, nodes = { { n = G.UIT.T, config = {text = localize("k_busterb_music_cred"), colour = G.C.UI.TEXT_LIGHT, scale = 0.5} } }}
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
				settings.nodes[#settings.nodes + 1] = {n = G.UIT.R, config = {align = "cm", padding = 0.1}, nodes = { { n = G.UIT.T, config = {text = localize("k_busterb_music_desc"), colour = G.C.UI.TEXT_LIGHT, scale = 0.5} } }}
				config = { n = G.UIT.R, config = { align = "tm", padding = 0 }, nodes = { settings } }
				bb_nodes[#bb_nodes + 1] = config
				return {
					n = G.UIT.ROOT,
					config = {
						emboss = 0.05,
						minh = 6,
						r = 0.1,
						minw = 10,
						align = "cm",
						padding = 0.2,
						colour = G.C.BLACK,
					},
					nodes = bb_nodes,
				}
			end,
		},
        		{
			label = localize("k_busterb_extra"),
			tab_definition_function = function()
				bb_nodes = {
					{
						n = G.UIT.R,
						config = { align = "cm" },
						nodes = {
						},
					},
				}
				settings = { n = G.UIT.C, config = { align = "tl", padding = 0.05 }, nodes = {} }
--				settings.nodes[#settings.nodes + 1] = {n = G.UIT.R, config = {align = "cm", padding = 0.1}, nodes = { { n = G.UIT.T, config = {text = localize("k_busterb_music_cred"), colour = G.C.UI.TEXT_LIGHT, scale = 0.5} } }}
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
				settings.nodes[#settings.nodes + 1] = {n = G.UIT.R, config = {align = "cm", padding = 0.1}, nodes = { { n = G.UIT.T, config = {text = localize("k_busterb_fx_desc"), colour = G.C.UI.TEXT_LIGHT, scale = 0.5} } }}
				config = { n = G.UIT.R, config = { align = "tm", padding = 0 }, nodes = { settings } }
				bb_nodes[#bb_nodes + 1] = config
				return {
					n = G.UIT.ROOT,
					config = {
						emboss = 0.05,
						minh = 6,
						r = 0.1,
						minw = 10,
						align = "cm",
						padding = 0.2,
						colour = G.C.BLACK,
					},
					nodes = bb_nodes,
				}
			end,
		},
	}
end
SMODS.current_mod.extra_tabs = BustB.bbTabs
