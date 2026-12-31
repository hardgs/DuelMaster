-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75347539, "Valkyrion the Magna Warrior", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can Tribute this card, then target 1 \"Alpha The Magnet Warrior\", \"Beta The Magnet Warrior\", and \"Gamma The Magnet Warrior\" in your Graveyard; Special Summon them.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "alpha the magnet warrior", "beta the magnet warrior", "gamma the magnet warrior" }, race = "Warrior" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
