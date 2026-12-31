-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89563150, "Shining Silver Force", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only when your opponent activates a Trap Card that inflicts damage. Negate the activation of that card and destroy it and all face-up Spell and Trap Cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
