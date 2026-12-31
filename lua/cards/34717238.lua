-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34717238, "Pulling the Rug", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Negate the activation and effect of an Effect Monster whose effect activated when a monster was Normal Summoned (even itself), and destroy that Effect Monster.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
