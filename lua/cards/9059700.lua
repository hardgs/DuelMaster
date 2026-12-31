-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9059700, "Infernity Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "When your opponent activates a Spell/Trap Card, or monster effect, while you control a face-up Attack Position \"Infernity\" monster and have no cards in your hand: Negate the activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
