-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33323657, "Psychic Soul", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 Psychic-Type monster you control. Gain Life Points equal to the Level of the Tributed monster x 300.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Psychic", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "level", mult = 300 })
    end,
  }
end)
