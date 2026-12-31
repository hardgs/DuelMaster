-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4064256, "Zombie World", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "All monsters on the field and in the GYs become Zombie monsters. Neither player can Tribute Summon monsters, except Zombie monsters.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
