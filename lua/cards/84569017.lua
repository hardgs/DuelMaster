-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84569017, "Spearfish Soldier", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each of your banished Fish, Sea Serpent, and Aqua-Type monsters.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "me", where = "banished", filter = { race = "Sea Serpent", kind = "monster" } }, g) end },
  }
end)
