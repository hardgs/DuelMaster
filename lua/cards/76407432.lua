-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76407432, "Assault Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only while you control an \"/Assault Mode\" monster. Negate the activation of a Spell Card, Trap Card, or Effect Monster's effect and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
