-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67750322, "Skull Meister", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "When a card effect is activated in your opponent's GY (Quick Effect): You can send this card from your hand to the GY; negate that effect.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
