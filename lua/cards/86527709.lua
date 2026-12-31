-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86527709, "Insect Invitation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Face-up monsters your opponent controls that were not Summoned this turn become Insect. You can target 3 of your banished Insect monsters; shuffle them into the Deck, then draw 1 card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { race = "Insect", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
