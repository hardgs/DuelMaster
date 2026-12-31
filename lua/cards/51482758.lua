-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51482758, "Remove Trap", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 face-up Trap Card on the field and destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
