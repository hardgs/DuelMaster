-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74952447, "Testudo erat Numen", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Neither player can Special Summon monsters with 1800 or more ATK.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atkMin = 1800 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
