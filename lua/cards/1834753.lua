-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1834753, "Overdrive Teleporter", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can pay 2000 Life Points to Special Summon 2 Level 3 Psychic-Type monsters from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Psychic", kind = "monster", level = 3 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
