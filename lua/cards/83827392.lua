-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83827392, "Expurrely Noir", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 2 materials from this card, then target 1 card your opponent controls or in their GY; place it on the bottom of the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
