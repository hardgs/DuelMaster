-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29330706, "Armed Protector Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each Equip Card equipped to this card.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
end)
