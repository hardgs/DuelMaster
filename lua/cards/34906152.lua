-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34906152, "Mass Driver", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 monster on your side of the field to inflict 400 points of damage to your opponent's Life Points.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
