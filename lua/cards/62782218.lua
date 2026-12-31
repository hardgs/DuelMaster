-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62782218, "Skull Conductor", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is face-up on the field at the end of the Battle Phase: Destroy this face-up card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "You can send this card from your hand to the Graveyard; Special Summon up to 2 Zombie-Type monsters from your hand whose combined ATK is exactly 2000.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Zombie", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
