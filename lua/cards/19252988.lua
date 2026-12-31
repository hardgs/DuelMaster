-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19252988, "Trap Jammer", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a Trap Card during the Battle Phase: Negate the activation, and if you do, destroy it.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isTrap() end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
