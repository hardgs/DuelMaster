-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32485518, "Immortal Ruler", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can Tribute this card, then target 1 \"Zombie World\" in your GY; add that target to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "zombie world" }, race = "Zombie" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
