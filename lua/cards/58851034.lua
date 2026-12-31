-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58851034, "Cursed Seal of the Forbidden Spell", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell Card is activated: Discard 1 Spell; negate the activation, and if you do, destroy it, and if you do that, your opponent cannot activate Spell Cards with that name for the rest of this Duel.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "lock", who = "opponent", kind = "spell", dur = "end_turn" })
    end,
  }
end)
