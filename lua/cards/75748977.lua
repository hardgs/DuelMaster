-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75748977, "XYZ-Hyper Dragon Cannon", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per opponent's turn (Quick Effect): You can discard 1 card, then target 1 card your opponent controls; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your field or GY and reveal 1 Level 8 LIGHT Machine Fusion Monster in your Extra Deck; Special Summon up to 3 of the Fusion Materials mentioned on it from your GY and/or banishment.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { kind = "monster", isFusion = true }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
