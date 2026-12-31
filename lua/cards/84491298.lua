-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84491298, "Cell Explosion Virus", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when an opponent's monster with an A-Counter declares an attack. Destroy all Attack Position monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
