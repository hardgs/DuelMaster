-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18891691, "Perfect Machine King", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each other Machine-Type monster on the field.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { race = "Machine", kind = "monster" } }, g) end },
  }
end)
