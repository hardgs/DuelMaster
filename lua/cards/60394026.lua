-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60394026, "Ryzeal Plugin", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 of your Xyz Monsters or \"Ryzeal\" monsters that is banished or in your GY; Special Summon it, then you can attach 1 \"Ryzeal\" card from your Deck to 1 Rank 4 Xyz Monster you control, also you cannot declare attacks for the rest of this turn, except with Rank 4 Xyz Monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "ryzeal" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
