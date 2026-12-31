-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46700124, "Machine King", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each Machine-Type monster on the field.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { race = "Machine", kind = "monster" } }, g) end },
  }
end)
