-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59344077, "Magic Drain", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a Spell Card: They can discard 1 Spell Card to negate this card's effect, otherwise negate the activation of their Spell Card, and if you do, destroy it.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isSpell() end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "spell" } })
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
