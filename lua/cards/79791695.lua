-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79791695, "CXyz Hope Chaos Barian Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 material from this card; attach the top 2 cards of your opponent's Deck to this card.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
