-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68950538, "Digital Bug Centibit", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this face-up card is changed from Attack Position to Defense Position: You can Special Summon 1 Level 3 Insect-Type monster from your Deck in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Insect", kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
