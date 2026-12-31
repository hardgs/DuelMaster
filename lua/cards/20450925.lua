-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20450925, "Hanewata", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can discard this card; you take no effect damage this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
