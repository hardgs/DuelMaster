-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72580321, "Block Golem", function(c)
  c:ignition{
    range = { "grave" },
    description = "If all the monsters in your Graveyard are EARTH: You can Tribute this card to target 2 Level 4 or lower Rock-Type monsters in your Graveyard, except \"Block Golem\"; Special Summon those targets, but their effects that activate on the field cannot be activated this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "block golem" }, race = "Rock", kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
