-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37440988, "Rainbow Overdragon", function(c)
  c:ignition{
    range = { "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 \"Crystal Beast\" monster from your GY; this card gains ATK equal to the banished monster's, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can Tribute this Fusion Summoned card; shuffle all cards on the field into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
