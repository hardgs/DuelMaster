-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40640057, "Kuriboh", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "During damage calculation, if your opponent's monster attacks (Quick Effect): You can discard this card; you take no battle damage from that battle.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
