-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66926224, "The Law of the Normal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Both players discard all cards in their hands, and destroy all cards on the field except Level 2 or lower Normal Monsters.",
    operation = function(g)
      kit.op(g, { op = "discardRandom", who = "both", all = true, n = 99 })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMax = 2 }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
