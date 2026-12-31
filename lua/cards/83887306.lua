-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83887306, "Two-Pronged Attack", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select and destroy 2 of your monsters and 1 of your opponent's monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 2, max = 2 } } })
    end,
  }
end)
