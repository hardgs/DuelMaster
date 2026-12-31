-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53063039, "Malefic Claw Stream", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only if you control a face-up \"Malefic\" monster. Select 1 monster your opponent controls, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
