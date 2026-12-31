-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35686188, "Tragedy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a face-up Attack Position monster(s) your opponent controls is changed to face-up Defense Position: Destroy all Defense Position monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
