-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42901635, "Berserkion the Electromagna Warrior", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish 1 Level 4 or lower \"Magnet Warrior\" monster from your Graveyard, then target 1 card your opponent controls; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "magnet warrior" }, race = "Warrior", kind = "monster", levelMax = 4 } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle, or if this card in its owner's possession is destroyed by an opponent's card effect: You can target 1 each of your banished \"Alpha The Electromagnet Warrior\", \"Beta The Electromagnet Warrior\", and \"Gamma The Electromagnet Warrior\"; Special Summon them.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "banished", who = "me", filter = { names = { "alpha the electromagnet warrior", "beta the electromagnet warrior", "gamma the electromagnet warrior" }, race = "Warrior" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
