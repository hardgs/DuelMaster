-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58242947, "Junk Collector", function(c)
  c:quick{
    range = { "grave", "banished" },
    speed = 2,
    description = "You can banish this card on the field and 1 Normal Trap in your GY; apply that banished Trap's effect.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
