-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62873545, "Dragon Master Knight", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each Dragon monster you control, except this card.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { race = "Dragon", kind = "monster" } }, g) end },
  }
end)
