-- Happy?
if next(SMODS.find_mod("Cryptid")) then
    local rarities = { "busterb_Grandiose", "busterb_Eldritch" }
    for _, v in ipairs(rarities) do
        Cryptid.pointerblistifytype("rarity", v, nil)
    end
end
