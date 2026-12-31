-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2322421, "Road Warrior", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Special Summon 1 Level 2 or lower Warrior or Machine-Type monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", kind = "monster", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
