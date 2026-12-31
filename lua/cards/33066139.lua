-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33066139, "Reaper of the Cards", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Select 1 Trap Card on the field and destroy it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
