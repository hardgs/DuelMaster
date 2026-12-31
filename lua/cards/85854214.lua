-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85854214, "Hero's Rule 2", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Negate the activation of a Spell, Trap, or Effect Monster's effect that targets a card(s) in the Graveyard, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
