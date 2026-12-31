-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7403341, "Cynet Conflict", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell/Trap Card, or monster effect, is activated while you control a \"Code Talker\" monster: Negate the activation, and if you do, banish that card, and if you do, your opponent cannot activate cards, or effects of cards, with the same original name as that card that was banished, until the en",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
