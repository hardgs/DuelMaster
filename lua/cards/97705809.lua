-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97705809, "Supercharge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent declares an attack while the only monsters you control are Machine-Type \"roid\" monster(s): Draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
