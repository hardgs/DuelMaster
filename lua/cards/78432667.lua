-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78432667, "Reindsurm Encounter", function(c)
  c:activate{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell/Trap Card, or monster effect, is activated while you control a \"Reindsurm\" monster: Negate the activation, then you can add 1 \"Reindsurm\" monster from your Deck or GY to your hand, and if you do, send 1 Insect monster you control to the GY. If a \"Reindsurm\" monster(s) you control would ",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "reindsurm" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Insect", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
