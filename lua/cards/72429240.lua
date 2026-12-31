-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72429240, "Evilswarm O'lantern", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card, then target 1 face-up monster your opponent controls; destroy that target.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
