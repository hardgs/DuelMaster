-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5846183, "Appliancer Breakerbuncle", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "During damage calculation, if an \"Appliancer\" monster you control battles an opponent's monster (Quick Effect): You can discard this card; for that battle, that monster you control cannot be destroyed, also you take no battle damage.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If an \"Appliancer\" monster(s) you control would be destroyed by a card effect, you can banish this card from your field or GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
