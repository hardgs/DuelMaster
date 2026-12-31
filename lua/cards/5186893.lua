-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5186893, "Red-Eyes Zombie Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card in Attack Position by Tributing 1 Zombie monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys a Zombie monster by battle and sends it to the GY: You can Special Summon that Zombie monster.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
