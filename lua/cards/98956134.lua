-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98956134, "Destruction Jammer", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Discard 1 card. Negate the activation of a Spell Card, Trap Card, or Effect Monster's effect that destroys a monster(s) on the field, and destroy that card.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
