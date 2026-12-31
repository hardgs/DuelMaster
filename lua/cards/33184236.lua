-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33184236, "Karakuri Trick House", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when the battle position of a face-up \"Karakuri\" monster you control is changed. Select 1 card on the field, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
