-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92826944, "Mezuki", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your GY, then target 1 Zombie monster in your GY; Special Summon that target.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Zombie", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
