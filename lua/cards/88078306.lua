-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88078306, "Traptrix Genlisea", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by the effects of \"Hole\" Normal Traps.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; Set 2 \"Hole\" Normal Traps with different names, 1 from your Deck and 1 from your GY, but banish them when they leave the field.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
