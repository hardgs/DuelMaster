-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63102017, "Stop Defense", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 Defense Position monster on your opponent's side of the field and change it to Attack Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
