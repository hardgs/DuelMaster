-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83888009, "Rebirth of the Seventh Emperors", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute all Xyz Monsters you control, then target 1 of your banished Xyz Monsters; Special Summon it, then you can attach your \"Number\" Xyz Monsters that are banished and/or in your GY to it as material, that have a number between \"101\" and \"107\" in their name, up to the number of monsters Tributed ",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", isXyz = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase of the turn you activated this card, each player takes 300 damage for each card in their hand.",
    operation = function(g)
      g:damage(g.player, 300)
      g:damage(g.opponent, 300)
    end,
  }
end)
