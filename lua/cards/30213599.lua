-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30213599, "Gravekeeper's Descendant", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 other face-up \"Gravekeeper's\" monster to target 1 card your opponent controls; destroy that target.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "gravekeeper's" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
