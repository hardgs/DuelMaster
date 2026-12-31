-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91800273, "Dimension Shifter", function(c)
  c:quick{
    range = { "hand", "grave", "banished" },
    speed = 2,
    description = "If you have no cards in your GY (Quick Effect): You can send this card from your hand to the GY; until the end of the next turn, any card sent to the GY is banished instead.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
