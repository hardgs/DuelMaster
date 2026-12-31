-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51254980, "Naturia Mantis", function(c)
  c:trigger{
    range = { "monster", "spell", "field", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When your opponent Normal Summons a monster, you can send 1 \"Naturia\" monster from your hand to the Graveyard to destroy that monster.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "naturia" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
