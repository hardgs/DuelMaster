-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15555120, "Hi-Speed Re-Level", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish 1 \"Speedroid\" monster from your Graveyard, then target 1 Synchro Monster you control; until the end of this turn, change its Level to the banished monster's Level, and it gains ATK equal to that monster's Level x 500.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "speedroid" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
