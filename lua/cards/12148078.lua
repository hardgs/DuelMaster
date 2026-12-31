-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12148078, "Speedroid Wheel", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 1 card; roll a six-sided die, then Special Summon, from your hand and/or Deck, 1 or 2 \"Speedroid\" monsters whose total Levels equal the result, but negate their effects. If you do not Special Summon, you lose LP equal to the result x 500.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
