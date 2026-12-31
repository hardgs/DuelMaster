-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20515672, "S-Force Nightchaser", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each of your opponent's monsters in the same column as one of your \"S-Force\" monsters cannot target the monsters in its same column for attacks.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "banished" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can target 1 \"S-Force\" monster you control; shuffle it into the Deck, then you can Special Summon 1 of your banished \"S-Force\" monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "s-force" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "s-force" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
